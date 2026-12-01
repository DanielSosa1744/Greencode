import fs from 'node:fs';
import path from 'node:path';

const UA = 'GreenCodeBot/1.0 (https://greencode-peach.vercel.app)';
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function extractSpecies(filePath) {
  const txt = fs.readFileSync(filePath, 'utf8');
  const results = [];
  const regex = /\('((?:[^']|'')*)',\s*'((?:[^']|'')*)',\s*'[^']*',\s*'[^']*'/g;
  let m;
  while ((m = regex.exec(txt)) !== null) {
    results.push({
      name: m[1].replace(/''/g, "'"),
      scientific_name: m[2].replace(/''/g, "'"),
    });
  }
  return results;
}

function loadExistingPhotos(filePath) {
  const map = new Map();
  if (!fs.existsSync(filePath)) return map;
  const lines = fs.readFileSync(filePath, 'utf8').split('\n');
  for (const line of lines) {
    const nameMatch = line.match(/where name = '((?:[^']|'')*)';/);
    if (!nameMatch) continue;
    const name = nameMatch[1].replace(/''/g, "'");
    const p1Match = line.match(/default_image_url = '((?:[^']|'')*)'/);
    const gMatch = line.match(/gallery_urls = array\['((?:[^']|'')*)'\]/);
    const arr = [];
    if (p1Match) arr.push(p1Match[1].replace(/''/g, "'"));
    if (gMatch) arr.push(gMatch[1].replace(/''/g, "'"));
    map.set(name, arr);
  }
  return map;
}

function toBinomial(sci) {
  const cleaned = sci
    .replace(/×/g, ' ')
    .replace(/\b(var\.|subsp\.|f\.)\b/gi, ' ')
    .replace(/\s+/g, ' ')
    .trim();
  const parts = cleaned.split(' ');
  if (parts.length >= 2) return `${parts[0]} ${parts[1]}`;
  return cleaned;
}

async function fetchInatPhotos(binomial) {
  const url = `https://api.inaturalist.org/v1/taxa?q=${encodeURIComponent(binomial)}&rank=species,hybrid&per_page=1`;
  for (let attempt = 0; attempt < 2; attempt++) {
    try {
      const res = await fetch(url, { headers: { 'User-Agent': UA } });
      if (res.status === 429) {
        await sleep(3000);
        continue;
      }
      if (!res.ok) return [];
      const data = await res.json();
      const taxon = data.results?.[0];
      if (!taxon) return [];
      const urls = [];
      const defUrl = taxon.default_photo?.large_url || taxon.default_photo?.medium_url;
      if (defUrl) urls.push(defUrl);
      for (const tp of taxon.taxon_photos || []) {
        const u = tp.photo?.large_url || tp.photo?.medium_url;
        if (u && !urls.includes(u)) {
          urls.push(u);
          if (urls.length >= 5) break;
        }
      }
      return urls;
    } catch {
      return [];
    }
  }
  return [];
}

async function main() {
  const root = process.cwd();
  const base10 = extractSpecies(path.join(root, 'supabase', 'seed.sql'));
  const extra15 = extractSpecies(path.join(root, 'supabase', 'seed_extra.sql'));
  const pba475 = extractSpecies(path.join(root, 'supabase', 'seed_500_pba.sql'));
  const all = [...base10, ...extra15, ...pba475];

  const existingMap = loadExistingPhotos(path.join(root, 'supabase', 'update_500_photos.sql'));
  const uniqueBinomials = [...new Set(all.map((s) => toBinomial(s.scientific_name)))];
  console.log(`Total species: ${all.length}, unique binomials: ${uniqueBinomials.length}`);

  const inatByBinomial = new Map();
  let done = 0;
  for (const bin of uniqueBinomials) {
    done++;
    const photos = await fetchInatPhotos(bin);
    inatByBinomial.set(bin.toLowerCase(), photos);
    if (done % 50 === 0) {
      console.log(`iNaturalist ${done}/${uniqueBinomials.length}...`);
    }
    await sleep(300);
  }

  const esc = (s) => s.replace(/'/g, "''");
  const stmts = [];
  let c5 = 0, c4 = 0, c3 = 0, c2 = 0;

  for (const sp of all) {
    const key = toBinomial(sp.scientific_name).toLowerCase();
    const existing = existingMap.get(sp.name) || [];
    const inat = inatByBinomial.get(key) || [];

    const combined = [...existing];
    for (const u of inat) {
      if (!combined.includes(u)) combined.push(u);
      if (combined.length >= 5) break;
    }

    const final = combined.slice(0, 5);
    if (final.length >= 5) c5++;
    else if (final.length === 4) c4++;
    else if (final.length === 3) c3++;
    else if (final.length >= 2) c2++;

    if (final.length <= existing.length) continue; // already up to date if no new photos added

    const p1 = `'${esc(final[0])}'`;
    const gal = final.slice(1).map((u) => `'${esc(u)}'`).join(', ');
    const gSql = final.length > 1 ? `array[${gal}]` : `'{}'::text[]`;

    stmts.push(
      `update public.master_species set default_image_url = coalesce(default_image_url, ${p1}), gallery_urls = ${gSql} where name = '${esc(sp.name)}';`
    );
  }

  console.log(`Counts -> 5 photos: ${c5}, 4 photos: ${c4}, 3 photos: ${c3}, 2 photos: ${c2}`);

  const outFile = path.join(root, 'supabase', 'update_500_photos_5x.sql');
  fs.writeFileSync(outFile, stmts.join('\n'), 'utf8');

  const mid = Math.ceil(stmts.length / 2);
  fs.writeFileSync(path.join(root, 'supabase', 'update_500_photos_5x_p1.sql'), stmts.slice(0, mid).join('\n'), 'utf8');
  fs.writeFileSync(path.join(root, 'supabase', 'update_500_photos_5x_p2.sql'), stmts.slice(mid).join('\n'), 'utf8');
  console.log(`Wrote ${stmts.length} UPDATE statements to supabase/update_500_photos_5x.sql`);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
