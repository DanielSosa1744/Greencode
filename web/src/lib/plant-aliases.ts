export function normalizeSearchText(val: string): string {
  return val
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '');
}

/**
 * Mapa de nombres coloquiales / regionales (sin tildes, minúsculas)
 * hacia términos que aparecen en nombres científicos, comunes o descripciones.
 */
const COLLOQUIAL_SYNONYMS: Record<string, string[]> = {
  nopal: ['opuntia', 'tuna'],
  tuna: ['opuntia', 'nopal'],
  'oreja de mickey': ['opuntia microdasys'],
  'orejas de mickey': ['opuntia microdasys'],
  'lengua de suegra': ['sansevieria', 'dracaena trifasciata'],
  'lengua de tigre': ['sansevieria', 'dracaena trifasciata'],
  'lengua de vaca': ['sansevieria', 'dracaena trifasciata'],
  'espada de san jorge': ['sansevieria', 'dracaena trifasciata'],
  'costilla de adan': ['monstera'],
  potos: ['potus', 'epipremnum'],
  potus: ['epipremnum'],
  telefono: ['potus', 'epipremnum'],
  malamadre: ['lazo de amor', 'chlorophytum'],
  cinta: ['lazo de amor', 'chlorophytum'],
  'tronco de brasil': ['palo de agua', 'dracaena fragrans'],
  'tronco del brasil': ['palo de agua', 'dracaena fragrans'],
  sabila: ['aloe'],
  'arbol de jade': ['crassula ovata', 'jade'],
  'planta del dinero': ['crassula ovata', 'plectranthus'],
  'planta del dolar': ['plectranthus', 'dolar'],
  dolar: ['plectranthus'],
  'estrella federal': ['poinsettia', 'euphorbia pulcherrima', 'flor de pascua'],
  'flor de pascua': ['poinsettia', 'euphorbia pulcherrima', 'estrella federal'],
  buganvilla: ['santa rita', 'bougainvillea'],
  veranera: ['santa rita', 'bougainvillea'],
  trinitaria: ['santa rita', 'bougainvillea'],
  'santa rita': ['bougainvillea'],
  rosario: ['senecio rowleyanus', 'curio rowleyanus'],
  'cola de burro': ['sedum morganianum'],
  'cola de borrego': ['sedum morganianum'],
  'oreja de elefante': ['alocasia', 'colocasia'],
  'corona de cristo': ['euphorbia milii'],
  'espina de cristo': ['euphorbia milii'],
  'asiento de suegra': ['echinocactus grusonii'],
  'bola de oro': ['echinocactus grusonii'],
  'palmera de salon': ['chamaedorea'],
  'helecho boston': ['nephrolepis'],
  'helecho serrucho': ['nephrolepis'],
  'jazmin del cabo': ['gardenia'],
  'albahaca sagrada': ['tulsi', 'ocimum'],
  romero: ['salvia rosmarinus', 'rosmarinus'],
};

/**
 * Devuelve true si la consulta (o alguno de sus sinónimos coloquiales)
 * coincide con alguno de los campos de texto de la especie/planta.
 */
export function matchesPlantQuery(
  rawQuery: string,
  fields: Array<string | null | undefined>
): boolean {
  const q = normalizeSearchText(rawQuery.trim());
  if (!q) return true;

  const haystack = fields
    .filter((f): f is string => Boolean(f))
    .map(normalizeSearchText)
    .join(' ');

  if (haystack.includes(q)) return true;

  const tokens = q.split(/\s+/).filter(Boolean);
  if (tokens.length > 1 && tokens.every((t) => haystack.includes(t))) {
    return true;
  }

  for (const [alias, targets] of Object.entries(COLLOQUIAL_SYNONYMS)) {
    if ((q.length >= 3 && alias.includes(q)) || q.includes(alias)) {
      if (targets.some((t) => haystack.includes(t))) {
        return true;
      }
    }
  }

  return false;
}
