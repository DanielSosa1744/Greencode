import fs from 'node:fs';
import path from 'node:path';

const UA = 'GreenCodeBot/1.0 (https://greencode-peach.vercel.app; contact@greencode.app)';
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const ALLOWED_LICENSE_RE = /^(cc0|public domain|pd|cc-by|cc by)/i;
const BAD_TITLE_RE =
  /(herbarium|mhnt|specimen|illustration|drawing|sketch|map|range|distribution|stamp|logo|icon|diagram|art_project|painting|curtis|botanical_magazine|blkaakteen|kakteen|collage|montage|text|poster|sign|label|plaque|museum|sheet)/i;

function normalizeQuery(sci) {
  const cleaned = sci
    .replace(/×/g, ' ')
    .replace(/\b(var\.|f\.|subsp\.|cv\.)\b/gi, ' ')
    .replace(/\s+/g, ' ')
    .trim();
  const tokens = cleaned.split(' ').filter(Boolean);
  const twoWord = tokens.slice(0, 2).join(' ');
  const genus = tokens[0] || cleaned;
  return { cleaned, twoWord, genus };
}

async function searchCommons(query, requiredWord, limit = 25) {
  const url = `https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrnamespace=6&gsrsearch=${encodeURIComponent(
    query
  )}&gsrlimit=${limit}&prop=imageinfo&iiprop=url|size|mime|extmetadata&iiurlwidth=1280&format=json&origin=*`;

  for (let attempt = 0; attempt < 4; attempt++) {
    try {
      const res = await fetch(url, { headers: { 'User-Agent': UA } });
      if (res.status === 429 || res.status >= 500) {
        await sleep(2000 * (attempt + 1));
        continue;
      }
      if (!res.ok) return [];
      const data = await res.json();
      const pages = Object.values(data?.query?.pages || {});
      const valid = [];

      for (const page of pages) {
        const title = page.title || '';
        if (BAD_TITLE_RE.test(title)) continue;
        if (requiredWord && !title.toLowerCase().includes(requiredWord.toLowerCase())) continue;
        const info = page.imageinfo?.[0];
        if (!info) continue;
        if (!['image/jpeg', 'image/png', 'image/webp'].includes(info.mime)) continue;
        if ((info.width || 0) < 800 || (info.height || 0) < 500) continue;

        const lic = info.extmetadata?.LicenseShortName?.value || '';
        if (!ALLOWED_LICENSE_RE.test(lic)) continue;

        const rawUrl = info.thumburl || info.url;
        if (!rawUrl) continue;
        const finalUrl = rawUrl.split('?')[0];
        valid.push({ url: finalUrl, license: lic, title });
      }
      return valid;
    } catch {
      await sleep(1000 * (attempt + 1));
    }
  }
  return [];
}

function pickDiverseSix(candidates) {
  const used = new Set();
  const picked = [];
  const add = (c) => {
    if (c && !used.has(c.url)) {
      used.add(c.url);
      picked.push(c.url);
      return true;
    }
    return false;
  };

  // 1. Main photo (prefer whole plant / general shot, not close-up of fruit/seed)
  add(candidates.find((c) => !/(seed|fruit|bark|root)/i.test(c.title)) || candidates[0]);

  // 2-5. Try to cover leaf, flower, fruit, garden/pot/habit
  const slotRegexes = [
    /(leaf|leaves|foliage|hoja)/i,
    /(flower|blossom|bloom|flor)/i,
    /(fruit|berry|seed|pod|cone|fruto)/i,
    /(garden|pot|park|habit|tree|shrub|plant)/i,
  ];
  for (const re of slotRegexes) {
    if (picked.length >= 6) break;
    add(candidates.find((c) => !used.has(c.url) && re.test(c.title)));
  }

  // Fill remaining up to 6
  for (const c of candidates) {
    if (picked.length >= 6) break;
    add(c);
  }
  return picked;
}

async function fetchSpeciesGallery(sp) {
  const { cleaned, twoWord, genus } = normalizeQuery(sp.scientific_name);
  const base = twoWord || cleaned;

  let candidates = await searchCommons(`"${base}"`, genus, 30);
  await sleep(220);

  if (candidates.length < 6) {
    const extra = await searchCommons(base, genus, 25);
    await sleep(220);
    candidates = [...candidates, ...extra];
  }

  if (candidates.length < 6 && genus && genus.length >= 4) {
    const extra2 = await searchCommons(genus, genus, 25);
    await sleep(220);
    candidates = [...candidates, ...extra2];
  }

  return pickDiverseSix(candidates);
}

const esc = (s) => s.replace(/'/g, "''");

async function runPool(items, concurrency, fn) {
  const results = new Array(items.length);
  let idx = 0;
  const workers = Array.from({ length: concurrency }, async () => {
    while (idx < items.length) {
      const current = idx++;
      results[current] = await fn(items[current], current);
    }
  });
  await Promise.all(workers);
  return results;
}

async function processBatch(pending, batchNum, batchSize = 50) {
  const start = (batchNum - 1) * batchSize;
  const slice = pending.slice(start, start + batchSize);
  if (slice.length === 0) return { batchNum, count: 0, ok: 0, six: 0, zero: 0 };

  const results = await runPool(slice, 1, async (sp) => {
    const urls = await fetchSpeciesGallery(sp);
    return { sp, urls };
  });

  const sqlLines = [];
  let ok = 0;
  let six = 0;
  let zero = 0;

  for (const { sp, urls } of results) {
    if (urls.length === 0) {
      zero++;
      console.log(`  [MISS] ${sp.name} (${sp.scientific_name}): 0 fotos`);
      continue;
    }
    ok++;
    if (urls.length >= 6) six++;
    const mainUrl = urls[0];
    const gallery = urls.slice(1, 6);
    const gallerySql =
      gallery.length > 0
        ? `array[${gallery.map((u) => `'${esc(u)}'`).join(', ')}]::text[]`
        : `'{}'::text[]`;

    sqlLines.push(
      `update public.master_species set default_image_url = '${esc(mainUrl)}', gallery_urls = ${gallerySql} where lower(scientific_name) = lower('${esc(sp.scientific_name)}');`
    );
    sqlLines.push(
      `update public.plants set image_url = '${esc(mainUrl)}', gallery_urls = ${gallerySql} where lower(scientific_name) = lower('${esc(sp.scientific_name)}');`
    );
  }

  const outDir = path.resolve('supabase/batches');
  fs.mkdirSync(outDir, { recursive: true });
  const fileName = `batch_${String(batchNum).padStart(2, '0')}.sql`;
  fs.writeFileSync(path.join(outDir, fileName), sqlLines.join('\n') + '\n');

  console.log(
    `Batch ${batchNum}: ${slice.length} species -> ${ok} updated (${six} with 6 photos, ${zero} missed) -> supabase/batches/${fileName}`
  );
  return { batchNum, count: slice.length, ok, six, zero };
}

async function main() {
  const pending = JSON.parse(fs.readFileSync('scripts/master_species_pending.json', 'utf8'));
  const arg = process.argv.find((a) => a.startsWith('--batch='));
  const fromArg = process.argv.find((a) => a.startsWith('--from='));
  const batchSize = 50;
  const totalBatches = Math.ceil(pending.length / batchSize);

  if (arg) {
    const b = Number(arg.split('=')[1]);
    await processBatch(pending, b, batchSize);
  } else {
    const startBatch = fromArg ? Number(fromArg.split('=')[1]) : 1;
    for (let b = startBatch; b <= totalBatches; b++) {
      await processBatch(pending, b, batchSize);
      await sleep(1500);
    }
  }
}

main();
