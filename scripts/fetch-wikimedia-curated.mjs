import fs from 'node:fs';
import path from 'node:path';

const UA = 'GreenCodeBot/1.0 (https://greencode-peach.vercel.app; contact@greencode.app)';
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const SPECIES = [
  { name: 'Acanthus (Acanto)', sci: 'Acanthus mollis' },
  { name: 'Acelga', sci: 'Beta vulgaris var. cicla', queryBase: 'Beta vulgaris cicla' },
  { name: 'Acer Japonés', sci: 'Acer palmatum' },
  { name: 'Adelfa (Laurel de Jardín)', sci: 'Nerium oleander' },
  { name: 'Aeonium Arboreum Negro (Rosa Negra)', sci: 'Aeonium arboreum Zwartkop', queryBase: 'Aeonium arboreum' },
  { name: 'Aeonium Kiwi', sci: 'Aeonium haworthii Kiwi', queryBase: 'Aeonium haworthii' },
  { name: 'Agapanto Azul', sci: 'Agapanthus africanus' },
  { name: 'Agapanto Blanco', sci: 'Agapanthus africanus Albus', queryBase: 'Agapanthus white' },
  { name: 'Ajenjo', sci: 'Artemisia absinthium' },
  { name: 'Ají Putaparió', sci: 'Capsicum chacoense' },
  { name: 'Albahaca', sci: 'Ocimum basilicum' },
  { name: 'Alegría del Hogar', sci: 'Impatiens walleriana' },
  { name: 'Aloe Vera', sci: 'Aloe barbadensis miller', queryBase: 'Aloe vera' },
  { name: 'Aromo Francés', sci: 'Acacia dealbata' },
  { name: 'Cedrón', sci: 'Aloysia citrodora' },
  { name: 'Cereus Monstruoso', sci: 'Cereus repandus f. monstrosus', queryBase: 'Cereus repandus' },
  { name: 'Chal Chal', sci: 'Allophylus edulis' },
  { name: 'Cina Cina', sci: 'Parkinsonia aculeata' },
  { name: 'Cineraria', sci: 'Pericallis × hybrida', queryBase: 'Pericallis hybrida' },
  { name: 'Ciprés Calvo', sci: 'Taxodium distichum' },
  { name: 'Ciprés Piramidal', sci: 'Cupressus sempervirens' },
  { name: 'Ciruelo', sci: 'Prunus domestica' },
  { name: 'Citronela', sci: 'Cymbopogon nardus' },
  { name: 'Clavelina', sci: 'Dianthus chinensis' },
  { name: 'Clivia', sci: 'Clivia miniata' },
  { name: 'Cola de Caballo', sci: 'Equisetum hyemale' },
  { name: 'Copete (Tagete)', sci: 'Tagetes erecta' },
  { name: 'Crassula Muscosa (Cordón de San José)', sci: 'Crassula muscosa' },
  { name: 'Crassula Ovata', sci: 'Crassula ovata' },
  { name: 'Crespón', sci: 'Lagerstroemia indica' },
  { name: 'Echinopsis', sci: 'Echinopsis oxygona' },
  { name: 'Ficus Elástica', sci: 'Ficus elastica' },
  { name: 'Jazmín', sci: 'Jasminum officinale' },
  { name: 'Lavanda', sci: 'Lavandula angustifolia' },
  { name: 'Opuntia Microdasys (Orejas de Conejo)', sci: 'Opuntia microdasys' },
  { name: 'Palmera Butia', sci: 'Butia yatay' },
  { name: 'Romero', sci: 'Salvia rosmarinus', queryBase: 'Rosmarinus officinalis' },
  { name: 'Strelitzia Nicolai', sci: 'Strelitzia nicolai' },
];

const ALLOWED_LICENSE_RE = /^(cc0|public domain|pd|cc-by|cc by)/i;
const BAD_TITLE_RE = /(herbarium|mhnt|specimen|illustration|drawing|sketch|map|distribution|stamp|logo|icon|diagram|art_project|painting|curtis|botanical_magazine|blkaakteen|kakteen)/i;

async function searchCommons(query, requiredWord, limit = 10) {
  const url = `https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrnamespace=6&gsrsearch=${encodeURIComponent(
    query
  )}&gsrlimit=${limit}&prop=imageinfo&iiprop=url|size|mime|extmetadata&iiurlwidth=1200&format=json&origin=*`;

  try {
    const res = await fetch(url, { headers: { 'User-Agent': UA } });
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

      const finalUrl = info.thumburl || info.url;
      if (finalUrl) {
        valid.push({
          url: finalUrl,
          license: lic,
          title,
        });
      }
    }
    return valid;
  } catch {
    return [];
  }
}

async function fetchSpeciesGallery(sp) {
  const base = sp.queryBase || sp.sci;
  const genus = base.split(' ')[0];
  const slots = [
    { key: 'main', q: `"${base}"` },
    { key: 'adult', q: `"${base}" plant` },
    { key: 'leaf', q: `"${base}" leaf` },
    { key: 'flower', q: `"${base}" flower` },
    { key: 'fruit', q: `"${base}" fruit` },
    { key: 'garden', q: `"${base}" garden` },
  ];

  const used = new Set();
  const picked = [];

  for (const slot of slots) {
    const candidates = await searchCommons(slot.q, genus, 8);
    const hit = candidates.find((c) => !used.has(c.url));
    if (hit) {
      used.add(hit.url);
      picked.push(hit.url);
    }
    await sleep(100);
  }

  if (picked.length < 6) {
    const fallback = await searchCommons(base, genus, 20);
    for (const c of fallback) {
      if (!used.has(c.url)) {
        used.add(c.url);
        picked.push(c.url);
        if (picked.length >= 6) break;
      }
    }
  }

  return picked;
}

const esc = (s) => s.replace(/'/g, "''");

async function main() {
  const sqlLines = [];
  for (const sp of SPECIES) {
    const urls = await fetchSpeciesGallery(sp);
    console.log(`${sp.name} (${sp.sci}): ${urls.length} fotos`);
    if (urls.length === 0) continue;

    const mainUrl = urls[0];
    const gallery = urls.slice(1, 6);
    const gallerySql =
      gallery.length > 0
        ? `array[${gallery.map((u) => `'${esc(u)}'`).join(', ')}]::text[]`
        : `'{}'::text[]`;

    sqlLines.push(
      `update public.plants set image_url = '${esc(mainUrl)}', gallery_urls = ${gallerySql} where lower(scientific_name) = lower('${esc(sp.sci)}');`
    );
    sqlLines.push(
      `update public.master_species set default_image_url = '${esc(mainUrl)}', gallery_urls = ${gallerySql} where lower(scientific_name) = lower('${esc(sp.sci)}');`
    );
  }

  const outPath = path.join(process.cwd(), 'supabase', 'update_curated_photos.sql');
  fs.writeFileSync(outPath, sqlLines.join('\n') + '\n', 'utf8');
  console.log(`Guardado ${outPath} (${sqlLines.length} statements)`);
}

main();
