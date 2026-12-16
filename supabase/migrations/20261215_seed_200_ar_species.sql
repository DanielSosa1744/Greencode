-- Seed 200 Argentine nursery & native species into public.master_species (600 -> 800)
-- Visually audited contact sheets (1,707 candidates -> 167 rejected -> 5-6 clean photos/species)

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Incayuyo', 'Lippia integrifolia', 'Té del inca, Incayuyo serrano', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Aromática nativa del norte y centro argentino de flores blancas perfumadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/519537398/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/536057341/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/376831744/large.jpeg', 'https://static.inaturalist.org/photos/389437110/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/405161090/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/627673531/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Lippia integrifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Carqueja Crespa', 'Baccharis crispa', 'Carqueja blanca, Carquejilla', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Planta nativa serrana de tallos alados muy resistente al sol y sequía.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/153363080/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/139541031/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/656923208/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/219529913/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/224635010/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/415574100/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Baccharis crispa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ciboulette Chino', 'Allium tuberosum', 'Cebollín de ajo, Nira, Ciboulette ancho', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Hojas planas con suave sabor a ajo y flores blancas estrelladas comestibles.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/94058958/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/572343926/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/319460289/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/549783390/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/390009738/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/318060100/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Allium tuberosum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Estragón Ruso', 'Artemisia dracunculus var. inodora', 'Estragón común, Dragoncillo rústico', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Variedad muy rústica resistente al frío ideal para canteros de aromáticas.',
  'https://static.inaturalist.org/photos/234997436/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/588085147/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/351212366/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/111190098/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/240615156/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/295358422/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Artemisia dracunculus var. inodora')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Menta Piña', 'Mentha suaveolens Variegata', 'Menta ananá, Menta variegada', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Hojas verdes con bordes crema y aroma dulce frutal para bebidas y macetas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/566787916/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/644431099/large.jpg', 'https://static.inaturalist.org/photos/638284225/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/742241408/large.jpg', 'https://static.inaturalist.org/photos/537712566/large.jpg', 'https://static.inaturalist.org/photos/577019045/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mentha suaveolens Variegata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Menta Jengibre', 'Mentha × gracilis', 'Menta dorada, Menta escocesa', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Follaje verde con vetas amarillas y perfume fresco entre menta y especias.',
  'https://static.inaturalist.org/photos/140036404/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/91406929/large.jpeg', 'https://static.inaturalist.org/photos/138794870/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/151216109/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/95254206/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mentha × gracilis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Orégano Compacto', 'Origanum vulgare Compactum', 'Orégano enano, Orégano de maceta', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Porte bajo y denso ideal para balcones, ventanas y macetas de cocina.',
  'https://static.inaturalist.org/photos/139218138/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/569424812/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/707494894/large.jpg', 'https://static.inaturalist.org/photos/141637326/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/172288834/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/146132854/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Origanum vulgare Compactum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Salvia Tricolor', 'Salvia officinalis Tricolor', 'Salvia variegada, Salvia morada y crema', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Hojas aterciopeladas en tonos verde, crema y violeta muy decorativa.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/667947139/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/655792708/large.jpg', 'https://static.inaturalist.org/photos/453718918/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/658994630/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/112154080/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/515170553/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Salvia officinalis Tricolor')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Tomillo Limón Variegado', 'Thymus × citriodorus Aureus', 'Tomillo dorado, Tomillo cítrico', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Follaje verde y amarillo dorado con intenso perfume a limón.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/238138741/large.jpeg', ARRAY['https://static.inaturalist.org/photos/187010850/large.jpg', 'https://static.inaturalist.org/photos/122160329/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/715044174/large.jpg', 'https://static.inaturalist.org/photos/600101956/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/200761311/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Thymus × citriodorus Aureus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Valeriana', 'Valeriana officinalis', 'Valeriana común, Hierba de los gatos', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Perenne de flores rosadas perfumadas muy buscada en huertas medicinales.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/78028926/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/218963518/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/362079938/large.png', 'https://inaturalist-open-data.s3.amazonaws.com/photos/42567841/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/413892318/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/401115141/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Valeriana officinalis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Capuchina Enana', 'Tropaeolum minus', 'Taco de reina enano, Espuela de galán', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Versión compacta de flores comestibles picantes ideal para macetas.',
  'https://static.inaturalist.org/photos/151299390/large.jpeg', ARRAY['https://static.inaturalist.org/photos/61545581/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/14524735/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/16275428/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/32719518/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/43632890/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Tropaeolum minus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Albahaca Griega', 'Ocimum basilicum Minimum', 'Albahaca enana, Albahaca bola', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Forma una bocha compacta de hojitas muy perfumadas ideal para mesada.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/732303351/large.jpg', ARRAY['https://static.inaturalist.org/photos/74769173/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/582051535/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/334789113/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/83321802/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/58030930/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ocimum basilicum Minimum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lavanda Inglesa Hidcote', 'Lavandula angustifolia Hidcote', 'Lavanda compacta, Lavanda violeta oscuro', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Variedad compacta de espigas violeta intenso muy resistente a heladas.',
  'https://static.inaturalist.org/photos/124484302/large.jpeg', ARRAY['https://static.inaturalist.org/photos/123164400/large.jpeg', 'https://static.inaturalist.org/photos/274177753/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/693394226/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/172041726/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/165835094/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Lavandula angustifolia Hidcote')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lúpulo', 'Humulus lupulus', 'Lúpulo cervecero, Vid del norte', 'Aromáticas', 'Intermedia',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Trepadora vigorosa de conos aromáticos muy cultivada en Patagonia y Buenos Aires.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/43787975/large.jpg', ARRAY['https://static.inaturalist.org/photos/146021028/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/432055341/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/218159262/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/568913610/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/123174917/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Humulus lupulus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Yerba Buena', 'Mentha × villosa', 'Menta cubana, Hierbabuena de mojito', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'La variedad clásica de hojas redondeadas y aroma suave ideal para tragos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/427963760/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/48345954/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/212181081/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/222971578/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/396258366/large.jpeg', 'https://static.inaturalist.org/photos/50756068/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mentha × villosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Mostaza de Hoja', 'Brassica juncea', 'Mostaza roja, Mizuna roja', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Hoja picante de huerta muy rápida de cultivar en otoño e invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/176569927/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/621392146/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/702639960/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57755173/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/233272299/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/644439304/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Brassica juncea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Rúcula Selvática', 'Diplotaxis tenuifolia', 'Rúcula silvestre, Rúcula picante', 'Aromáticas', 'Fácil',
  'Pleno sol (mínimo 4-6 h diarias)', 'Regular, evitando encharcamiento', 'Exterior, huerta o balcón soleado', 'Fértil, aireado y con buen drenaje', 'Generalmente segura', 'Variedad perenne de hojas dentadas y sabor más intenso que la rúcula común.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/744836064/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/127271030/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/65724043/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/225055713/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/446889120/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/92825908/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Diplotaxis tenuifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Arrayán', 'Luma apiculata', 'Arrayán patagónico, Quetri', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo patagónico de corteza canela aterciopelada y flores blancas.',
  'https://static.inaturalist.org/photos/460577710/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/431673641/large.jpeg', 'https://static.inaturalist.org/photos/587960127/large.jpg', 'https://static.inaturalist.org/photos/62030238/large.jpg', 'https://static.inaturalist.org/photos/481808290/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/101831998/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Luma apiculata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Coihue', 'Nothofagus dombeyi', 'Coigüe, Roble patagónico', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol emblema de los bosques andino-patagónicos de follaje perenne.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/104739954/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/432181663/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/701507387/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/696812207/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30523061/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/613886042/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Nothofagus dombeyi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ñire', 'Nothofagus antarctica', 'Ñirre, Haya antártica', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo austral de hojas pequeñas que se tiñen de rojo fuego en otoño.',
  'https://static.inaturalist.org/photos/1200333/large.', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/100172529/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/467918671/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/36852227/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/600092669/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/119658306/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Nothofagus antarctica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lenga', 'Nothofagus pumilio', 'Roble blanco patagónico', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol caduco cordillerano famoso por sus colores otoñales intensos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/184128218/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/105619383/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/224411884/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/346989209/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/210735761/large.jpg', 'https://static.inaturalist.org/photos/618163098/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Nothofagus pumilio')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Radal', 'Lomatia hirsuta', 'Nogal silvestre, Ralral', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo del sur argentino de hojas grandes brillantes y flores crema.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/279529671/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/397525562/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/453090902/large.jpg', 'https://static.inaturalist.org/photos/242949282/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/48009797/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/714669224/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Lomatia hirsuta')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Maitén', 'Maytenus boaria', 'Maitén criollo, Horco molle', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de copa elegante y ramas finas algo péndulas muy resistente.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/36652946/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/167596595/large.jpg', 'https://static.inaturalist.org/photos/282615650/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/541057099/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/360457126/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/43759965/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Maytenus boaria')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Peumo', 'Cryptocarya alba', 'Peumo chileno', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol siempreverde aromático de copa densa y frutos rosados.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/335633069/large.jpg', ARRAY['https://static.inaturalist.org/photos/198465634/large.jpeg', 'https://static.inaturalist.org/photos/602698137/large.jpg', 'https://static.inaturalist.org/photos/254104358/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/33110825/large.jpeg', 'https://static.inaturalist.org/photos/178461268/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cryptocarya alba')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Notro', 'Embothrium coccineum', 'Ciruelillo, Fosforito', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo patagónico de espectaculares flores rojo escarlata en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/358916460/large.jpg', ARRAY['https://static.inaturalist.org/photos/175737442/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/3213104/large.jpg', 'https://static.inaturalist.org/photos/598857713/large.jpg', 'https://static.inaturalist.org/photos/173928915/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/176863042/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Embothrium coccineum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Chañar', 'Geoffroea decorticans', 'Chañaral, Chañar criollo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de corteza verde que se descascara y flores amarillo oro.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/97359598/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/234996029/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/153988431/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/315810268/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/61471469/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/268713654/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Geoffroea decorticans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Algarrobo Negro', 'Neltuma nigra', 'Algarrobo criollo, Árbol negro', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de gran rusticidad y sombra ligera para el centro y norte.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/342730678/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/253917630/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/248824318/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/247782476/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/328287150/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/176580882/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Neltuma nigra')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Quebracho Blanco', 'Aspidosperma quebracho-blanco', 'Quebracho', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo argentino de copa alta y ramas colgantes resistente a la sequía.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/688271860/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/282621231/large.jpeg', 'https://static.inaturalist.org/photos/334837382/large.jpeg', 'https://static.inaturalist.org/photos/603511423/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/207652389/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/237142628/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aspidosperma quebracho-blanco')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Mistol', 'Sarcomphalus mistol', 'Mistolero, Sacha mistol', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo del monte y chaco argentino con frutos dulces comestibles.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/58494894/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/618695612/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/766248224/large.jpg', 'https://static.inaturalist.org/photos/460717377/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/451492645/large.jpeg', 'https://static.inaturalist.org/photos/48582419/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sarcomphalus mistol')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Molle de Beber', 'Lithraea molleoides', 'Chichita, Molle dulce', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo serrano siempreverde muy usado en veredas y jardines nativos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/584447326/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/439140511/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/64478697/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/457789298/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/643880257/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/332486579/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Lithraea molleoides')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Tabaquillo', 'Polylepis australis', 'Queñoa serrana', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de las sierras de Córdoba de corteza hojosa color canela.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/233127642/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/677877107/large.jpg', 'https://static.inaturalist.org/photos/653497497/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/117078461/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/429489579/large.jpeg', 'https://static.inaturalist.org/photos/195110340/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Polylepis australis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Guayacán', 'Caesalpinia paraguariensis', 'Guayacán negro, Ibirá berá', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de corteza lisa moteada muy ornamental y madera dura.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/574209024/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/151450019/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/305931195/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/586666737/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/289935451/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/360140256/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Caesalpinia paraguariensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lapacho Negro', 'Handroanthus heptaphyllus', 'Lapacho morado, Tayí', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo del litoral de floración rosada intensa en primavera.',
  'https://static.inaturalist.org/photos/165853417/large.jpg', ARRAY['https://static.inaturalist.org/photos/419092415/large.jpeg', 'https://static.inaturalist.org/photos/319348908/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/136599843/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/53293494/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/238904317/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Handroanthus heptaphyllus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Timbó', 'Enterolobium contortisiliquum', 'Oreja de negro, Pacará', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de gran porte y copa amplia en sombrilla para parques.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/147548968/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/147039230/large.jpg', 'https://static.inaturalist.org/photos/17817589/large.jpg', 'https://static.inaturalist.org/photos/126144063/large.jpeg', 'https://static.inaturalist.org/photos/490547444/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5885995/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Enterolobium contortisiliquum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cebil Colorado', 'Anadenanthera colubrina', 'Curupay, Angico', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo de follaje plumoso fino y corteza ornamental.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/196839075/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/484543589/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/25516468/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/547379762/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/222464155/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/692081810/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Anadenanthera colubrina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Palo Cruz', 'Tabebuia nodosa', 'Tororatá, Huiñaj', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbolito nativo chaqueño que anuncia la lluvia con flores amarillas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/254682420/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/333123546/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/315477559/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/120385444/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110606506/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/248249736/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Tabebuia nodosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Guaran Amarillo', 'Tecoma stans', 'Guaranguay, Roble amarillo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto o arbolito nativo de racimos amarillo brillante casi todo el año.',
  'https://static.inaturalist.org/photos/44663427/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/451494599/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/641863228/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/333480888/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/59333688/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/112590162/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Tecoma stans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lagaña de Perro', 'Caesalpinia gilliesii', 'Barba de chivo, Mal de ojo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto nativo muy rústico de flores amarillas con largos estambres rojos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/579206616/large.jpg', ARRAY['https://static.inaturalist.org/photos/85314893/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/94430/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/587613375/large.jpg', 'https://static.inaturalist.org/photos/354265609/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/162148266/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Caesalpinia gilliesii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Verbena Rastrera', 'Glandularia peruviana', 'Margarita punzó, Verbena roja', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Cubresuelos nativo pampeano de flores rojo escarlata muy resistente.',
  'https://static.inaturalist.org/photos/325957108/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/344698402/large.jpg', 'https://static.inaturalist.org/photos/247344445/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/250441962/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/344331987/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/751957124/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Glandularia peruviana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Margarita Amarilla Nativa', 'Sphagneticola trilobata', 'Wedelia, Margarita rastrera', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Cubresuelos vigoroso de follaje brillante y flores amarillas todo el verano.',
  'https://static.inaturalist.org/photos/105146386/large.jpg', ARRAY['https://static.inaturalist.org/photos/185780840/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/366806657/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/25874811/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5082839/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/176466942/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sphagneticola trilobata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Muhlenbergia', 'Muhlenbergia capillaris', 'Pasto nube rosa, Muhly rosa', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Gramínea que forma una nube rosada espectacular en otoño a pleno sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/550409919/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/320954512/large.jpeg', 'https://static.inaturalist.org/photos/51192822/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/715272189/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/241551399/large.jpeg', 'https://static.inaturalist.org/photos/230538112/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Muhlenbergia capillaris')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pennisetum Verde', 'Cenchrus alopecuroides', 'Cola de zorro enana, Pennisetum', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Gramínea compacta de espigas plumosas crema muy resistente al frío y calor.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/162254685/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/313995831/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/323079476/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/227897191/large.jpg', 'https://static.inaturalist.org/photos/328977485/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/440408166/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cenchrus alopecuroides')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Festuca Azul', 'Festuca glauca', 'Festuca azulada, Pasto azul', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Mata compacta de hojas finas azul plateado ideal para rocallas y bordes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/650929356/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/761528706/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/206230248/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/559540940/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/51316205/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/556556139/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Festuca glauca')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Papiro Egipcio', 'Cyperus papyrus', 'Papiro del Nilo, Papiro gigante', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Planta acuática o palustre escultural de penachos altos plumosos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/13488403/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/309639791/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/307339364/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/700552884/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/61816693/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/305780499/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cyperus papyrus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Iris Amarillo', 'Iris pseudacorus', 'Lirio amarillo de agua', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Iris muy vigoroso para bordes de estanques y suelos húmedos soleados.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/249618055/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/280029495/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/206813564/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/68027860/large.jpeg', 'https://static.inaturalist.org/photos/131367000/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/111965570/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Iris pseudacorus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Canna Tropicanna', 'Canna indica Tropicanna', 'Achira variegada, Caña de Indias rayada', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Hojas espectaculares rayadas en púrpura, naranja y verde con flores naranjas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/765859529/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/431350489/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/445977417/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/706243093/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/62136426/large.jpg', 'https://static.inaturalist.org/photos/171447637/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Canna indica Tropicanna')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Almendro', 'Prunus dulcis', 'Almendro común', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Frutal caduco de floración blanco-rosada muy temprana a fines del invierno.',
  'https://static.inaturalist.org/photos/125145439/large.jpeg', ARRAY['https://static.inaturalist.org/photos/4448704/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/253759654/large.png', 'https://inaturalist-open-data.s3.amazonaws.com/photos/32040410/large.jpg', 'https://static.inaturalist.org/photos/184806786/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/385775248/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Prunus dulcis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Nogal Europeo', 'Juglans regia', 'Nogal común, Nuez criolla', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol frutal de gran porte para quintas y zonas templadas de Argentina.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/391132860/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/75218095/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/42116850/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/187326519/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/81587166/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/669715457/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Juglans regia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pecán', 'Carya illinoinensis', 'Nuez pecán, Nogal pecán', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Muy cultivado en el Delta y provincia de Buenos Aires por sus nueces dulces.',
  'https://static.inaturalist.org/photos/2390352/large.jpg', ARRAY['https://static.inaturalist.org/photos/228292707/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/88928362/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/83534675/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57564501/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/549037201/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Carya illinoinensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Avellano', 'Corylus avellana', 'Avellano europeo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto frutal resistente al frío muy cultivado en Patagonia y Buenos Aires.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/51333859/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/263059246/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/202451959/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/486521028/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/103994135/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/622929475/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Corylus avellana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Castaño', 'Castanea sativa', 'Castaño común', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol frutal de copa amplia para suelos profundos y climas templados.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/87050840/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/60553519/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/162093655/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/97092176/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/164390526/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/229400662/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Castanea sativa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Olmo Europeo', 'Ulmus minor', 'Olmo común', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol rústico de rápido crecimiento y buena sombra para parques.',
  'https://static.inaturalist.org/photos/98531968/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/76904242/large.jpeg', 'https://static.inaturalist.org/photos/200732124/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/231846457/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/179855214/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/179501003/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ulmus minor')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Tilo', 'Tilia × europaea', 'Tilo común, Tilo de vereda', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Clásico árbol de vereda argentino cuyas flores perfumadas se usan en té.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/69296993/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/747047264/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/650013376/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/48800217/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/129868669/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/79994642/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Tilia × europaea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Plátano de Sombra', 'Platanus × hispanica', 'Plátano común', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol urbano de gran porte, corteza moteada y sombra densa en verano.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/563900775/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/583706390/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/37928715/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/299902846/large.jpg', 'https://static.inaturalist.org/photos/479074999/large.jpg', 'https://static.inaturalist.org/photos/271259209/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Platanus × hispanica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Paraíso', 'Melia azedarach', 'Árbol del paraíso, Cinamomo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol muy común en Argentina de racimos lilas perfumados en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/647295999/large.jpg', ARRAY['https://static.inaturalist.org/photos/200731644/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/125348591/large.jpg', 'https://static.inaturalist.org/photos/32417237/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/318425178/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/491362206/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Melia azedarach')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Paraíso Sombrilla', 'Melia azedarach Umbraculiformis', 'Paraíso sombrilla', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Variedad de copa aparasolada muy usada en patios y veredas chicas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/647295999/large.jpg', ARRAY['https://static.inaturalist.org/photos/200731644/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/125348591/large.jpg', 'https://static.inaturalist.org/photos/32417237/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/318425178/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/491362206/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Melia azedarach Umbraculiformis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Álamo Piramidal', 'Populus nigra Italica', 'Álamo criollo, Álamo italiano', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol columnar altísimo clásico de cortinas rompe-vientos en Cuyo y Patagonia.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/281436167/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/682708212/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/667677838/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/591102699/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/130547479/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/130772959/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Populus nigra Italica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Eucalipto Cinérea', 'Eucalyptus cinerea', 'Eucalipto plateado, Eucalipto dólar', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Muy buscado en viveros por sus hojas redondas azul plateado para floristería.',
  'https://static.inaturalist.org/photos/120679473/large.jpeg', ARRAY['https://static.inaturalist.org/photos/250303921/large.jpg', 'https://static.inaturalist.org/photos/362128837/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/70297125/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/107009617/large.jpeg', 'https://static.inaturalist.org/photos/285083025/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Eucalyptus cinerea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Eucalipto Medicinal', 'Eucalyptus globulus', 'Eucalipto blanco, Eucalipto común', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol de rápido crecimiento con hojas ricas en aceites esenciales.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/47696646/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/164759461/large.jpg', 'https://static.inaturalist.org/photos/469673716/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/674129667/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/344581902/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/251002284/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Eucalyptus globulus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Brachychiton Rosado', 'Brachychiton discolor', 'Árbol botella rosado', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol ornamental de grandes flores acampanadas rosa aterciopelado.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/168594590/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/297945603/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348956223/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/711328258/large.jpg', 'https://static.inaturalist.org/photos/721486577/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/707119955/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Brachychiton discolor')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Albaricoque (Damasco)', 'Prunus armeniaca', 'Damasco, Albaricoquero', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Frutal clásico de jardines argentinos de frutos dulces anaranjados en verano.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/504065070/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/367764364/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/70495714/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/753703056/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/20460950/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/488191593/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Prunus armeniaca')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cerezo', 'Prunus avium', 'Cerezo dulce, Guindo', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Frutal ideal para zonas frías de Patagonia, Mendoza y sur bonaerense.',
  'https://static.inaturalist.org/photos/135345776/large.jpg', ARRAY['https://static.inaturalist.org/photos/204431868/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/128275595/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/288414639/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/49430486/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/296102381/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Prunus avium')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kaki', 'Diospyros kaki', 'Caqui, Palosanto', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Frutal caduco muy ornamental en otoño cuando sus frutos naranjas cuelgan sin hojas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/337270830/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/295897347/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/537895181/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/284432245/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/24106375/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/291614851/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Diospyros kaki')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Frambueso', 'Rubus idaeus', 'Frambuesa roja', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto frutal de bayas rojas muy productivo en climas templados y fríos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/217840461/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/607109928/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/409150628/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/544055585/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/211909284/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/565448882/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Rubus idaeus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Zarzamora sin Espinas', 'Rubus fruticosus Thornfree', 'Mora sin espinas', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto apoyante muy fácil de cosechar y resistente a heladas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/332754803/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/682923299/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/551829655/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/555276840/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/581715210/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/595283062/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Rubus fruticosus Thornfree')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Arándano', 'Vaccinium corymbosum', 'Blueberry, Arándano azul', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto acidófilo de frutos antioxidantes y hermoso follaje rojo otoñal.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/140441685/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/404683762/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/314275984/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/14836632/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/122564875/large.jpeg', 'https://static.inaturalist.org/photos/446449086/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Vaccinium corymbosum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Grosellero Negro (Cassis)', 'Ribes nigrum', 'Cassis, Grosellero', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto frutal de clima templado-frío muy usado en dulces patagónicos.',
  'https://static.inaturalist.org/photos/44605207/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/285380376/large.jpeg', 'https://static.inaturalist.org/photos/83376581/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/382485213/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/724690240/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ribes nigrum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Olivo Arbequina', 'Olea europaea Arbequina', 'Olivo compacto, Olivo enano', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Variedad compacta muy productiva ideal para macetones en patios y balcones.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/191501549/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/754570108/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/712174255/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/524355620/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/602303597/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/687346501/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Olea europaea Arbequina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Vid Moscatel', 'Vitis vinifera', 'Parra, Uva de mesa', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora frutal clásica para pérgolas soleadas que da sombra y uvas dulces.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/199384152/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/687408148/large.jpg', 'https://static.inaturalist.org/photos/151247189/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/38281350/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/10117680/large.jpg', 'https://static.inaturalist.org/photos/20631714/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Vitis vinifera')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kiwi', 'Actinidia deliciosa', 'Parra de kiwi', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora vigorosa para pérgolas; requiere planta macho y hembra para fructificar.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/184440318/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/239630364/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/64564274/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/9452009/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/282689290/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/214505135/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Actinidia deliciosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Maracuyá', 'Passiflora edulis', 'Fruta de la pasión, Mburucuyá comestible', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora vigorosa de flores exóticas y frutos ácidos aromáticos en verano.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/85916365/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/124905501/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/148725114/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/563322778/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/104176884/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/194608701/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Passiflora edulis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Jazmín de Chile (Mandevilla Blanca)', 'Mandevilla laxa', 'Jazmín del país argentino, Jazmín chileno', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora nativa del norte argentino de grandes flores blancas muy perfumadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/593628370/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/605285943/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/70295583/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/344704015/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/604529838/large.jpg', 'https://static.inaturalist.org/photos/475619547/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mandevilla laxa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Enredadera de Coral', 'Antigonon leptopus', 'Cadena de amor, Bellísima', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora de racimos rosa intenso que florece todo el verano al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/25523008/large.jpg', ARRAY['https://static.inaturalist.org/photos/383889383/large.jpeg', 'https://static.inaturalist.org/photos/292046966/large.jpeg', 'https://static.inaturalist.org/photos/37317982/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/138038532/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/384126985/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Antigonon leptopus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ipomea (Campanilla)', 'Ipomoea purpurea', 'Campanilla morada, Gloria de la mañana', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora rápida de flores en trompeta violetas, azules o rosadas por la mañana.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/338150047/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/509186871/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/53797755/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/58026446/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/235202899/large.jpeg', 'https://static.inaturalist.org/photos/91665558/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ipomoea purpurea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ojo de Poeta', 'Thunbergia alata', 'Susana de ojos negros, Tunbergia', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora muy popular en balcones con flores naranja o amarillas de centro negro.',
  'https://static.inaturalist.org/photos/4810541/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/169771808/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/173120449/large.jpeg', 'https://static.inaturalist.org/photos/8551992/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/180832194/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/44198883/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Thunbergia alata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Campsis', 'Campsis radicans', 'Trompeta trepadora, Bignonia roja', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora caduca muy rústica de flores tubulares rojo naranja que atraen picaflores.',
  'https://static.inaturalist.org/photos/81217713/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/325511045/large.jpg', 'https://static.inaturalist.org/photos/226988082/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/725582413/large.jpg', 'https://static.inaturalist.org/photos/658197339/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/42837555/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Campsis radicans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Hiedra Variegada', 'Hedera helix Glacier', 'Hiedra disciplinada, Hiedra blanca', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Hojas verde grisáceo con bordes blancos muy luminosa para sombra.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/639524258/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/59205514/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/187573263/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/707495447/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/444461916/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/38428455/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hedera helix Glacier')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crataegus', 'Crataegus monogyna', 'Espino albar, Majuelo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto o arbolito espinoso para cercos defensivos con flores blancas y frutos rojos.',
  'https://static.inaturalist.org/photos/575960094/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/57921821/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/169763327/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/284522486/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/91816858/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/168530698/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crataegus monogyna')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pyracantha Amarilla', 'Pyracantha coccinea Soleil dOr', 'Espino de fuego amarillo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto para cercos seguros que se llena de frutos amarillo oro en otoño.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/232097052/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/174157651/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/104734698/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/579271484/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/241501906/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/129585542/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pyracantha coccinea Soleil dOr')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Berberis Verde', 'Berberis thunbergii', 'Agracejo, Berberis', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto espinoso muy resistente ideal para cercos bajos y coloración otoñal.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/11921609/large.jpeg', ARRAY['https://static.inaturalist.org/photos/156974438/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/101160965/large.jpg', 'https://static.inaturalist.org/photos/101775012/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/101730775/large.jpg', 'https://static.inaturalist.org/photos/89846115/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Berberis thunbergii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kerria', 'Kerria japonica', 'Rosa de Japón, Kerria doble', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto arqueado de pompones amarillos en primavera ideal para media sombra.',
  'https://static.inaturalist.org/photos/196477670/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/636963476/large.jpg', 'https://static.inaturalist.org/photos/129342056/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/68450920/large.jpg', 'https://static.inaturalist.org/photos/307971417/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/734816888/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kerria japonica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Weigela', 'Weigela florida', 'Veigela rosada', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto caduco de flores acampanadas rosadas muy abundante en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/638302263/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/247437351/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/655040263/large.jpg', 'https://static.inaturalist.org/photos/279633546/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/134529760/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/672645231/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Weigela florida')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Deutzia', 'Deutzia gracilis', 'Celinda enana, Deutzia blanca', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto compacto de racimos blancos en primavera ideal para macetas y bordes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/646277745/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/8137662/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/16704530/large.jpg', 'https://static.inaturalist.org/photos/36965252/large.jpeg', 'https://static.inaturalist.org/photos/677410315/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/121455372/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Deutzia gracilis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Philadelphus (Celinda)', 'Philadelphus coronarius', 'Jazmín de los poetas, Celinda', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto caduco de flores blancas con intenso perfume a azahar.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/103398269/large.jpg', ARRAY['https://static.inaturalist.org/photos/77846830/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/28925940/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/292868816/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/374584562/large.jpeg', 'https://static.inaturalist.org/photos/128181087/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Philadelphus coronarius')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lila Común', 'Syringa vulgaris', 'Lilo, Lila perfumada', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto clásico de climas templados con panojas lilas muy aromáticas.',
  'https://static.inaturalist.org/photos/34129056/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/124646587/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57481092/large.jpeg', 'https://static.inaturalist.org/photos/18619096/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/501890529/large.jpeg', 'https://static.inaturalist.org/photos/531689797/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Syringa vulgaris')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Viburno Bola de Nieve', 'Viburnum opulus', 'Bola de nieve, Mundillo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto de grandes pompones blancos en primavera y follaje rojo en otoño.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/167101616/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/156700953/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/178183467/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/50774130/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/51178581/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/334844139/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Viburnum opulus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Nandina Enana (Firepower)', 'Nandina domestica Firepower', 'Bambú sagrado enano', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto compacto sin frutos cuyo follaje se vuelve rojo intenso en invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/119609169/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/166273591/large.jpg', 'https://static.inaturalist.org/photos/547688166/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5297778/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/583524595/large.jpg', 'https://static.inaturalist.org/photos/31531455/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Nandina domestica Firepower')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aucuba', 'Aucuba japonica', 'Laurel manchado, Aucuba dorada', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto de sombra total con hojas verdes salpicadas de amarillo oro.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/605324136/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/347767668/large.jpg', 'https://static.inaturalist.org/photos/366578971/large.jpg', 'https://static.inaturalist.org/photos/259790126/large.jpg', 'https://static.inaturalist.org/photos/61996718/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/278657419/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aucuba japonica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Fatsia Japonica', 'Fatsia japonica', 'Aralia, Higuera de castor', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto tropicalizado de grandes hojas palmeadas ideal para patios sombríos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/134188789/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/357451722/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/36529973/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5105105/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/107408900/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/130594913/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Fatsia japonica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aspidistra de Exterior (Liriope Variegado)', 'Liriope muscari Variegata', 'Liriope disciplinado, Cinta de jardín', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Mata de hojas arqueadas verdes con borde amarillo y espigas violetas.',
  'https://static.inaturalist.org/photos/162521330/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/226096816/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/424378136/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/93040259/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/230314265/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/224122408/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Liriope muscari Variegata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Agapanto Enano', 'Agapanthus praecox Nana', 'Agapanto chico, Agapanto Peter Pan', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Variedad baja muy florífera ideal para macetas y borduras soleadas.',
  'https://static.inaturalist.org/photos/238731424/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/338140925/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/331138531/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/157150772/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/535885051/large.jpg', 'https://static.inaturalist.org/photos/60979410/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Agapanthus praecox Nana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Clivia Amarilla', 'Clivia miniata Citrina', 'Clivia crema, Lirio amarillo de sombra', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Variedad de flores amarillo pastel ideal para patios bajo árboles.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/441106076/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/452300049/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/339240578/large.jpg', 'https://static.inaturalist.org/photos/434472834/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/435881711/large.jpg', 'https://static.inaturalist.org/photos/681544727/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Clivia miniata Citrina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Amarilis', 'Hippeastrum × hybridum', 'Azucena roja, Amaryllis', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Bulbosa espectacular de enormes flores en trompeta rojas, blancas o rayadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/275187364/large.jpeg', ARRAY['https://static.inaturalist.org/photos/291856055/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/472299239/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/547543879/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/336115277/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/618147319/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hippeastrum × hybridum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ranúnculo', 'Ranunculus asiaticus', 'Marimoña, Francesilla', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Flor de estación invernal-primaveral con pétalos muy apretados tipo peonía.',
  'https://static.inaturalist.org/photos/116756756/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/187237818/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/457670883/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/566720871/large.jpg', 'https://static.inaturalist.org/photos/379237395/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/117244555/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ranunculus asiaticus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Anémona de Jardín', 'Anemone coronaria', 'Anémona de flor, Amapola de viento', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Flores intensas azules, rojas o blancas de centro oscuro en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/30160970/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/178362376/large.jpeg', 'https://static.inaturalist.org/photos/175052520/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/588157026/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/24027046/large.jpeg', 'https://static.inaturalist.org/photos/463093874/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Anemone coronaria')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Prímula Obcónica', 'Primula obconica', 'Primavera de interior, Prímula alta', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Floración abundante desde otoño a primavera en galerías y patios luminosos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/631354072/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/635149130/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/631354031/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/631354057/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/631353907/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/635149008/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Primula obconica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Copete Gigante', 'Tagetes erecta Crackerjack', 'Tagete alto, Clavelón africano', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Anual de verano con grandes pompones amarillos y naranjas que repelen plagas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/237806209/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/26271201/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/663352302/large.jpg', 'https://static.inaturalist.org/photos/313223158/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348913423/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30404707/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Tagetes erecta Crackerjack')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Vinca de Madagascar', 'Catharanthus roseus', 'Alegría del hogar de sol, Chavelita, Vinca', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Súper resistente al calor del verano argentino con flores continuas al pleno sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/366810921/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/323145905/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/670022991/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/123786286/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/520018239/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/519128398/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Catharanthus roseus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Verdolaga de Flor (Portulaca)', 'Portulaca oleracea Umbraticola', 'Flor de seda ancha, Verdolaga ornamental', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Rastrera suculenta de colores neón que ama el sol fuerte y poco riego.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/564710382/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/41934340/large.jpg', 'https://static.inaturalist.org/photos/546412553/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/525304668/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/736738326/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/698717123/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Portulaca oleracea Umbraticola')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aglaonema Red Valentine', 'Aglaonema commutatum Red Valentine', 'Aglaonema roja, Siempreverde chino rojo', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas manchadas en rojo fucsia y verde muy tolerante a interiores poco luminosos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/525709407/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/104347629/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/347125729/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/434009559/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/262961259/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/718301306/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aglaonema commutatum Red Valentine')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Alocasia Black Velvet', 'Alocasia reginula', 'Terciopelo negro, Alocasia negra', 'Interior', 'Intermedia',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Compacta de hojas casi negras aterciopeladas con venas blanco plata.',
  'https://static.inaturalist.org/photos/208932442/large.jpeg', ARRAY['https://static.inaturalist.org/photos/158331882/large.jpeg', 'https://static.inaturalist.org/photos/109260625/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/236074805/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/21652497/large.jpg', 'https://static.inaturalist.org/photos/352777881/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Alocasia reginula')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Alocasia Silver Dragon', 'Alocasia baginda Silver Dragon', 'Dragón plateado', 'Interior', 'Intermedia',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas gruesas color plata metalizado con nervaduras verde oscuro.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/579207780/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/645680754/large.jpg', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/47/PXL_20220721_201128151.jpg/1280px-PXL_20220721_201128151.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/47/Alocasia_baginda_-3-NRI_Layout-bengaluru-India.jpg/1280px-Alocasia_baginda_-3-NRI_Layout-bengaluru-India.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/49/Alocasia_baginda_-1-NRI_Layout-bengaluru-India.jpg/1280px-Alocasia_baginda_-1-NRI_Layout-bengaluru-India.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/bc/Alocasia_baginda_-2-NRI_Layout-bengaluru-India.jpg/1280px-Alocasia_baginda_-2-NRI_Layout-bengaluru-India.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Alocasia baginda Silver Dragon')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Alocasia Stingray', 'Alocasia macrorrhizos Stingray', 'Alocasia mantarraya', 'Interior', 'Intermedia',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas con forma inconfundible de mantarraya y larga cola en la punta.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/583506299/large.jpg', ARRAY['https://static.inaturalist.org/photos/371912866/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/227806985/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/228346608/large.jpg', 'https://static.inaturalist.org/photos/130597238/large.jpg', 'https://static.inaturalist.org/photos/446992853/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Alocasia macrorrhizos Stingray')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Anthurium Jungle King', 'Anthurium plowmanii', 'Anturio gigante, Anturio hoja de repollo', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Roseta de grandes hojas onduladas verde brillante muy escultórica.',
  'https://static.inaturalist.org/photos/96278148/large.jpeg', ARRAY['https://static.inaturalist.org/photos/28087568/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/350477249/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/515613829/large.jpg', 'https://static.inaturalist.org/photos/24763737/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/722729379/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Anthurium plowmanii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Begonia Maculata Wightii', 'Begonia maculata Wightii', 'Begonia alas de ángel, Begonia lunares', 'Interior', 'Intermedia',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas asimétricas con lunares blancos definidos y envés rojo vino.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/62385682/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/605356319/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/261787115/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/373462072/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/261311703/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/535599297/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Begonia maculata Wightii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Calathea Network', 'Goeppertia kegeljanii Network', 'Calatea red, Calatea cuadriculada', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Patrón natural pixelado muy llamativo y más tolerante que otras calateas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/105628998/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/635283170/large.jpg', 'https://static.inaturalist.org/photos/452554094/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/108506519/large.jpg', 'https://static.inaturalist.org/photos/275136245/large.jpeg', 'https://static.inaturalist.org/photos/452531323/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Goeppertia kegeljanii Network')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Calathea Zebrina', 'Goeppertia zebrina', 'Calatea cebra, Planta cebra', 'Interior', 'Intermedia',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas aterciopeladas con franjas verde claro y verde oscuro.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/285257546/large.jpg', ARRAY['https://static.inaturalist.org/photos/203331723/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/290267877/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/530025613/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/466539666/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/501852811/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Goeppertia zebrina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Chamaedorea Seifrizii', 'Chamaedorea seifrizii', 'Palmera bambú, Palmera de caña', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Palmera multipata elegante para interiores luminosos y galerías.',
  'https://static.inaturalist.org/photos/28731285/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/45262925/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/267730214/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/55069319/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/266839709/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/317503664/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Chamaedorea seifrizii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Chlorophytum Bonnie', 'Chlorophytum comosum Bonnie', 'Lazo de amor rizado, Malamadre rulo', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Versión de hojas rizadas con franja blanca central ideal para macetas colgantes.',
  'https://static.inaturalist.org/photos/737929661/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/293586543/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/468217396/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/580123111/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13474418/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31055506/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Chlorophytum comosum Bonnie')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cordyline Kiwi', 'Cordyline fruticosa Kiwi', 'Drácena kiwi, Palo de agua rojo', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas verdes con bordes amarillo lima y rosado intenso muy vistosa.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/107069340/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/757183538/large.jpg', 'https://static.inaturalist.org/photos/404880823/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/258818599/large.jpeg', 'https://static.inaturalist.org/photos/316093527/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/457202992/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cordyline fruticosa Kiwi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Dieffenbachia Camilla', 'Dieffenbachia seguine Camilla', 'Diefembaquia blanca, Lotería blanca', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas casi totalmente blanco crema con fino borde verde oscuro.',
  'https://static.inaturalist.org/photos/246455801/large.jpg', ARRAY['https://static.inaturalist.org/photos/257417269/large.jpg', 'https://static.inaturalist.org/photos/350818089/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/437473650/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/159458233/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/376453860/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Dieffenbachia seguine Camilla')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Dracaena Janet Craig', 'Dracaena fragrans Janet Craig', 'Drácena verde, Palo de agua compacto', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas verde oscuro brillante muy resistente a oficinas e interiores con poca luz.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/350816292/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/357635106/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464103145/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/530006893/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/540076407/large.jpg', 'https://static.inaturalist.org/photos/245591760/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Dracaena fragrans Janet Craig')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Dracaena Lemon Lime', 'Dracaena fragrans Lemon Lime', 'Drácena limón, Drácena rayada', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Franjas verde neón y blanco que iluminan cualquier rincón del living.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/350816292/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/357635106/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464103145/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/530006893/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/540076407/large.jpg', 'https://static.inaturalist.org/photos/245591760/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Dracaena fragrans Lemon Lime')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Epipremnum N Joy', 'Epipremnum aureum N Joy', 'Potus N Joy, Potus blanco y verde', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Potus compacto de hojas pequeñas con manchas blancas bien definidas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/337751865/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/612954640/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/583761308/large.jpg', 'https://static.inaturalist.org/photos/342486201/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/512185995/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/175584548/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Epipremnum aureum N Joy')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ficus Alii', 'Ficus maclellandii', 'Ficus hoja larga, Ficus sauce', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Ficus elegante de hojas largas y angostas colgantes más resistente que el Benjamina.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/671467351/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/671886878/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/654122460/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/625190954/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/357947145/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/609207104/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ficus maclellandii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Helecho Nido de Ave', 'Asplenium nidus Crispy Wave', 'Helecho lechuga, Asplenium rizado', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas gruesas muy onduladas que retienen bien la humedad en interiores.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/229647576/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/506532978/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/634222570/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/561406450/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/582801019/large.jpg', 'https://static.inaturalist.org/photos/252012910/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Asplenium nidus Crispy Wave')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Hoya Wayetii', 'Hoya wayetii', 'Flor de cera hoja larga', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas alargadas con borde oscuro y racimos de flores rojo terciopelo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/60429544/large.jpeg', ARRAY['https://static.inaturalist.org/photos/54586286/large.jpeg', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b2/Hoya_wayetii_%283610163309%29.jpg/1280px-Hoya_wayetii_%283610163309%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1b/Hoya_wayetii.jpg/1280px-Hoya_wayetii.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c0/Hoya_wayetii_3441.jpg/1280px-Hoya_wayetii_3441.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6a/%E5%A8%81%E7%89%B9%E6%AF%AC%E8%98%AD_Hoya_wayetii_-%E6%B3%A2%E8%98%AD_Krakow_Jagiellonian_University_Botanic_Garden%2C_Poland-_%2836375335270%29.jpg/1280px-%E5%A8%81%E7%89%B9%E6%AF%AC%E8%98%AD_Hoya_wayetii_-%E6%B3%A2%E8%98%AD_Krakow_Jagiellonian_University_Botanic_Garden%2C_Poland-_%2836375335270%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hoya wayetii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Maranta Lemon Lime', 'Maranta leuconeura Lemon Lime', 'Planta de la oración lima', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Nervaduras verde neón sobre fondo verde oscuro; cierra sus hojas de noche.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/433958851/large.jpeg', ARRAY['https://static.inaturalist.org/photos/455373057/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/235794767/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/460663956/large.jpg', 'https://static.inaturalist.org/photos/31005550/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/473511995/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Maranta leuconeura Lemon Lime')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Peperomia Hope', 'Peperomia rotundifolia Hope', 'Peperomia esperanza, Peperomia moneda', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Tallos colgantes con hojas redondas gruesas en grupos de a tres.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/143021408/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/337479399/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/14171960/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63234380/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/116712200/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/337478535/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Peperomia rotundifolia Hope')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Philodendron White Princess', 'Philodendron erubescens White Princess', 'Filodendro princesa blanca', 'Interior', 'Intermedia',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas verdes con variegación blanco puro y tallos con tonos rosados.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/239717257/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/247906572/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/228149138/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/259972015/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/170121688/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/650726262/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Philodendron erubescens White Princess')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Philodendron Imperial Green', 'Philodendron Imperial Green', 'Filodendro imperial verde', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Porte compacto no trepador de grandes hojas verde esmeralda brillante.',
  'https://static.inaturalist.org/photos/555862366/large.jpg', ARRAY['https://static.inaturalist.org/photos/379241306/large.jpg', 'https://static.inaturalist.org/photos/379241315/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/626850532/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/233768015/large.jpeg', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/93/Syngonium_podophyllum_%27Imperial_White%27_%28357075620%29.jpg/960px-Syngonium_podophyllum_%27Imperial_White%27_%28357075620%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Philodendron Imperial Green')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Philodendron Prince of Orange', 'Philodendron Prince of Orange', 'Filodendro príncipe naranja', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Cada hoja nueva brota naranja cobrizo brillante antes de virar al verde.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b3/Starr_070906-8786_Philodendron_sp..jpg/1280px-Starr_070906-8786_Philodendron_sp..jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d7/Starr_070906-8787_Philodendron_sp..jpg/1280px-Starr_070906-8787_Philodendron_sp..jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/34/Philodendron_%27Prince_of_Orange%27_kz2.jpg/1280px-Philodendron_%27Prince_of_Orange%27_kz2.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/38/Philodendron_%27Prince_of_Orange%27_kz1.jpg/1280px-Philodendron_%27Prince_of_Orange%27_kz1.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/ff/Philodendron_%27Prince_of_Orange%27_kz5.jpg/1280px-Philodendron_%27Prince_of_Orange%27_kz5.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/23/Philodendron_%27Prince_of_Orange%27_kz3.jpg/1280px-Philodendron_%27Prince_of_Orange%27_kz3.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Philodendron Prince of Orange')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sansevieria Laurentii', 'Dracaena trifasciata Laurentii', 'Lengua de suegra borde amarillo', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'La clásica lengua de suegra con franjas amarillo oro en los bordes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/648083565/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/404036621/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/705323465/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/178683816/large.jpeg', 'https://static.inaturalist.org/photos/281036121/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/338046830/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Dracaena trifasciata Laurentii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Syngonium Confetti', 'Syngonium podophyllum Confetti', 'Singonio confeti, Singonio rosado', 'Interior', 'Fácil',
  'Luz indirecta brillante', 'Moderado, dejando secar la capa superior', 'Interior luminoso', 'Sustrato suelto con buen drenaje y perlita', 'Consultar toxicidad específica', 'Hojas verde pálido salpicadas de manchas rosa pastel.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/254746886/large.jpeg', ARRAY['https://static.inaturalist.org/photos/55041959/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/173299778/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/210855865/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60565562/large.jpeg', 'https://static.inaturalist.org/photos/130345482/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Syngonium podophyllum Confetti')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Vera Barbadensis', 'Aloe vera', 'Sábila medicinal, Aloe común', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'El clásico aloe medicinal de gel transparente para quemaduras y piel.',
  'https://static.inaturalist.org/photos/448464854/large.jpeg', ARRAY['https://static.inaturalist.org/photos/233472189/large.jpeg', 'https://static.inaturalist.org/photos/258108171/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/132309458/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/181847230/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/596775495/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe vera')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Tigre (Gasteraloe)', '× Gasteraloe Flow', 'Aloe flujo, Gasteraloe', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Híbrido compacto verde oscuro con puntitos blancos en relieve.',
  'https://static.inaturalist.org/photos/108262400/large.jpg', ARRAY['https://static.inaturalist.org/photos/36821229/large.jpeg', 'https://static.inaturalist.org/photos/88056017/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/89495891/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/439679532/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/95082228/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Gasteraloe Flow')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Hobbit', 'Crassula ovata Hobbit', 'Orejas de Shrek, Jade hobbit', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas tubulares curvadas con puntas rojas muy buscada en viveros.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/241998621/large.jpeg', ARRAY['https://static.inaturalist.org/photos/229727669/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/265897189/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/126892899/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/118371952/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/413167305/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula ovata Hobbit')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Subsessilis', 'Echeveria peacockii', 'Echeveria azul pavo real', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas verde azulado cubiertas de pruina blanca con filos rojizos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/13052966/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/12764782/large.jpeg', 'https://static.inaturalist.org/photos/209457210/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/4179653/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/371998434/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/352901579/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria peacockii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Chroma', 'Echeveria Chroma', 'Echeveria croma, Echeveria multicolor', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas brillantes que combinan marrón, rojo, naranja y verde.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/387384018/large.jpeg', ARRAY['https://static.inaturalist.org/photos/336267283/large.jpeg', 'https://static.inaturalist.org/photos/336267289/large.jpeg', 'https://static.inaturalist.org/photos/336267295/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/181166999/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Chroma')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Cubic Frost', 'Echeveria Cubic Frost', 'Echeveria escarcha cúbica', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas aquilladas hacia arriba en tono lila rosado cubiertas de pruina.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/170377081/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/471831942/large.jpeg', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/af/Echeveria_runyonii_%27Topsy_Turvy%27_3.jpg/960px-Echeveria_runyonii_%27Topsy_Turvy%27_3.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/56/Echeveria_runyonii_%27Topsy_Turvy%27_4.jpg/960px-Echeveria_runyonii_%27Topsy_Turvy%27_4.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/34/Echeveria_runyonii_%27Topsy_Turvy%27%2C_Genoa%2C_Italy_-_20060730-02.jpg/960px-Echeveria_runyonii_%27Topsy_Turvy%27%2C_Genoa%2C_Italy_-_20060730-02.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/01/Echeveria_runyonii_%27Topsy_Turvy%27%2C_Maui%2C_Hawaii_-_20070906-01.jpg/960px-Echeveria_runyonii_%27Topsy_Turvy%27%2C_Maui%2C_Hawaii_-_20070906-01.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Cubic Frost')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Topsy Turvy', 'Echeveria runyonii Topsy Turvy', 'Echeveria hojas invertidas', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas curvadas hacia afuera verde plateado que saca muchos hijuelos.',
  'https://static.inaturalist.org/photos/111868616/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/98710595/large.jpeg', 'https://static.inaturalist.org/photos/217059680/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/98710727/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/455507905/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/111753890/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria runyonii Topsy Turvy')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Faucaria Tigrina', 'Faucaria tigrina', 'Boca de tigre, Mandíbula de tigre', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas triangulares con dientecitos blancos en los bordes y flores amarillas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/213027550/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/103896047/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/441997746/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/59960211/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/396716913/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15535807/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Faucaria tigrina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptopetalum Mendozae', 'Graptopetalum mendozae', 'Graptopetalum mini, Suculenta mendoza', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Mini rosetas verde rosado que forman colonias colgantes compactas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/463367439/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/269988990/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/770433529/large.jpg', 'https://static.inaturalist.org/photos/227241068/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/721147249/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/416865272/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Graptopetalum mendozae')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptosedum Bronze', '× Graptosedum Vera Higgins', 'Suculenta bronce, Alpenglow', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas color cobre rojizo muy prolíficas y resistentes al sol pleno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/732273087/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/252923582/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/250717947/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/250717958/large.jpeg', 'https://static.inaturalist.org/photos/89042561/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/328490940/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Graptosedum Vera Higgins')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptosedum Francesco Baldi', '× Graptosedum Francesco Baldi', 'Suculenta azul grisácea', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos colgantes con rosetas gris azulado que se tiñen de rosa en invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/250717947/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/250717958/large.jpeg', 'https://static.inaturalist.org/photos/89042561/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/328490940/large.jpg', 'https://static.inaturalist.org/photos/3448075/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/120162504/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Graptosedum Francesco Baldi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Haworthia Limifolia', 'Haworthiopsis limifolia', 'Planta cocodrilo, Haworthia estriada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas con estrías horizontales en relieve verde oscuro.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/114724058/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/190019569/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57397475/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/247926030/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/633552258/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/748900107/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Haworthiopsis limifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Fedtschenkoi', 'Kalanchoe fedtschenkoi', 'Viera de lavanda, Kalanchoe festoneado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas azuladas con bordes festoneados que sacan hijuelos en los márgenes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/18547999/large.jpg', ARRAY['https://static.inaturalist.org/photos/351100869/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/38311248/large.jpg', 'https://static.inaturalist.org/photos/176282460/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/361245552/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/497397921/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe fedtschenkoi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Othonna Capensis', 'Othonna capensis', 'Collar de rubíes, Suculenta rubí', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Colgante de hojas cilíndricas púrpuras al sol con margaritas amarillas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/128179705/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/652849645/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/195966199/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/18395747/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/657336585/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/601216462/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Othonna capensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyphytum Compactum', 'Pachyphytum compactum', 'Joya pequeña, Dedos facetados', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gorditas con facetas geométricas marcadas como cristales tallados.',
  'https://static.inaturalist.org/photos/384612058/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/294174210/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/19606744/large.jpeg', 'https://static.inaturalist.org/photos/360767671/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/456433142/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/115218866/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pachyphytum compactum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pleiospilos Nelii', 'Pleiospilos nelii', 'Roca partida, Piedra granito', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Parece una piedra partida en dos con grandes flores naranja o amarillo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/399839020/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/218129554/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/218129543/large.jpeg', 'https://upload.wikimedia.org/wikipedia/commons/4/44/Pleiospilos_nelii_flower_1.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail_unscaled', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/01/Pleiospilos_nelii_form.jpg/1280px-Pleiospilos_nelii_form.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c8/Pleiospilos_nelii_flower_2.jpg/1280px-Pleiospilos_nelii_flower_2.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pleiospilos nelii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Adolphii', 'Sedum adolphi', 'Sedum dorado, Sedum cobre', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas carnosas verde amarillo que viran a naranja dorado al sol.',
  'https://static.inaturalist.org/photos/499749074/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/603077575/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/131659850/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/417188118/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/449941778/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/364671503/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum adolphi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Stapelia Variegata', 'Orbea variegata', 'Flor estrella, Cactus estrella', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos carnosos sin espinas y grandes flores estrella moteadas en crema y bordó.',
  'https://static.inaturalist.org/photos/128261335/large.jpg', ARRAY['https://static.inaturalist.org/photos/123763714/large.jpeg', 'https://static.inaturalist.org/photos/35968364/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/62298825/large.jpg', 'https://static.inaturalist.org/photos/124069411/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/146575878/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Orbea variegata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aylostera (Rebutia) Heliosa', 'Aylostera heliosa', 'Rebutia sol, Cactus sol', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Pequeño cactus en colonias con espinas peinadas y flores naranja brillante.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/64425363/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/64425545/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/176015147/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/64425460/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/64425292/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/64425818/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aylostera heliosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cereus Jamacaru', 'Cereus jamacaru', 'Mandacarú, Cardón brasileño', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Cactus columnar muy vigoroso sin espinas en algunas formas (monstruoso/inerme).',
  'https://static.inaturalist.org/photos/460259940/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/76987342/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/406199786/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/227545983/large.jpeg', 'https://static.inaturalist.org/photos/108153305/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/273834310/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cereus jamacaru')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cleistocactus Baumannii', 'Cleistocactus baumannii', 'Ucle, Cola de zorro roja', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Cactus nativo del norte argentino de tallos finos y flores tubulares rojas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/554656539/large.jpg', ARRAY['https://static.inaturalist.org/photos/620200312/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/608283408/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/607455524/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/56815537/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60185322/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cleistocactus baumannii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echinocactus Platyacanthus', 'Echinocactus platyacanthus', 'Biznaga gigante, Asiento de suegra gigante', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Cactus tonel grande de costillas anchas muy resistente al sol pleno.',
  'https://static.inaturalist.org/photos/66959359/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/10419147/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/281943018/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/202493992/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/9294749/large.jpeg', 'https://static.inaturalist.org/photos/38392736/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echinocactus platyacanthus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echinocereus Pectinatus', 'Echinocereus pectinatus', 'Cactus peine, Arcoíris chico', 'Cactus', 'Intermedia',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Espinas cortas pegadas en bandas blancas y rosadas y enormes flores magenta.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/420975496/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/74052815/large.jpeg', 'https://static.inaturalist.org/photos/387886807/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/167750571/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/1115653/large.jpg', 'https://static.inaturalist.org/photos/13787677/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echinocereus pectinatus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echinopsis Eyriesii', 'Echinopsis eyriesii', 'Reina de la noche común, Cactus bola argentino', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'El cactus más tradicional de los patios argentinos con enormes flores blancas perfumadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/337937962/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/74063807/large.jpeg', 'https://static.inaturalist.org/photos/63276295/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63502100/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/330114774/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/102392473/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echinopsis eyriesii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echinopsis Multiplex', 'Echinopsis oxygona f. multiplex', 'Cactus bola rosado, Erizo rosa', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Forma colonias de globos verdes con flores rosadas muy llamativas en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/337937962/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/74063807/large.jpeg', 'https://static.inaturalist.org/photos/63276295/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63502100/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/330114774/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/102392473/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echinopsis oxygona f. multiplex')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Euphorbia Enopla', 'Euphorbia enopla', 'Cactus alfiletero, Euforbia espinosa', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Tallos verdes con costillas marcadas y espinas rojo vino muy decorativas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/30332583/large.jpg', ARRAY['https://static.inaturalist.org/photos/212702372/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15424448/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/724293815/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/159172082/large.jpeg', 'https://static.inaturalist.org/photos/254171382/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Euphorbia enopla')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Gymnocalycium Saglionis', 'Gymnocalycium saglionis', 'Cactus gigante de Salta, Asiento argentino', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Nativo del NOA argentino de gran tamaño, espinas curvas y flores rosadas.',
  'https://static.inaturalist.org/photos/349611184/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/356333776/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/297439503/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/28085218/large.jpeg', 'https://static.inaturalist.org/photos/577507243/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/65188166/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Gymnocalycium saglionis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Gymnocalycium Schickendantzii', 'Gymnocalycium schickendantzii', 'Cactus chato nativo', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Especie nativa argentina de porte bajo y flores blanco rosadas laterales.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/50242432/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/59025623/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/177697251/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/282064148/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/607451050/large.jpg', 'https://static.inaturalist.org/photos/83007846/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Gymnocalycium schickendantzii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Mammillaria Spinossisima', 'Mammillaria spinosissima', 'Cactus irlandés rojo, Biznaga espinosa', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Columnar corto cubierto de espinas rojizas o doradas con corona floral fucsia.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/26814881/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/31241941/large.jpeg', 'https://static.inaturalist.org/photos/27804282/large.jpeg', 'https://static.inaturalist.org/photos/26874409/large.jpeg', 'https://static.inaturalist.org/photos/27805107/large.jpeg', 'https://static.inaturalist.org/photos/67015688/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mammillaria spinosissima')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Mammillaria Zeilmanniana', 'Mammillaria zeilmanniana', 'Corona de rosas, Biznaga rosa', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Pequeño cactus muy florífero que saca corona de flores fucsias desde joven.',
  'https://static.inaturalist.org/photos/4210450/large.jpg', ARRAY['https://static.inaturalist.org/photos/12845818/large.jpg', 'https://static.inaturalist.org/photos/108365571/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/90386133/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/233635230/large.jpg', 'https://static.inaturalist.org/photos/403994592/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mammillaria zeilmanniana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Myrtillocactus Geometrizans Cresta', 'Myrtillocactus geometrizans Cristata', 'Cactus dinosaurio, Garambullo crestado', 'Cactus', 'Intermedia',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Forma crestada ondulada verde azulado muy buscada por coleccionistas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/41561214/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/75633558/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/467063756/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/254472941/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/117303279/large.jpg', 'https://static.inaturalist.org/photos/355185924/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Myrtillocactus geometrizans Cristata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Opuntia Microdasys Rufida', 'Opuntia microdasys var. rufida', 'Orejas de conejo rojas, Nopal ciego', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Pencas redondeadas con puntos aterciopelados color ladrillo rojizo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/6997902/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/5114482/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/20480584/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/12669902/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/277161238/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/463185866/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Opuntia microdasys var. rufida')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Opuntia Quimilo', 'Opuntia quimilo', 'Quimilo, Nopal criollo argentino', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Nopal nativo argentino de grandes pencas, espinas largas y flores rojo naranja.',
  'https://static.inaturalist.org/photos/437930461/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/110192401/large.jpg', 'https://static.inaturalist.org/photos/591402924/large.jpg', 'https://static.inaturalist.org/photos/440921224/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/551219232/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/445488634/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Opuntia quimilo')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachycereus Pringlei', 'Pachycereus pringlei', 'Cardón pelón, Cactus gigante mexicano', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Columnar majestuoso azul verdoso de crecimiento erguido para patios soleados.',
  'https://static.inaturalist.org/photos/75673580/large.jpg', ARRAY['https://static.inaturalist.org/photos/1638213/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/221539618/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/160421334/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/352899687/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/34657423/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pachycereus pringlei')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Stetsonia Coryne', 'Stetsonia coryne', 'Cardón moro, Ucle argentino', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Nativo del chaco argentino de largas espinas negras-grises y flores blancas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/654902074/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/97195305/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/425128122/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/607451008/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/576359713/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/627674406/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Stetsonia coryne')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Trichocereus Candicans', 'Soehrensia candicans', 'Cardón chico, Cactus antorcha argentino', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Nativo argentino de tallos gruesos postrados y enormes flores blancas nocturnas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/161411451/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/161410862/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/161412112/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/27478961/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/27478954/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/27478958/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Soehrensia candicans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Trichocereus Pasacana', 'Leucostele atacamensis', 'Cardón de la Puna, Cardón pasacana', 'Cactus', 'Fácil',
  'Pleno sol o máxima luminosidad', 'Muy espaciado, casi nulo en invierno', 'Exterior soleado o balcón protegido', 'Mezcla arenosa y mineral con drenaje rápido', 'Precaución por espinas', 'Emblema del noroeste argentino, muy resistente al sol intenso y frío seco.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/44296784/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/23685959/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/44297216/large.jpg', 'https://static.inaturalist.org/photos/453685543/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/42710421/large.jpg', 'https://static.inaturalist.org/photos/656346922/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Leucostele atacamensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Palo Amarillo', 'Aloysia gratissima var. chacoensis', 'Azahar del campo, Niño rupá', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto nativo muy perfumado que atrae mariposas y abejas nativas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/367493056/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/428052975/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/576569847/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/99746360/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/270010552/large.jpg', 'https://static.inaturalist.org/photos/37440447/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloysia gratissima var. chacoensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Barba de Viejo', 'Clematis montevidensis', 'Cabello de ángel, Loconte', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora nativa rioplatense de frutos plumosos plateados en otoño.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/175042044/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/614187253/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/346601425/large.jpeg', 'https://static.inaturalist.org/photos/192684726/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/437698983/large.jpeg', 'https://static.inaturalist.org/photos/165466829/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Clematis montevidensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Guaco', 'Mikania cordifolia', 'Guaco del campo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora nativa de rápida cobertura y flores blancas en invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/267942615/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/108317450/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/67346217/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/170371635/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/209155990/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/94488725/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Mikania cordifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Tasi', 'Araujia sericifera', 'Doca, Miramelinda', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora nativa vigorosa de flores crema perfumadas y frutos grandes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/620230796/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/393187657/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/577088023/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/68559686/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/34470341/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/257078110/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Araujia sericifera')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Malvavisco Nativo', 'Sphaeralcea bonariensis', 'Malva del campo, Malvisco', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Subarbusto nativo pampeano de flores salmón-rosadas todo el verano.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/62143009/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/178933744/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/463759623/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/575048282/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/358908901/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/354014782/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sphaeralcea bonariensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pavonia', 'Pavonia hastata', 'Malva de monte, Pavonia rosada', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto nativo de flores rosa pálido con centro bordó muy resistente.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/177384800/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/275551224/large.jpeg', 'https://static.inaturalist.org/photos/181314916/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/414609807/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/558375815/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/595372268/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pavonia hastata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Lantana Naranja Criolla', 'Lantana horrida', 'Camará naranja, Bandera criolla', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto rústico de floración continua naranja y amarilla muy visitado por mariposas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/11862423/large.jpg', ARRAY['https://static.inaturalist.org/photos/417229824/large.jpeg', 'https://static.inaturalist.org/photos/544726226/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/456385086/large.jpeg', 'https://static.inaturalist.org/photos/235371071/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/380524606/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Lantana horrida')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sen de Campo Chico', 'Senna pendula', 'Rama negra, Sen péndulo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto nativo de floración amarillo oro espectacular en otoño.',
  'https://static.inaturalist.org/photos/634862139/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/488535561/large.jpeg', 'https://static.inaturalist.org/photos/32288157/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/633557404/large.jpg', 'https://static.inaturalist.org/photos/276617774/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/247458738/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Senna pendula')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cina Cina Enana', 'Caesalpinia pulcherrima', 'Chivato chico, Flor de pavo real', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto de flores rojo-naranja con largos estambres ideal para norte y centro.',
  'https://static.inaturalist.org/photos/448819613/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/37040339/large.jpg', 'https://static.inaturalist.org/photos/432128767/large.jpeg', 'https://static.inaturalist.org/photos/136668241/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/392235110/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/74424634/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Caesalpinia pulcherrima')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Chivato', 'Delonix regia', 'Flamboyán, Árbol de fuego', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol emblemático del norte argentino cubierto de flores rojo escarlata.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/43412121/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/421283335/large.jpeg', 'https://static.inaturalist.org/photos/134058960/large.jpg', 'https://static.inaturalist.org/photos/173001488/large.jpg', 'https://static.inaturalist.org/photos/446009561/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/372569711/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Delonix regia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Yuchán (Palo Borracho Amarillo)', 'Ceiba chodatii', 'Palo borracho blanco, Samohú amarillo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo del chaco argentino de tronco botella y grandes flores crema.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/456506643/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/555104764/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/339286328/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31638174/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/32118745/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/428744782/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ceiba chodatii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ingá', 'Inga uraguensis', 'Ingá colorado, Pacay', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo ribereño de copa frondosa y vainas con pulpa dulce comestible.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/334128914/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/251436238/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/337721586/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/266085029/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/309198074/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/320955921/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Inga uraguensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Curupí', 'Sapium haematospermum', 'Lecherón, Pegapega', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol nativo rioplatense muy rústico ideal para zonas húmedas o bajas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/76207531/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/108995891/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/69026378/large.jpeg', 'https://static.inaturalist.org/photos/727134442/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/255472709/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/120458213/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sapium haematospermum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sarandí Blanco', 'Phyllanthus sellowianus', 'Sarandí', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto nativo de ribera de porte arqueado y follaje liviano.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/236596756/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/250615495/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/437092588/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/361590243/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464847550/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/231570264/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Phyllanthus sellowianus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Rosa del Río', 'Hibiscus striatus', 'Hibisco de bañado, Rosa de bañado', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Nativa de zonas húmedas con grandes flores rosadas de centro oscuro.',
  'https://static.inaturalist.org/photos/251929081/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/232464302/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/37104827/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/176621363/large.jpg', 'https://static.inaturalist.org/photos/168658133/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/327237313/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hibiscus striatus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Achira Roja Nativa', 'Canna glauca', 'Achira de agua, Caña de bañado', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Nativa palustre de hojas verde azulado y flores amarillas o rojas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/241237715/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/431350489/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/706243093/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/7161526/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/457966874/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60105511/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Canna glauca')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Totora', 'Typha domingensis', 'Totora común, Espadaña', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Acuática nativa clásica para estanques y lagunas con espigas marrones.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/59259203/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/43044359/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/138401257/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/265547207/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/61509566/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/217587272/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Typha domingensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sagitaria', 'Sagittaria montevidensis', 'Saeta, Flecha de agua', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Acuática nativa pampeana de hojas en flecha y flores blancas con mancha bordó.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/158535133/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/499343794/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/473060184/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/659771582/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/338476212/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/56848363/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sagittaria montevidensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Loto Sagrado', 'Nelumbo nucifera', 'Flor de loto', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Acuática ornamental de grandes hojas circulares y flores rosadas o blancas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/37681816/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/322540914/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/42139739/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/610788907/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/706478895/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/180472261/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Nelumbo nucifera')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Caña Tacuara', 'Guadua chacoensis', 'Tacuara nativa, Bambú gigante', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Bambú nativo del litoral argentino de cañas gruesas y gran porte.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/211755592/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/240618913/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/240618937/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/51960879/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/473871390/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/726238598/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Guadua chacoensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Bambú Negro', 'Phyllostachys nigra', 'Bambú de caña negra', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Bambú ornamental cuyas cañas maduras se vuelven negro brillante.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/77255278/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/498405723/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/608584835/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5118084/large.jpeg', 'https://static.inaturalist.org/photos/68034408/large.jpg', 'https://static.inaturalist.org/photos/26703087/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Phyllostachys nigra')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Bambú Enano Variegado', 'Pleioblastus variegatus', 'Bambú tapizante blanco y verde', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Bambú bajo muy decorativo para macetas y bordes sombríos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/251996742/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/339034518/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/626907778/large.jpg', 'https://static.inaturalist.org/photos/771934190/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/73093137/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pleioblastus variegatus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pino Paraná', 'Araucaria angustifolia', 'Curi, Pino misionero', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Conífera nativa de Misiones de copa aparasolada inconfundible.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/137390769/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/77746471/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/296546282/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/402636514/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/570763077/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/449502262/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Araucaria angustifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pehuén', 'Araucaria araucana', 'Araucaria patagónica, Pino araucaria', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol milenario nativo de Neuquén muy valorado como ejemplar único.',
  'https://static.inaturalist.org/photos/12499032/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/32443310/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464056353/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/344914778/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/62419684/large.jpeg', 'https://static.inaturalist.org/photos/430469048/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Araucaria araucana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Ciprés de la Cordillera', 'Austrocedrus chilensis', 'Ciprés patagónico', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Conífera nativa andina resistente a la sequía y heladas fuertes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/34754656/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/253249036/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/137828022/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31588853/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/253414681/large.jpeg', 'https://static.inaturalist.org/photos/30059475/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Austrocedrus chilensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Retamo', 'Spartium junceum', 'Retama de olor, Retama española', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto de varas verdes y flores amarillas muy perfumadas resistente a todo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/445834685/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/34746130/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/341631480/large.jpg', 'https://static.inaturalist.org/photos/287638068/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/172039869/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/38337259/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Spartium junceum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Genista', 'Genista × spachiana', 'Retama dulce, Cytisus', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto de floración amarillo limón muy abundante en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/368351968/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/368352028/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/368352070/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/368352136/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/631714546/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Genista × spachiana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Bignonia Blanca', 'Pandorea jasminoides', 'Pandorea, Jazmín australiano', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora perenne de flores blanco-rosadas con garganta fucsia.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/251615020/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/115283785/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/577435724/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/125041653/large.jpeg', 'https://static.inaturalist.org/photos/465307677/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/346924506/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pandorea jasminoides')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Bignonia Rosa', 'Podranea ricasoliana', 'Arbusto de Pandora', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Trepadora vigorosa muy común en cercos argentinos de flores rosadas rayadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/186250924/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/647390799/large.jpg', 'https://static.inaturalist.org/photos/29557316/large.jpg', 'https://static.inaturalist.org/photos/175021392/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/34428716/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/482703513/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Podranea ricasoliana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Solanum Azul', 'Lycianthes rantonnetii', 'Solano azul, Flor de papa azul', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbusto apoyante cubierto de flores azul violeta con centro amarillo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/20344490/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/239574700/large.jpg', 'https://static.inaturalist.org/photos/56717869/large.jpg', 'https://static.inaturalist.org/photos/36603068/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/124513198/large.jpg', 'https://static.inaturalist.org/photos/36604067/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Lycianthes rantonnetii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Tibouchina (Cuaresmera)', 'Pleroma granulosum', 'Árbol de la cuaresma, Flor de mayo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Arbolito de espectacular floración violeta intenso en otoño y primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/380351683/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/258249330/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/261436027/large.jpg', 'https://static.inaturalist.org/photos/16995937/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/494549410/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/644583658/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pleroma granulosum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Acer Crimson King', 'Acer platanoides Crimson King', 'Arce rojo real', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol caduco de hojas rojo bordó oscuro durante toda la temporada.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/383375252/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/67037018/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/68962459/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/531274592/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/35095223/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/179501380/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Acer platanoides Crimson King')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Castaño de Indias', 'Aesculus hippocastanum', 'Falso castaño', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol de sombra densa con grandes panojas blancas piramidales en primavera.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/384376971/large.jpeg', ARRAY['https://static.inaturalist.org/photos/288506278/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/152935792/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/75709042/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/4117397/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/367239341/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aesculus hippocastanum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Tulipanero', 'Liriodendron tulipifera', 'Árbol de los tulipanes', 'Exterior', 'Intermedia',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol majestuoso de hojas lobuladas y flores amarillo verdoso en forma de tulipán.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/427773301/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/27508495/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/302136608/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/92515638/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/266523012/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Liriodendron tulipifera')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Alcornoque', 'Quercus suber', 'Roble corcho', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol mediterráneo perenne de corteza gruesa y rugosa muy ornamental.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/224459081/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/154800833/large.jpg', 'https://static.inaturalist.org/photos/437691578/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/729356667/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30969531/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/128697274/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Quercus suber')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Encina', 'Quercus ilex', 'Carrasca, Encina siempreverde', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Árbol perenne resistente a la sequía y poda para parques y veredas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/370340809/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/149699112/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/754047818/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/163397218/large.jpg', 'https://static.inaturalist.org/photos/43930461/large.jpeg', 'https://static.inaturalist.org/photos/525756930/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Quercus ilex')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Fresno Dorado', 'Fraxinus excelsior Jaspidea', 'Fresno amarillo', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Variedad de corteza y follaje dorado muy luminosa en otoño e invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/329940673/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/232539519/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/737294968/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/353425729/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/686512219/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/296697306/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Fraxinus excelsior Jaspidea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Gomero Chico (Ficus Nana)', 'Ficus microcarpa', 'Laurel de Indias, Ficus de vereda', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Muy usado en macetones y veredas del centro y norte argentino.',
  'https://static.inaturalist.org/photos/234445094/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/502252077/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/133101294/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/203990531/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/369146317/large.jpg', 'https://static.inaturalist.org/photos/78904404/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Ficus microcarpa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Palmera Caranday', 'Trithrinax campestris', 'Caranday, Palma de Córdoba', 'Exterior', 'Fácil',
  'Pleno sol o semisombra luminosa', 'Moderado según estación y lluvias', 'Exterior, jardín o patio', 'Tierra fértil con materia orgánica y drenaje', 'Consultar toxicidad específica', 'Palmera nativa rústica resistente al frío y sequía de hojas en abanico rígidas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/423609818/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/179074802/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/638611440/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/268565822/large.jpg', 'https://static.inaturalist.org/photos/465962051/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/175545475/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Trithrinax campestris')
);
