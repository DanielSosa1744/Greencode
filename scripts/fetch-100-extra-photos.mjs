import fs from 'node:fs';
import path from 'node:path';

const UA = 'GreenCodeBot/1.0 (https://greencode-peach.vercel.app)';
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function extract100Species(filePath) {
  const txt = fs.readFileSync(filePath, 'utf8');
  const results = [];
  const regex = /^\s*\('((?:[^']|'')*)',\s*'((?:[^']|'')*)',/gm;
  let m;
  while ((m = regex.exec(txt)) !== null) {
    results.push({
      name: m[1].replace(/''/g, "'"),
      scientific_name: m[2].replace(/''/g, "'"),
    });
  }
  return results;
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

async function fetchInatPhotos(queryName, target = 6) {
  const url = `https://api.inaturalist.org/v1/observations?taxon_name=${encodeURIComponent(
    queryName
  )}&photos=true&quality_grade=research&per_page=10&order_by=votes`;

  for (let attempt = 0; attempt < 3; attempt++) {
    try {
      const res = await fetch(url, { headers: { 'User-Agent': UA } });
      if (res.status === 429) {
        await sleep(3000);
        continue;
      }
      if (!res.ok) return [];
      const data = await res.json();
      const urls = [];
      for (const obs of data.results || []) {
        const raw = obs.photos?.[0]?.url;
        const u = raw ? raw.replace(/\/(square|small|medium)\./, '/large.') : null;
        if (u && !urls.includes(u)) {
          urls.push(u);
          if (urls.length >= target) break;
        }
      }
      // If still < target, grab extra photos from the top observations
      if (urls.length < target) {
        for (const obs of data.results || []) {
          for (const ph of (obs.photos || []).slice(1)) {
            const u = ph?.url
              ? ph.url.replace(/\/(square|small|medium)\./, '/large.')
              : null;
            if (u && !urls.includes(u)) {
              urls.push(u);
              if (urls.length >= target) break;
            }
          }
          if (urls.length >= target) break;
        }
      }
      return urls;
    } catch {
      return [];
    }
  }
  return [];
}

async function fetchWikimediaPhotos(queryName, target = 6) {
  const url = `https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=${encodeURIComponent(
    queryName
  )}&gsrnamespace=6&gsrlimit=12&prop=imageinfo&iiprop=url|size|mime&iiurlwidth=1200&format=json&origin=*`;
  try {
    const res = await fetch(url, { headers: { 'User-Agent': UA } });
    if (!res.ok) return [];
    const data = await res.json();
    const pages = Object.values(data?.query?.pages || {});
    const urls = [];
    for (const p of pages) {
      const info = p?.imageinfo?.[0];
      if (!info) continue;
      if (!/^image\/(jpeg|png|webp)$/i.test(info.mime || '')) continue;
      if ((info.width || 0) < 600 || (info.height || 0) < 400) continue;
      const u = info.thumburl || info.url;
      if (u && !urls.includes(u)) {
        urls.push(u);
        if (urls.length >= target) break;
      }
    }
    return urls;
  } catch {
    return [];
  }
}

async function main() {
  const root = process.cwd();
  const seedFile = path.join(
    root,
    'supabase',
    'migrations',
    '20261215_seed_100_extra_species.sql'
  );
  const species = extract100Species(seedFile);
  console.log(`Extracted ${species.length} species.`);

  const esc = (s) => s.replace(/'/g, "''");
  const stmts = [];
  let c6 = 0,
    c5 = 0,
    cLow = 0;

  for (let i = 0; i < species.length; i++) {
    const sp = species[i];
    const binomial = toBinomial(sp.scientific_name);

    let photos = await fetchInatPhotos(sp.scientific_name, 6);
    if (photos.length < 6 && binomial !== sp.scientific_name) {
      const more = await fetchInatPhotos(binomial, 6);
      for (const u of more) {
        if (!photos.includes(u)) photos.push(u);
        if (photos.length >= 6) break;
      }
    }
    if (photos.length < 6) {
      const wiki = await fetchWikimediaPhotos(binomial, 6);
      for (const u of wiki) {
        if (!photos.includes(u)) photos.push(u);
        if (photos.length >= 6) break;
      }
    }

    photos = photos.slice(0, 6);
    if (photos.length === 6) c6++;
    else if (photos.length === 5) c5++;
    else {
      cLow++;
      console.log(`LOW (${photos.length}): ${sp.name} (${sp.scientific_name})`);
    }

    if (photos.length > 0) {
      const p1 = `'${esc(photos[0])}'`;
      const gal = photos
        .slice(1)
        .map((u) => `'${esc(u)}'`)
        .join(', ');
      const gSql = photos.length > 1 ? `array[${gal}]` : `'{}'::text[]`;
      stmts.push(
        `update public.master_species set default_image_url = ${p1}, gallery_urls = ${gSql} where lower(scientific_name) = lower('${esc(
          sp.scientific_name
        )}');`
      );
    }

    if ((i + 1) % 20 === 0) {
      console.log(`Processed ${i + 1}/${species.length}...`);
    }
    await sleep(300);
  }

  console.log(`Counts -> 6 photos: ${c6}, 5 photos: ${c5}, <5 photos: ${cLow}`);
  const outFile = path.join(root, 'supabase', 'update_100_extra_photos.sql');
  fs.writeFileSync(outFile, stmts.join('\n'), 'utf8');
  console.log(`Wrote ${stmts.length} UPDATE statements to supabase/update_100_extra_photos.sql`);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
