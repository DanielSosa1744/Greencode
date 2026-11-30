-- ============================================================================
-- GreenCode SaaS — Seed inicial para master_species (Catálogo 1-click)
-- ============================================================================

insert into public.master_species (
  name, scientific_name, category, difficulty, light, water, location, substrate, pets, description, default_image_url
) values
(
  'Monstera Deliciosa',
  'Monstera deliciosa',
  'Interior',
  'Fácil',
  'Luz indirecta brillante',
  'Moderado (1 vez/sem)',
  'Interior luminoso, sin sol directo',
  'Sustrato aireado con turba y perlita',
  'Tóxica si se ingiere',
  'Famosa por sus hojas grandes con cortes naturales (fenestraciones). Es resistente, purifica el aire y aporta un estilo tropical sofisticado a cualquier ambiente.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2e/Monstera_deliciosa2.jpg/960px-Monstera_deliciosa2.jpg'
),
(
  'Potus',
  'Epipremnum aureum',
  'Interior',
  'Fácil',
  'Luz media a indirecta',
  'Cada 7 a 10 días',
  'Estantes altos o macetas colgantes',
  'Universal bien drenado',
  'Tóxica si se ingiere',
  'La planta colgante más agradecida para principiantes. Crece rápido incluso en espacios con poca luz y avisa doblando ligeramente sus hojas cuando necesita agua.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/62/Money_Plant_%28Epipremnum_aureum%29_4.jpg/960px-Money_Plant_%28Epipremnum_aureum%29_4.jpg'
),
(
  'Sansevieria',
  'Dracaena trifasciata',
  'Interior',
  'Fácil',
  'Tolera poca luz o sol suave',
  'Escaso (cada 15-20 días)',
  'Dormitorios, oficinas o recibidores',
  'Con buen drenaje y arena',
  'Precaución (levemente tóxica)',
  'Conocida como Lengua de Suegra. Extremadamente resistente, ideal para quienes viajan o recién empiezan. Libera oxígeno durante la noche.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fb/Snake_Plant_%28Sansevieria_trifasciata_%27Laurentii%27%29.jpg/960px-Snake_Plant_%28Sansevieria_trifasciata_%27Laurentii%27%29.jpg'
),
(
  'Ficus Elástica',
  'Ficus elastica',
  'Interior',
  'Intermedia',
  'Luz abundante sin sol fuerte',
  'Cuando seque la capa superior',
  'Interior cerca de ventanas',
  'Fértil, suelto y drenante',
  'Tóxica si se ingiere',
  'Árbol de caucho de porte elegante con hojas gruesas y brillantes. Limpiar sus hojas con un paño húmedo potencia su brillo y fotosíntesis.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/16/Ficus_elastica_leaves_02.JPG/960px-Ficus_elastica_leaves_02.JPG'
),
(
  'Aloe Vera',
  'Aloe barbadensis miller',
  'Suculentas',
  'Fácil',
  'Sol directo suave o mucha luz',
  'Cada 15 días en verano',
  'Balcón luminoso o ventana soleada',
  'Para cactus y suculentas',
  'Precaución (levemente tóxica)',
  'Suculenta medicinal muy valorada por el gel calmante de sus hojas. Requiere maceta con excelente drenaje para evitar encharcamientos.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b5/Aloe_Vera.jpg/960px-Aloe_Vera.jpg'
),
(
  'Lavanda',
  'Lavandula angustifolia',
  'Aromáticas',
  'Intermedia',
  'Pleno sol (6+ horas)',
  'Moderado, sin encharcar',
  'Exterior, jardín o balcón soleado',
  'Ligero, alcalino y drenante',
  'Segura para mascotas',
  'Aromática mediterránea de flores violetas intensas y fragancia relajante. Atrae polinizadores y requiere buena ventilación.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/be/%28MHNT%29_Bombus_pascuorum_on_Lavandula_angustifolia.jpg/960px-%28MHNT%29_Bombus_pascuorum_on_Lavandula_angustifolia.jpg'
),
(
  'Romero',
  'Salvia rosmarinus',
  'Aromáticas',
  'Fácil',
  'Sol directo abundante',
  'Bajo, tolera sequía',
  'Balcón, terraza o huerta',
  'Arenoso con excelente drenaje',
  'Segura para mascotas',
  'Arbusto aromático culinario muy rústico y perfumado. Ideal para tener cerca de la cocina con buena exposición solar.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a3/Rosemary_in_bloom.JPG/960px-Rosemary_in_bloom.JPG'
),
(
  'Jazmín',
  'Jasminum officinale',
  'Exterior',
  'Intermedia',
  'Sol directo o semisombra luminosa',
  'Frecuente en primavera/verano',
  'Pérgolas, cercos o macetas grandes',
  'Rico en materia orgánica',
  'Segura para mascotas',
  'Trepadora clásica de flores blancas estrelladas y perfume inconfundible al atardecer. Agradece tutores para guiar su crecimiento.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7e/Jasminum_officinale.JPG/960px-Jasminum_officinale.JPG'
),
(
  'Echinopsis',
  'Echinopsis oxygona',
  'Cactus',
  'Fácil',
  'Mucho sol directo',
  'Muy escaso (cada 20-30 días)',
  'Exterior protegido o ventana sur',
  'Mineral, 50% arena gruesa/perlita',
  'Segura (cuidado con espinas)',
  'Cactus globoso famoso por producir enormes flores rosadas o blancas en forma de trompeta durante el verano.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/01/Echinopsis_oxygona_%285%29.jpg/960px-Echinopsis_oxygona_%285%29.jpg'
),
(
  'Crassula Ovata',
  'Crassula ovata',
  'Suculentas',
  'Fácil',
  'Luz intensa o sol de mañana',
  'Cuando el sustrato esté 100% seco',
  'Interior muy luminoso o exterior suave',
  'Especial para suculentas',
  'Precaución (levemente tóxica)',
  'Conocida como Árbol de Jade. Sus hojas carnosas almacenan agua y sus tallos se vuelven leñosos con los años, tomando forma de pequeño bonsái.',
  'https://upload.wikimedia.org/wikipedia/commons/5/5a/Crassula_ovata_700.jpg'
);
