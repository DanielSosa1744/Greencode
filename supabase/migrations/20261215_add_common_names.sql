-- Migration: Add common_names (otros nombres comunes / coloquiales) to master_species and plants
-- Non-destructive additive change; rollback: drop column common_names on both tables.

alter table public.master_species
  add column if not exists common_names text;

alter table public.plants
  add column if not exists common_names text;

-- Backfill common_names for existing species with well-known colloquial/regional names
with aliases(sci_pattern, common_names) as (
  values
    ('opuntia ficus-indica', 'Nopal, Tuna, Chumbera, Pencas'),
    ('opuntia microdasys', 'Nopal cegador, Orejas de conejo, Oreja de Mickey'),
    ('opuntia monacantha', 'Nopal, Tuna, Pencas'),
    ('austrocylindropuntia subulata', 'Nopal cilíndrico, Alfiler de Eva, Tuna'),
    ('dracaena trifasciata', 'Lengua de suegra, Lengua de tigre, Lengua de vaca, Espada de San Jorge'),
    ('sansevieria', 'Lengua de suegra, Lengua de tigre, Espada de San Jorge'),
    ('epipremnum aureum', 'Potus, Potos, Teléfono'),
    ('monstera deliciosa', 'Costilla de Adán, Cerimán'),
    ('chlorophytum comosum', 'Lazo de amor, Malamadre, Cinta'),
    ('dracaena fragrans', 'Palo de agua, Tronco de Brasil, Tronco del Brasil'),
    ('aloe vera', 'Sábila, Aloe'),
    ('crassula ovata', 'Árbol de jade, Planta del dinero'),
    ('plectranthus verticillatus', 'Planta del dólar, Dólar, Planta del dinero'),
    ('euphorbia pulcherrima', 'Estrella federal, Flor de Pascua, Poinsettia'),
    ('bougainvillea', 'Santa Rita, Buganvilla, Veranera, Trinitaria'),
    ('curio rowleyanus', 'Rosario, Planta del rosario, Bolitas'),
    ('sedum morganianum', 'Cola de burro, Cola de borrego'),
    ('euphorbia milii', 'Corona de Cristo, Espina de Cristo'),
    ('echinocactus grusonii', 'Asiento de suegra, Bola de oro'),
    ('chamaedorea elegans', 'Palmera de salón, Palmera camedorea'),
    ('nephrolepis exaltata', 'Helecho Boston, Helecho serrucho'),
    ('gardenia jasminoides', 'Jazmín del Cabo, Gardenia'),
    ('ocimum tenuiflorum', 'Albahaca sagrada, Tulsi'),
    ('salvia rosmarinus', 'Romero'),
    ('zamioculcas zamiifolia', 'Zamioculca, Planta ZZ'),
    ('spathiphyllum', 'Cuna de Moisés, Lirio de la paz, Espatifilo'),
    ('ficus elastica', 'Gomero, Árbol del caucho'),
    ('ficus lyrata', 'Ficus pandurata, Higuera hoja de violín'),
    ('pilea peperomioides', 'Planta del dinero china, Pilea'),
    ('portulacaria afra', 'Árbol de la abundancia, Monedita'),
    ('kalanchoe blossfeldiana', 'Kalanchoe, Calanchoe'),
    ('schlumbergera', 'Cactus de Navidad, Santa Teresita'),
    ('rhipsalidopsis', 'Cactus de Pascua')
)
update public.master_species ms
set common_names = a.common_names
from aliases a
where ms.common_names is null
  and lower(ms.scientific_name) like '%' || a.sci_pattern || '%';

with aliases(sci_pattern, common_names) as (
  values
    ('opuntia ficus-indica', 'Nopal, Tuna, Chumbera, Pencas'),
    ('opuntia microdasys', 'Nopal cegador, Orejas de conejo, Oreja de Mickey'),
    ('opuntia monacantha', 'Nopal, Tuna, Pencas'),
    ('austrocylindropuntia subulata', 'Nopal cilíndrico, Alfiler de Eva, Tuna'),
    ('dracaena trifasciata', 'Lengua de suegra, Lengua de tigre, Lengua de vaca, Espada de San Jorge'),
    ('sansevieria', 'Lengua de suegra, Lengua de tigre, Espada de San Jorge'),
    ('epipremnum aureum', 'Potus, Potos, Teléfono'),
    ('monstera deliciosa', 'Costilla de Adán, Cerimán'),
    ('chlorophytum comosum', 'Lazo de amor, Malamadre, Cinta'),
    ('dracaena fragrans', 'Palo de agua, Tronco de Brasil, Tronco del Brasil'),
    ('aloe vera', 'Sábila, Aloe'),
    ('crassula ovata', 'Árbol de jade, Planta del dinero'),
    ('plectranthus verticillatus', 'Planta del dólar, Dólar, Planta del dinero'),
    ('euphorbia pulcherrima', 'Estrella federal, Flor de Pascua, Poinsettia'),
    ('bougainvillea', 'Santa Rita, Buganvilla, Veranera, Trinitaria'),
    ('curio rowleyanus', 'Rosario, Planta del rosario, Bolitas'),
    ('sedum morganianum', 'Cola de burro, Cola de borrego'),
    ('euphorbia milii', 'Corona de Cristo, Espina de Cristo'),
    ('echinocactus grusonii', 'Asiento de suegra, Bola de oro'),
    ('chamaedorea elegans', 'Palmera de salón, Palmera camedorea'),
    ('nephrolepis exaltata', 'Helecho Boston, Helecho serrucho'),
    ('gardenia jasminoides', 'Jazmín del Cabo, Gardenia'),
    ('ocimum tenuiflorum', 'Albahaca sagrada, Tulsi'),
    ('salvia rosmarinus', 'Romero'),
    ('zamioculcas zamiifolia', 'Zamioculca, Planta ZZ'),
    ('spathiphyllum', 'Cuna de Moisés, Lirio de la paz, Espatifilo'),
    ('ficus elastica', 'Gomero, Árbol del caucho'),
    ('ficus lyrata', 'Ficus pandurata, Higuera hoja de violín'),
    ('pilea peperomioides', 'Planta del dinero china, Pilea'),
    ('portulacaria afra', 'Árbol de la abundancia, Monedita'),
    ('kalanchoe blossfeldiana', 'Kalanchoe, Calanchoe'),
    ('schlumbergera', 'Cactus de Navidad, Santa Teresita'),
    ('rhipsalidopsis', 'Cactus de Pascua')
)
update public.plants p
set common_names = a.common_names
from aliases a
where p.common_names is null
  and lower(p.scientific_name) like '%' || a.sci_pattern || '%';
