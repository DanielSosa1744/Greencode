import fs from 'node:fs';
import path from 'node:path';

const UA = 'GreenCodeBot/1.0 (https://greencode-peach.vercel.app)';
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

// Parse (name, scientific_name) from seed_extra.sql and seed_500_pba.sql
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

function isGoodPhoto(url) {
  if (!url) return false;
  const lower = url.toLowerCase();
  if (!/\.(jpg|jpeg)(\?|$)/i.test(lower)) return false;
  if (lower.includes('k%c3%b6hler') || lower.includes('bot._mag') || lower.includes('flora_von') || lower.includes('illustration') || lower.includes('herbarium') || lower.includes('map')) {
    return false;
  }
  return true;
}

function stripUtm(url) {
  return url ? url.split('?')[0] : null;
}

async function fetchJson(url) {
  const res = await fetch(url, { headers: { 'User-Agent': UA } });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}

async function main() {
  const root = process.cwd();
  const extra = extractSpecies(path.join(root, 'supabase', 'seed_extra.sql'));
  const pba = extractSpecies(path.join(root, 'supabase', 'seed_500_pba.sql'));
  const all = [...extra, ...pba];

  console.log(`Total species to enrich: ${all.length}`);

  // Step 1: Batch query Wikipedia pageimages (50 titles per batch)
  const uniqueBinomials = [...new Set(all.map((s) => toBinomial(s.scientific_name)))];
  const wikiThumbByBinomial = new Map();

  for (let i = 0; i < uniqueBinomials.length; i += 50) {
    const batch = uniqueBinomials.slice(i, i + 50);
    const titles = batch.map((b) => b.replace(/ /g, '_')).join('|');
    const url = `https://en.wikipedia.org/w/api.php?action=query&titles=${encodeURIComponent(titles)}&prop=pageimages&piprop=thumbnail&pithumbsize=800&redirects=1&format=json`;
    try {
      const data = await fetchJson(url);
      const redirects = new Map();
      for (const r of data.query?.redirects || []) {
        redirects.set(r.to, r.from);
      }
      const norm = new Map();
      for (const n of data.query?.normalized || []) {
        norm.set(n.to, n.from);
      }
      for (const page of Object.values(data.query?.pages || {})) {
        const src = stripUtm(page.thumbnail?.source);
        if (!isGoodPhoto(src)) continue;
        const title = page.title;
        const fromRedirect = redirects.get(title) || title;
        const fromNorm = norm.get(fromRedirect) || fromRedirect;
        wikiThumbByBinomial.set(fromNorm.replace(/_/g, ' ').toLowerCase(), src);
        wikiThumbByBinomial.set(title.replace(/_/g, ' ').toLowerCase(), src);
      }
    } catch (e) {
      console.warn(`Wiki batch ${i} error:`, e.message);
    }
    await sleep(200);
  }

  console.log(`Wikipedia primary photos found: ${wikiThumbByBinomial.size}`);

  // Step 2: Query Wikimedia Commons Category / Search for 2 photos per unique binomial
  const photosByBinomial = new Map();
  let done = 0;

  for (const bin of uniqueBinomials) {
    done++;
    const key = bin.toLowerCase();
    const list = [];
    const wikiUrl = wikiThumbByBinomial.get(key);
    if (wikiUrl) list.push(wikiUrl);

    const catTitle = `Category:${bin.replace(/ /g, '_')}`;
    const catUrl = `https://commons.wikimedia.org/w/api.php?action=query&generator=categorymembers&gcmtitle=${encodeURIComponent(catTitle)}&gcmtype=file&gcmlimit=8&prop=imageinfo&iiprop=url&iiurlwidth=800&format=json`;
    try {
      const data = await fetchJson(catUrl);
      for (const page of Object.values(data.query?.pages || {})) {
        const u = stripUtm(page.imageinfo?.[0]?.thumburl || page.imageinfo?.[0]?.url);
        if (isGoodPhoto(u) && !list.includes(u)) {
          list.push(u);
          if (list.length >= 2) break;
        }
      }
    } catch {
      // ignore and fallback
    }

    // Fallback to Commons file search if still < 2 photos
    if (list.length < 2) {
      const searchUrl = `https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=${encodeURIComponent(bin)}&gsrnamespace=6&gsrlimit=6&prop=imageinfo&iiprop=url&iiurlwidth=800&format=json`;
      try {
        const data = await fetchJson(searchUrl);
        for (const page of Object.values(data.query?.pages || {})) {
          const u = stripUtm(page.imageinfo?.[0]?.thumburl || page.imageinfo?.[0]?.url);
          if (isGoodPhoto(u) && !list.includes(u)) {
            list.push(u);
            if (list.length >= 2) break;
          }
        }
      } catch {
        // ignore
      }
    }

    photosByBinomial.set(key, list.slice(0, 2));
    if (done % 50 === 0) {
      console.log(`Processed ${done}/${uniqueBinomials.length} binomials...`);
    }
    await sleep(120);
  }

  // Step 3: Build SQL UPDATE statements
  const esc = (s) => s.replace(/'/g, "''");
  const stmts = [];
  let with2 = 0;
  let with1 = 0;
  let with0 = 0;

  for (const sp of all) {
    const key = toBinomial(sp.scientific_name).toLowerCase();
    const imgs = photosByBinomial.get(key) || [];
    if (imgs.length >= 2) with2++;
    else if (imgs.length === 1) with1++;
    else with0++;

    if (imgs.length === 0) continue;
    const p1 = `'${esc(imgs[0])}'`;
    const g = imgs[1] ? `array['${esc(imgs[1])}']` : `'{}'::text[]`;
    stmts.push(
      `update public.master_species set default_image_url = ${p1}, gallery_urls = ${g} where name = '${esc(sp.name)}';`
    );
  }

  console.log(`Stats -> 2 photos: ${with2}, 1 photo: ${with1}, 0 photos: ${with0}`);

  const outFile = path.join(root, 'supabase', 'update_500_photos.sql');
  fs.writeFileSync(outFile, stmts.join('\n'), 'utf8');

  // Split into 2 parts for SQL Editor
  const mid = Math.ceil(stmts.length / 2);
  fs.writeFileSync(path.join(root, 'supabase', 'update_500_photos_p1.sql'), stmts.slice(0, mid).join('\n'), 'utf8');
  fs.writeFileSync(path.join(root, 'supabase', 'update_500_photos_p2.sql'), stmts.slice(mid).join('\n'), 'utf8');
  console.log(`Wrote ${stmts.length} UPDATE statements to supabase/update_500_photos.sql`);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
