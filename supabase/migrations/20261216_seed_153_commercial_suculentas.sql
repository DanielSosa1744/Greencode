-- Seed 153 commercial Suculentas (97 -> 250)

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Imbricata', 'Echeveria × imbricata', 'Rosa de alabastro, Echeveria azul', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta grande verde azulado muy prolífica clásica de jardines argentinos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/641931480/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/641931898/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/363182916/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/613900409/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/613900428/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/594657682/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria × imbricata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Secunda', 'Echeveria secunda', 'Echeveria glauca, Gallina y pollitos', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Forma colonias compactas de rosetas verde azuladas con bordes rojizos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/33964334/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/154861453/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/154861474/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/154861500/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/154861532/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/155437089/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria secunda')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Black Knight', 'Echeveria affinis', 'Caballero negro, Echeveria negra', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas puntiagudas casi negras muy contrastantes en arreglos de maceta.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/96513389/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/8886305/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110618210/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110619430/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/11177356/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria affinis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Colorata', 'Echeveria colorata', 'Echeveria colorada, Punta roja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta gris plateada con puntas rojo intenso al sol pleno.',
  'https://static.inaturalist.org/photos/356711057/large.jpeg', ARRAY['https://static.inaturalist.org/photos/356711077/large.jpeg', 'https://static.inaturalist.org/photos/356711086/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13264890/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13264902/large.jpeg', 'https://static.inaturalist.org/photos/205604554/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria colorata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Derenbergii', 'Echeveria derenbergii', 'Dama pintada, Echeveria pintada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Pequeñas rosetas muy apretadas con bordes delineados en rojo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/583007202/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/61881756/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/61881699/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/61881701/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/593322292/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/379715140/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria derenbergii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Chihuahuaensis', 'Echeveria chihuahuaensis', 'Echeveria chihuahua, Uña roja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta simétrica blanca-azulada con uñitas rosadas en las puntas.',
  'https://static.inaturalist.org/photos/34883086/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/74607889/large.jpeg', 'https://static.inaturalist.org/photos/119237409/large.jpg', 'https://static.inaturalist.org/photos/119237432/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/2041328/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/156082708/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria chihuahuaensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Gibbiflora', 'Echeveria gibbiflora', 'Oreja de burro, Echeveria gigante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Porte grande de hojas anchas rosado violáceo muy usada en canteros.',
  'https://static.inaturalist.org/photos/32089097/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/560218470/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/560218531/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/45542377/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/45542870/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/333509962/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria gibbiflora')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Nodulosa', 'Echeveria nodulosa', 'Echeveria pintada, Rosa pintada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas verdes pintadas con líneas y bordes rojo bordó.',
  'https://static.inaturalist.org/photos/46138524/large.jpg', ARRAY['https://static.inaturalist.org/photos/218499390/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/113163137/large.jpeg', 'https://static.inaturalist.org/photos/235558853/large.jpeg', 'https://static.inaturalist.org/photos/235558886/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5960635/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria nodulosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Prolifica', 'Echeveria prolifica', 'Echeveria prolífica, Rosetas colgantes', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Saca decenas de estolones con hijuelos ideales para macetas colgantes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/256155856/large.jpg', ARRAY['https://static.inaturalist.org/photos/9167710/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/482503020/large.jpeg', 'https://static.inaturalist.org/photos/184844959/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/69722936/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/69723076/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria prolifica')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Purpusorum', 'Echeveria purpusorum', 'Echeveria moteada, Echeveria tigre', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas triangulares gruesas verde oliva salpicadas de rojo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/173098786/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/173099535/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/173099949/large.jpg', 'https://static.inaturalist.org/photos/102961587/large.jpg', 'https://static.inaturalist.org/photos/677607374/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria purpusorum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Runyonii', 'Echeveria runyonii', 'Echeveria blanca', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta blanco plateada muy pruinosa resistente al sol suave.',
  'https://static.inaturalist.org/photos/111868616/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/98710595/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/98710637/large.jpeg', 'https://static.inaturalist.org/photos/217059680/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/98710727/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/98710809/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria runyonii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Shaviana', 'Echeveria shaviana', 'Repollito crespo, Echeveria volados', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas onduladas en los bordes en tono rosa lavanda y verde agua.',
  'https://static.inaturalist.org/photos/6423148/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/57741964/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57741771/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/59880315/large.jpg', 'https://static.inaturalist.org/photos/41356031/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/137568801/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria shaviana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Pulvinata', 'Echeveria pulvinata', 'Echeveria felpa, Oreja de terciopelo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas aterciopeladas verdes que se tiñen de rojo rubí en los bordes.',
  'https://static.inaturalist.org/photos/12787864/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/6510203/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/49028249/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/29314850/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/29314851/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria pulvinata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Harmsii', 'Echeveria harmsii', 'Echeveria terciopelo rojo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Subarbustiva de hojas peludas con puntas rojas y flores naranjas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/10125763/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/10126004/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30783483/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30783494/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30783519/large.jpeg', 'https://static.inaturalist.org/photos/556773136/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria harmsii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Doris Taylor', 'Echeveria Doris Taylor', 'Rosa lanuda, Echeveria peluda', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas carnosas cubiertas de finos pelitos blancos suaves.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/115430993/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/60142882/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/214635774/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/27941265/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/164475209/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/164475308/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Doris Taylor')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Blue Atoll', 'Echeveria Blue Atoll', 'Echeveria atolón azul', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta grande turquesa con filos rosados muy popular en viveros.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/13052966/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/13052973/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13052974/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13052977/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13052975/large.jpeg', 'https://static.inaturalist.org/photos/850468/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Blue Atoll')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Orion', 'Echeveria Orion', 'Echeveria Orión', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta simétrica azul lavanda con margen rosado intenso.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/104724722/large.jpeg', ARRAY['https://static.inaturalist.org/photos/92637739/large.jpg', 'https://static.inaturalist.org/photos/63130506/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/312596368/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/312596406/large.jpeg', 'https://static.inaturalist.org/photos/112046312/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Orion')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Neon Breakers', 'Echeveria Neon Breakers', 'Echeveria volados fucsia', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas rizadas violeta oscuro con bordes fucsia neón.',
  'https://static.inaturalist.org/photos/6423148/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/57741964/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57741771/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/59880315/large.jpg', 'https://static.inaturalist.org/photos/41356031/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/137568801/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Neon Breakers')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Dusty Rose', 'Echeveria Dusty Rose', 'Echeveria rosa viejo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tono malva polvoriento muy buscado para recuerdos y centros de mesa.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/700761112/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/232385347/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/329716182/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/352585767/large.jpg', 'https://upload.wikimedia.org/wikipedia/commons/7/79/Echeveria_gibbiflora_metallica_0zz.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail_unscaled']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Dusty Rose')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Subalpina', 'Echeveria subalpina', 'Echeveria alpina, Roseta azul punta roja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta muy simétrica verde azulado con finas puntas rojizas muy comercial.',
  'https://static.inaturalist.org/photos/425936806/large.jpeg', ARRAY['https://static.inaturalist.org/photos/428962124/large.jpeg', 'https://static.inaturalist.org/photos/428962884/large.jpeg', 'https://static.inaturalist.org/photos/429414467/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/434973388/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/434973399/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria subalpina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Blue Prince', 'Echeveria Blue Prince', 'Echeveria príncipe azul', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas oscuras azul verdosas que viran al bronce al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/96513389/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/8886305/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110618210/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110619430/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/11177356/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Blue Prince')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Hercules', 'Echeveria Hercules', 'Echeveria Hércules', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta compacta azul acero con borde rojo bien marcado.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/113145044/large.jpg', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/9/90/Echeveria_pulidonis_4.jpg/960px-Echeveria_pulidonis_4.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/31/Echeveria_pulidonis_7.jpg/960px-Echeveria_pulidonis_7.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c7/Echeveria_pulidonis_2.JPG/960px-Echeveria_pulidonis_2.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/94/Echeveria_pulidonis_02.JPG/960px-Echeveria_pulidonis_02.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/30/Echeveria_pulidonis_01.JPG/960px-Echeveria_pulidonis_01.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria Hercules')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Cante', 'Echeveria cante', 'Echeveria reina blanca', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta grande blanco tiza con delicado borde rosado.',
  'https://static.inaturalist.org/photos/82997885/large.jpeg', ARRAY['https://static.inaturalist.org/photos/82998017/large.jpeg', 'https://static.inaturalist.org/photos/82998151/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/169449008/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/169449315/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/169449393/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria cante')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Subrigida', 'Echeveria subrigida', 'Echeveria gigante blanca', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas anchas azul blanco con filo rojo brillante.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/12066168/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/12066181/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/9557024/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/435959197/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/1131631/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/1131632/large.JPG']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria subrigida')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Amoena', 'Echeveria amoena', 'Echeveria mini rosada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Mini rosetas que forman matas densas en macetitas N° 6.',
  'https://static.inaturalist.org/photos/14434932/large.jpg', ARRAY['https://static.inaturalist.org/photos/14434997/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57050485/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57050487/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/446021592/large.jpeg', 'https://static.inaturalist.org/photos/28627968/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria amoena')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Minima', 'Echeveria minima', 'Echeveria enana', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas diminutas azuladas con puntas rojas ideales para terrarios.',
  'https://static.inaturalist.org/photos/144481147/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/6873143/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/273819442/large.jpeg', 'https://static.inaturalist.org/photos/62869384/large.jpeg', 'https://static.inaturalist.org/photos/17551748/large.jpg', 'https://static.inaturalist.org/photos/8430583/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria minima')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Pumila', 'Echeveria secunda var. glauca', 'Echeveria glauca enana', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas compactas verde azulado muy rústicas para exterior.',
  'https://static.inaturalist.org/photos/339475275/large.jpeg', ARRAY['https://static.inaturalist.org/photos/72482746/large.jpeg', 'https://static.inaturalist.org/photos/295786967/large.jpeg', 'https://static.inaturalist.org/photos/76590122/large.jpeg', 'https://static.inaturalist.org/photos/76590039/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/33964334/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria secunda var. glauca')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Strictiflora', 'Echeveria strictiflora', 'Echeveria flor estrecha', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta plana verde grisáceo con bordes rojizos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/656794/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/57381679/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57381669/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57381673/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/149438298/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria strictiflora')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Coccinia', 'Echeveria coccinea', 'Echeveria escarlata', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallo corto con hojas pubescentes y espiga de flores rojas.',
  'https://static.inaturalist.org/photos/29974700/large.jpeg', ARRAY['https://static.inaturalist.org/photos/236018030/large.jpeg', 'https://static.inaturalist.org/photos/236018144/large.jpeg', 'https://static.inaturalist.org/photos/236018083/large.jpeg', 'https://static.inaturalist.org/photos/341569522/large.jpeg', 'https://static.inaturalist.org/photos/236192015/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria coccinea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Elegans Alba', 'Echeveria elegans Albicans', 'Rosa de alabastro blanca', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta translúcida verde pálido con bordes blancos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/178242944/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/178243027/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598780565/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598780599/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598780624/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598780760/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria elegans Albicans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Miranda', 'Echeveria agavoides Miranda', 'Echeveria estrella verde', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tipo agavoides verde manzana con puntas apenas rojizas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/84894740/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/60660051/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60660020/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60660080/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/84894871/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/52366430/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria agavoides Miranda')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Lipstick', 'Echeveria agavoides Lipstick', 'Echeveria lápiz labial', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas triangulares verde brillante con bordes rojo fuego.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/84894740/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/60660051/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60660020/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60660080/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/84894871/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/52366430/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria agavoides Lipstick')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Romeo', 'Echeveria agavoides Romeo', 'Echeveria Romeo roja', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Variedad muy buscada de hojas rojo vino intenso.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/84894740/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/60660051/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60660020/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60660080/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/84894871/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/52366430/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria agavoides Romeo')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Macdougallii', 'Echeveria macdougallii', 'Echeveria rastrera', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos ramificados con rosetas verdes de puntas bordó.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/30922156/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/30922268/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/112203062/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/177525399/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30922145/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30922245/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria macdougallii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Diffractens', 'Echeveria diffractens', 'Echeveria cristal', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas rosado grisáceo que caen fácil para propagar.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c0/Echeveria_Difractens_%285023003878%29.jpg/960px-Echeveria_Difractens_%285023003878%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/2/29/Echeveria_diffractens_1_%289601333490%29_%284%29.jpg/960px-Echeveria_diffractens_1_%289601333490%29_%284%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://static.inaturalist.org/photos/160141266/large.jpeg', 'https://static.inaturalist.org/photos/81526344/large.jpeg', 'https://static.inaturalist.org/photos/208138525/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/722227124/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria diffractens')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Album', 'Sedum album', 'Arroz de muro, Sedum blanco', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tapizante enano de hojitas cilíndricas que se tiñen de rojo en invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/8816427/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/8816431/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/8816435/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/8816442/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/248365742/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/162662041/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum album')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Lineare', 'Sedum lineare', 'Sedum estrella variegado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Colgante o tapizante verde claro con bordes crema.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/298024768/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/297991435/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/282958188/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/283007575/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/276056889/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/276056762/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum lineare')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Makinoi', 'Sedum makinoi', 'Sedum moneda japonesa', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojitas redondas verde brillante o dorado para bordes y colgantes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/504921079/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/690066595/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/690068619/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/134842926/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/134843004/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/134842967/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum makinoi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Mexicanum', 'Sedum mexicanum', 'Sedum limón, Dedos amarillos', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tapizante muy rápido verde lima luminoso para rocallas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/431956106/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/383636411/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/102342021/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/35358061/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/211427071/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/123046865/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum mexicanum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Nussbaumerianum', 'Sedum nussbaumerianum', 'Sedum cobrizo, Sedum naranja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas carnosas amarillo-naranja intenso al sol pleno.',
  'https://static.inaturalist.org/photos/499749074/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/603077575/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/603077593/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/131659850/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/449941778/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/364671503/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum nussbaumerianum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Pachyphyllum', 'Sedum pachyphyllum', 'Dedos de Dios, Nariz roja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas cilíndricas azuladas con punta roja redondeada.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/65367010/large.jpg', ARRAY['https://static.inaturalist.org/photos/130960018/large.jpg', 'https://static.inaturalist.org/photos/147339962/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/132015855/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/132015873/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/162791904/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum pachyphyllum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Reflexum', 'Petrosedum rupestre', 'Uña de gato azul, Sedum pino', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos rastreros que parecen ramitas de pino verde azulado.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/139479429/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/139479441/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/213829757/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/213829823/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/213829947/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/213829915/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Petrosedum rupestre')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Sieboldii', 'Hylotelephium sieboldii', 'Sedum de octubre, Sedum rosado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos arqueados con hojas redondas azuladas borde rosa.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/378285536/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/378285574/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/378285615/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/378285649/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/694127253/large.jpg', 'https://static.inaturalist.org/photos/425521600/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hylotelephium sieboldii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Spathulifolium', 'Sedum spathulifolium', 'Sedum capa blanca', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Mini rosetas gris plateado cubiertas de pruina blanca.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/284103606/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/194153065/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/194157419/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/194157470/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/203693502/large.jpg', 'https://static.inaturalist.org/photos/132697383/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum spathulifolium')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Spurium', 'Phedimus spurius', 'Sedum dragón rojo, Sedum tapizante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Cubresuelos resistente a heladas con hojas bordó en otoño.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/84895326/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/211465792/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/211465843/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/211465900/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/243000990/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/226842373/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Phedimus spurius')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Stahlii', 'Sedum stahlii', 'Bolitas rojas, Coralito suculento', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojitas ovaladas color bronce rojizo muy fáciles de propagar.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/31239617/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/31239663/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/80413684/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/80413781/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/65367010/large.jpg', 'https://static.inaturalist.org/photos/130960018/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum stahlii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Treleasei', 'Sedum treleasei', 'Sedum azul compacto', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gorditas azul celeste cubiertas de polvo blanco.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/29313907/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/29313916/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/922658/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/922663/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/5953968/large.jpeg', 'https://static.inaturalist.org/photos/79975710/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum treleasei')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Spectabile', 'Hylotelephium spectabile', 'Sedum otoño, Siempreviva alta', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Herbácea suculenta de grandes cabezuelas rosadas en otoño.',
  'https://static.inaturalist.org/photos/324745296/large.jpg', ARRAY['https://static.inaturalist.org/photos/324745309/large.jpg', 'https://static.inaturalist.org/photos/324745322/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/318610260/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/589110529/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/589110533/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hylotelephium spectabile')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Kamtschaticum', 'Phedimus kamtschaticus', 'Sedum amarillo de rocalla', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tapizante rústico de flores estrelladas amarillo oro.',
  'https://static.inaturalist.org/photos/504668927/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/210600136/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/94249910/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/94249895/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/94249882/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/403358629/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Phedimus kamtschaticus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Sexangulare', 'Sedum sexangulare', 'Sedum seis hileras', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tapizante fino verde intenso ideal para techos verdes y macetas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/202106978/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/175303324/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/175303303/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/175303310/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/326602050/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/188546308/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum sexangulare')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Dendroideum', 'Sedum dendroideum', 'Bálsamo, Siempreverde arbustivo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbustivo muy rústico de hojas verde limón en rosetas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/133874291/large.jpeg', ARRAY['https://static.inaturalist.org/photos/46417336/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31231897/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31231909/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31231905/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/31231921/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum dendroideum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Praealtum', 'Sedum praealtum', 'Siempreviva amarilla', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbusto suculento de flores amarillas abundantes en invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/212947507/large.jpeg', ARRAY['https://static.inaturalist.org/photos/111319253/large.jpeg', 'https://static.inaturalist.org/photos/111319264/large.jpeg', 'https://static.inaturalist.org/photos/111319281/large.jpeg', 'https://static.inaturalist.org/photos/111319294/large.jpeg', 'https://static.inaturalist.org/photos/111319298/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum praealtum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedum Hispanicum', 'Sedum hispanicum', 'Sedum gris tapizante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Alfombra densa verde grisáceo con tintes rosados.',
  'https://static.inaturalist.org/photos/268161776/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/113591864/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/113591848/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/106073802/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30971067/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/473951404/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sedum hispanicum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Arborescens', 'Crassula arborescens', 'Jade azul, Dólar plateado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbusto suculento de hojas redondas gris azulado con borde rojo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/217159751/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/6368648/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/6368650/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/237193471/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/158970218/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/158970230/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula arborescens')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Falcata', 'Crassula perfoliata var. minor', 'Planta hélice, Crassula hoz', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas grises en forma de hoz con flores rojo escarlata.',
  'https://static.inaturalist.org/photos/114154140/large.jpg', ARRAY['https://static.inaturalist.org/photos/114154149/large.jpg', 'https://static.inaturalist.org/photos/114154156/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/460956742/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/477285794/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/477285784/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula perfoliata var. minor')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Tetragona', 'Crassula tetragona', 'Pinito suculento, Mini pino', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos erectos con hojas finas que imitan un pino en miniatura.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/19228834/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/19228835/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/437601912/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/14614751/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/14614760/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/14614756/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula tetragona')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Pellucida', 'Crassula pellucida', 'Crassula corazón, Calico kitten', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Colgante de hojitas en forma de corazón verdes, blancas y rosas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15789209/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/15789213/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15958289/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15958293/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15958294/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/243371815/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula pellucida')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Sarmentosa', 'Crassula sarmentosa', 'Crassula colgante variegada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos péndulos con hojas dentadas verdes y crema.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/132626532/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/132626558/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/132626600/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/620808973/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/620808996/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/620809026/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula sarmentosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Ovata Sunset', 'Crassula ovata Hummel''s Sunset', 'Árbol de jade dorado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Jade de hojas amarillo oro con bordes rojo intenso al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/241998621/large.jpeg', ARRAY['https://static.inaturalist.org/photos/229727669/large.jpeg', 'https://static.inaturalist.org/photos/229727703/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/265897189/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/126892899/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/126892894/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula ovata Hummel''s Sunset')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Ovata Tricolor', 'Crassula ovata Variegata', 'Árbol de jade variegado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas carnosas rayadas en verde, crema y rosa.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/290004254/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/282378973/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/282378988/large.jpeg', 'https://static.inaturalist.org/photos/30735585/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/753982955/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula ovata Variegata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Pyramidalis', 'Crassula pyramidalis', 'Crassula torre, Pagoda', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Columnas cuadradas perfectamente apiladas de colección.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/11354685/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/160842785/large.jpg', 'https://static.inaturalist.org/photos/162646252/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula pyramidalis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Rogersii', 'Crassula rogersii', 'Crassula terciopelo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbustiva compacta de hojas gorditas levemente aterciopeladas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/114054201/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/114054212/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/114054233/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/251147643/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/251147658/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/251147682/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula rogersii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Socialis', 'Crassula socialis', 'Crassula alfombra', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Mini rosetas que forman cojines verdes con flores blancas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/355458399/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/740151138/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/740151278/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/473404035/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/473404308/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula socialis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Multicava', 'Crassula multicava', 'Crassula sombra, Hadas rosas', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Ideal para media sombra; saca varas llenas de estrellitas rosadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/6458604/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/6458605/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/52945839/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/34814261/large.jpg', 'https://static.inaturalist.org/photos/54888588/large.jpg', 'https://static.inaturalist.org/photos/54888599/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula multicava')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Expansa', 'Crassula expansa', 'Crassula rastrera', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Colgante delicada de hojitas verdes para macetas chicas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15479340/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/30895253/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30895248/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30895270/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/30895275/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/52136383/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula expansa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Nudicaulis', 'Crassula nudicaulis', 'Crassula lengua roja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas bajas verde oliva que enrojecen al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/626404971/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/433376681/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/433376725/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/223950574/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/223950461/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/223950518/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula nudicaulis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Exilis', 'Crassula exilis', 'Crassula pecosa', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas moteadas que forman grupos compactos.',
  'https://static.inaturalist.org/photos/566980158/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/192119725/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/192119691/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/409708809/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/409708966/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/409709082/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula exilis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Mesembryanthemoides', 'Crassula mesembryanthemoides', 'Crassula peluda', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos erguidos con hojas carnosas cubiertas de pelos blancos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/44511830/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/44511768/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/506851045/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/506851151/large.jpg', 'https://static.inaturalist.org/photos/284040497/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula mesembryanthemoides')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Volutina (Springtime)', 'Crassula Springtime', 'Crassula primavera', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Columnas apretadas con ramilletes de flores rosa intenso.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/158971121/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/158971139/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/24297277/large.jpeg', 'https://static.inaturalist.org/photos/169605183/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/621716438/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/621716437/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula Springtime')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Campfire', 'Crassula capitella Campfire', 'Crassula fogata', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos cubiertos de hojas en hélice verde lima a rojo fuego.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/232100691/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/232100643/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/232100921/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/232101017/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/159474409/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/159474455/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula capitella Campfire')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Crassula Ivory Pagoda', 'Crassula Ivory Pagoda', 'Pagoda marfil', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas blanco grisáceo apiladas en torre compacta.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/275868253/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/275868285/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/162028843/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/257282082/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/257282115/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/257282154/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Crassula Ivory Pagoda')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Arboreum', 'Aeonium arboreum', 'Rosa verde de árbol', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos ramificados rematados en rosetas verde brillante.',
  'https://static.inaturalist.org/photos/184806633/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/228463630/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/228470166/large.jpeg', 'https://static.inaturalist.org/photos/688437253/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/562896600/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/604557346/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium arboreum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Haworthii', 'Aeonium haworthii', 'Aeonium molinete', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas compactas verde azulado con fino borde rojo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/3958318/large.JPG', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/3958319/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/3958320/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/90683444/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/90683460/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/90683477/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium haworthii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Canariense', 'Aeonium canariense', 'Aeonium gigante aterciopelado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Grandes rosetas planas suaves al tacto para patios luminosos.',
  'https://static.inaturalist.org/photos/59981986/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/279851277/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/279851170/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/279851247/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/279851271/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/59902569/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium canariense')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Castello-Paivae', 'Aeonium castello-paivae', 'Aeonium variegado Suncup', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Mini arbusto de rosetas verde crema con tonos rosados.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/185399449/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/185399498/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/185399580/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/701643587/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/625128840/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/625128903/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium castello-paivae')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Decorum', 'Aeonium decorum', 'Aeonium tricolor', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas pequeñas verdes con centro amarillo y puntas rojas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/194992848/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/194992858/large.jpg', 'https://static.inaturalist.org/photos/151221479/large.jpeg', 'https://static.inaturalist.org/photos/151221514/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/289893362/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/289893370/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium decorum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Lindleyi', 'Aeonium lindleyi', 'Aeonium bálsamo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas brillantes ligeramente pegajosas y aromáticas.',
  'https://static.inaturalist.org/photos/222216458/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/747096094/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/185258726/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/185258781/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/185258833/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/185258877/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium lindleyi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Tabuliforme', 'Aeonium tabuliforme', 'Aeonium plato', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta completamente plana en forma de disco geométrico.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/13738998/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/13739094/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13739101/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/174829620/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/57802140/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/172778561/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium tabuliforme')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Undulatum', 'Aeonium undulatum', 'Aeonium gigante de tallo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallo grueso con roseta enorme verde esmeralda ondulada.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/587014483/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/253414284/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/253621492/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/529233945/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/534043574/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/534102600/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium undulatum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Mardi Gras', 'Aeonium Mardi Gras', 'Aeonium carnaval', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas estriadas en verde, rosa fucsia y amarillo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/228463630/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/228470166/large.jpeg', 'https://static.inaturalist.org/photos/688437253/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/562896600/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/604557346/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium Mardi Gras')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aeonium Velour', 'Aeonium Velour', 'Aeonium terciopelo negro', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas grandes púrpura oscuro con centro verde lima.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/228463630/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/228470166/large.jpeg', 'https://static.inaturalist.org/photos/688437253/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/562896600/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/604557346/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aeonium Velour')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptopetalum Superbum', 'Graptopetalum superbum', 'Echeveria púrpura, Pentandro', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta plana color lavanda rosado muy buscada por coleccionistas.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/28/Graptopetalum_superbum_%286134264872%29.jpg/960px-Graptopetalum_superbum_%286134264872%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b5/Graptopetalum_superbum_%2818929857710%29.jpg/960px-Graptopetalum_superbum_%2818929857710%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8b/Graptopetalum_superbum_%2810115023785%29.jpg/960px-Graptopetalum_superbum_%2810115023785%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://upload.wikimedia.org/wikipedia/commons/2/23/Graptopetalum_superbum_%284283548316%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail_unscaled', 'https://upload.wikimedia.org/wikipedia/commons/4/4d/The_airy_fairy_Graptopetalum_flowers_%284577849175%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail_unscaled', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d9/Graptopetalum_superbum_in_Tropengew%C3%A4chsh%C3%A4user_des_Botanischen_Gartens_01.jpg/960px-Graptopetalum_superbum_in_Tropengew%C3%A4chsh%C3%A4user_des_Botanischen_Gartens_01.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Graptopetalum superbum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptopetalum Bellum', 'Graptopetalum bellum', 'Tacitus bellus, Estrella mexicana', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta chata verde bronce con espectaculares flores fucsia.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3a/Tacitus_bellus_2.jpg/960px-Tacitus_bellus_2.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/3/31/Graptopetalum_bellum_%28BG_Zurich%29-01.JPG/960px-Graptopetalum_bellum_%28BG_Zurich%29-01.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/da/Graptopetalum_bellum_%28BG_Zurich%29-03.JPG/960px-Graptopetalum_bellum_%28BG_Zurich%29-03.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d3/Graptopetalum_bellum_GotBot_2015_001.jpg/960px-Graptopetalum_bellum_GotBot_2015_001.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ec/Graptopetalum_bellum_GotBot_2015_003.jpg/960px-Graptopetalum_bellum_GotBot_2015_003.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/59/Graptopetalum_bellum_2016-05-17_0355b.jpg/960px-Graptopetalum_bellum_2016-05-17_0355b.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Graptopetalum bellum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptopetalum Macdougallii', 'Graptopetalum macdougallii', 'Graptopetalum rastrero', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Forma colonias compactas de rosetas gris azulado por estolones.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/5404388/large.jpg', ARRAY['https://static.inaturalist.org/photos/68555134/large.jpg', 'https://static.inaturalist.org/photos/220675544/large.jpeg', 'https://static.inaturalist.org/photos/70909691/large.jpeg', 'https://static.inaturalist.org/photos/161695189/large.jpg', 'https://static.inaturalist.org/photos/225957698/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Graptopetalum macdougallii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptoveria Opalina', '× Graptoveria Opalina', 'Suculenta ópalo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas muy gruesas azul pastel con puntas rosadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/169454684/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/57872451/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/8876096/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/136546410/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/136555512/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/102943657/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Graptoveria Opalina')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptoveria Debbie', '× Graptoveria Debbie', 'Suculenta rosa violeta', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Color rosado malva permanente todo el año.',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/61/Graptoveria_Debbie%3F_%285511914924%29.jpg/960px-Graptoveria_Debbie%3F_%285511914924%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e1/Unidentified_Succulents_-_Graptoveria_Debbie._%286034784436%29.jpg/960px-Unidentified_Succulents_-_Graptoveria_Debbie._%286034784436%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6b/180411_041_Waterwise_Botanicals_-_x_Graptoveria_%E2%80%98Debbie%E2%80%99%2C_Kalanchoe_tomentosa_%27Teddy_Bear%27%2C_Echeveria_%27Tippy%27.jpg/960px-180411_041_Waterwise_Botanicals_-_x_Graptoveria_%E2%80%98Debbie%E2%80%99%2C_Kalanchoe_tomentosa_%27Teddy_Bear%27%2C_Echeveria_%27Tippy%27.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/28/Graptopetalum_superbum_%286134264872%29.jpg/960px-Graptopetalum_superbum_%286134264872%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b5/Graptopetalum_superbum_%2818929857710%29.jpg/960px-Graptopetalum_superbum_%2818929857710%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8b/Graptopetalum_superbum_%2810115023785%29.jpg/960px-Graptopetalum_superbum_%2810115023785%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Graptoveria Debbie')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Graptoveria Fantome', '× Graptoveria Fantome', 'Roseta fantasma', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas blancas grisáceas que forman matas generosas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/464904204/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/435718714/large.jpeg', 'https://static.inaturalist.org/photos/493462983/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/642912206/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/642912243/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/467632227/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Graptoveria Fantome')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyphytum Bracteosum', 'Pachyphytum bracteosum', 'Piedra lunar blanca', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gorditas redondeadas cubiertas de pruina blanca.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/11813192/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/11813204/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/11813199/large.jpeg', 'https://static.inaturalist.org/photos/113287798/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/11711173/large.jpeg', 'https://static.inaturalist.org/photos/13417705/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pachyphytum bracteosum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyphytum Hookeri', 'Pachyphytum hookeri', 'Dedos gordos azules', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas cilíndricas azul verdosas con puntas rosadas.',
  'https://static.inaturalist.org/photos/308959884/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/5042329/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/2888749/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/59506007/large.jpg', 'https://static.inaturalist.org/photos/50223680/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/170014653/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pachyphytum hookeri')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyphytum Viride', 'Pachyphytum viride', 'Pachyphytum verde', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas verde oliva que viran a bronce al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/30427558/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/73250506/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/21893960/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/21893981/large.jpeg', 'https://static.inaturalist.org/photos/105543737/large.jpeg', 'https://static.inaturalist.org/photos/105543854/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pachyphytum viride')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyphytum Amethystinum', 'Graptopetalum amethystinum', 'Piedra rosa, Lavanda gorda', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas redondeadas color rosa lavanda muy apreciadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/169454684/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/57872451/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/8876096/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/136546410/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/136555512/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/102943657/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Graptopetalum amethystinum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyveria Powder Puff', '× Pachyveria Powder Puff', 'Suculenta polvorosa', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta densa blanca rosada muy resistente.',
  'https://static.inaturalist.org/photos/5349903/large.jpeg', ARRAY['https://static.inaturalist.org/photos/164316727/large.jpeg', 'https://static.inaturalist.org/photos/164316745/large.jpeg', 'https://static.inaturalist.org/photos/164316759/large.jpeg', 'https://static.inaturalist.org/photos/5351071/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/28792700/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Pachyveria Powder Puff')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyveria Clavifolia', '× Pachyveria clavifolia', 'Pachyveria dedos', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas azul verdoso en roseta compacta.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/259682659/large.png', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/359676690/large.jpeg', 'https://static.inaturalist.org/photos/424093801/large.jpeg', 'https://static.inaturalist.org/photos/424093808/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/281664411/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/161017598/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Pachyveria clavifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedeveria Letizia', '× Sedeveria Letizia', 'Sedeveria borde rojo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas verde manzana que enrojecen por completo en invierno.',
  'https://static.inaturalist.org/photos/625436/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/271793317/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/271793460/large.jpeg', 'https://static.inaturalist.org/photos/689770704/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/487524720/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/484806279/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Sedeveria Letizia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedeveria Harry Butterfield', '× Sedeveria Harry Butterfield', 'Super burro, Cola de burro gigante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas cilíndricas gorditas azul verdoso en tallos colgantes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/646791246/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/702489193/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/164548925/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/362884551/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/362884591/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/362884628/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Sedeveria Harry Butterfield')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sedeveria Jet Beads', '× Sedeveria Jet Beads', 'Cuentas negras', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojitas brillantes que pasan de verde a negro violáceo al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/65367010/large.jpg', ARRAY['https://static.inaturalist.org/photos/130960018/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/132015855/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/132015873/large.jpg', 'https://static.inaturalist.org/photos/270164998/large.jpeg', 'https://static.inaturalist.org/photos/270165045/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Sedeveria Jet Beads')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Vera Chinensis', 'Aloe vera var. chinensis', 'Aloe manchado chico', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Variedad compacta ideal para macetas de balcón y cocina.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/240920325/large.jpg', ARRAY['https://static.inaturalist.org/photos/245665264/large.jpg', 'https://static.inaturalist.org/photos/245665265/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/264882325/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/205417317/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/205417345/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe vera var. chinensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Ferox', 'Aloe ferox', 'Aloe del Cabo, Aloe feroz', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Aloe escultural de hojas gruesas con espinas rojizas para jardines.',
  'https://static.inaturalist.org/photos/374472586/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/373167441/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/251076585/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/232107514/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/159243766/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/159243792/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe ferox')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Striata', 'Aloe striata', 'Aloe coral', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Sin espinas; hojas anchas grisáceas con borde coral.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15902338/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/15902341/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/50503467/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15914414/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/38123311/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/38123347/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe striata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Variegata', 'Gonialoe variegata', 'Pecho de perdiz, Aloe tigre', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas triangulares verde oscuro con bandas blancas horizontales.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/442806214/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/442806322/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/133404724/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/174252363/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/245276859/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/71122899/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Gonialoe variegata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Humilis', 'Aloe humilis', 'Aloe erizo, Aloe cocodrilo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Pequeño aloe en colonias con dientecitos blancos suaves.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15960098/large.jpg', ARRAY['https://static.inaturalist.org/photos/416916980/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/186690517/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/186690527/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/311315707/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/311315672/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe humilis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Mitriformis', 'Aloe perfoliata', 'Aloe mitra, Aloe diente de oro', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos rastreros muy rústicos con rosetas verde oscuro.',
  'https://static.inaturalist.org/photos/374472586/large.jpeg', ARRAY['https://static.inaturalist.org/photos/205214190/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/373167441/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/82391242/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/251076585/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/502957084/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe perfoliata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Plicatilis', 'Kumara plicatilis', 'Aloe abanico', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas redondeadas dispuestas en abanico plano muy ornamental.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/115950219/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/115950704/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/115950919/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/115951153/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/115951326/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/115951602/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kumara plicatilis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Black Gem', '× Alworthia Black Gem', 'Aloe gema negra', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Forma grupos densos que pasan de verde a marrón rojizo brillante.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/209318625/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/209318686/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/209318740/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/209318842/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/366456572/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15458993/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Alworthia Black Gem')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Squarrosa', 'Aloe squarrosa', 'Aloe estrella chico', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Pequeño aloe moteado ideal para macetitas N° 8-10.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/75338320/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/255870033/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/255870048/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/255870064/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/471774605/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/471774609/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe squarrosa')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Haworthia Attenuata', 'Haworthiopsis attenuata', 'Cebra rayada, Haworthia cebra', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'La suculenta de interior más vendida con rayas blancas por ambos lados.',
  'https://static.inaturalist.org/photos/106908149/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/769987821/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/367450770/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/367450784/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/367450782/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/367450771/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Haworthiopsis attenuata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Haworthia Coarctata', 'Haworthiopsis coarctata', 'Haworthia torre', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos erguidos cubiertos de hojas con puntitos blancos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/198592999/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/738184355/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/738184361/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/738184363/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/433532008/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/433532087/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Haworthiopsis coarctata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Haworthia Reinwardtii', 'Haworthiopsis reinwardtii', 'Haworthia columna', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Columnas compactas verde oscuro con bandas perladas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/433532008/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/433532087/large.jpeg', 'https://static.inaturalist.org/photos/172375253/large.jpg', 'https://static.inaturalist.org/photos/172375258/large.jpg', 'https://static.inaturalist.org/photos/172375263/large.jpg', 'https://static.inaturalist.org/photos/172375270/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Haworthiopsis reinwardtii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Haworthia Truncata', 'Haworthia truncata', 'Dientes de caballo', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas truncadas en abanico con ventanas translúcidas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15373831/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/348275111/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348275494/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348275497/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348275500/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15960017/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Haworthia truncata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Haworthia Cuspidata', 'Haworthia cuspidata', 'Haworthia estrella ventana', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta verde brillante con puntas translúcidas en forma de estrella.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/148587509/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/148587536/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/148587554/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110776322/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110776088/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/110776235/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Haworthia cuspidata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Gasteria Pillansii', 'Gasteria pillansii', 'Lengua de buey', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas en abanico grisáceo muy tolerante a interiores luminosos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/157552713/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/157552733/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/157552750/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/327360823/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/327360821/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/258220662/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Gasteria pillansii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Gasteria Little Warty', 'Gasteria Little Warty', 'Gasteria verrugosa enana', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Compacta con hojas manchadas verde y plata ideal para escritorio.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/30436632/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/30436659/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/55971451/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/225336362/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/151568256/large.jpeg', 'https://static.inaturalist.org/photos/325218350/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Gasteria Little Warty')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Carnicolor', 'Kalanchoe rotundifolia', 'Kalanchoe redondeado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas carnosas verde grisáceas con racimos de flores naranja.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/189288969/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/189288985/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/189288954/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/189289001/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/269616637/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe rotundifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Echeveria Carnicolor', 'Echeveria carnicolor', 'Echeveria carne', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas rosado plateado con flores naranja brillante en invierno.',
  'https://static.inaturalist.org/photos/29033615/large.jpg', ARRAY['https://static.inaturalist.org/photos/29033632/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/306647530/large.jpg', 'https://static.inaturalist.org/photos/35048644/large.jpeg', 'https://static.inaturalist.org/photos/35048692/large.jpeg', 'https://static.inaturalist.org/photos/35048706/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Echeveria carnicolor')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Pachyphytum Glutinicaule', 'Pachyphytum glutinicaule', 'Pachyphytum tallo pegajoso', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas azul verdoso con puntas rosadas y brácteas rojas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/25124368/large.jpeg', ARRAY['https://static.inaturalist.org/photos/602403049/large.jpg', 'https://static.inaturalist.org/photos/602403066/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/729390038/large.jpg', 'https://static.inaturalist.org/photos/106499344/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/510969068/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Pachyphytum glutinicaule')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Orgyalis', 'Kalanchoe orgyalis', 'Cucharas de cobre', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas aterciopeladas color cobre dorado por arriba y plata por debajo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/18821905/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/18821935/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348267175/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348267177/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348267695/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/348267726/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe orgyalis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Beharensis', 'Kalanchoe beharensis', 'Oreja de elefante aterciopelada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbusto escultural de grandes hojas triangulares afelpadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/336799989/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/517592101/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/517592138/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/517592174/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/517592206/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/517592247/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe beharensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Gastonis-Bonnieri', 'Kalanchoe gastonis-bonnieri', 'Oreja de burro', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas grandes manchadas que producen hijuelos en las puntas.',
  'https://static.inaturalist.org/photos/169654933/large.jpg', ARRAY['https://static.inaturalist.org/photos/169654955/large.jpg', 'https://static.inaturalist.org/photos/169654984/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/2231205/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/336607494/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/336607491/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe gastonis-bonnieri')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Humilis', 'Kalanchoe humilis', 'Kalanchoe cebra del desierto', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas verde azulado atigradas con rayas bordó.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/63891360/large.jpg', ARRAY['https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2a/Kalanchoe_humilis_%284449493843%29.jpg/960px-Kalanchoe_humilis_%284449493843%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/54/Mount_Ribaue_-_micro_vegetation_%289774259515%29.jpg/960px-Mount_Ribaue_-_micro_vegetation_%289774259515%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f0/Kalanchoe_humilis_-_Ribaue_%289696502209%29.jpg/960px-Kalanchoe_humilis_-_Ribaue_%289696502209%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/47/Starr-170208-6851-Kalanchoe_tigrina-in_pot-Home_Depot_Kahului-Maui_%2833340154836%29.jpg/960px-Starr-170208-6851-Kalanchoe_tigrina-in_pot-Home_Depot_Kahului-Maui_%2833340154836%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/74/Starr-170208-6854-Kalanchoe_tigrina-leaves-Home_Depot_Kahului-Maui_%2832538026904%29.jpg/960px-Starr-170208-6854-Kalanchoe_tigrina-leaves-Home_Depot_Kahului-Maui_%2832538026904%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe humilis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Manginii', 'Kalanchoe manginii', 'Kalanchoe campana colgante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Colgante de flores rojas en campana muy vistoso en invierno.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/481101142/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/481101167/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/481101189/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/481101210/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/435702892/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/435702922/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe manginii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Millotii', 'Kalanchoe millotii', 'Kalanchoe peluche', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas suaves gris verdoso con bordes dentados.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/401304257/large.jpeg', ARRAY['https://static.inaturalist.org/photos/174966603/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/230381025/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/230381038/large.jpeg', 'https://static.inaturalist.org/photos/767916736/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe millotii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Pumila', 'Kalanchoe pumila', 'Kalanchoe ceniciento', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas blancas polvorosas y ramilletes de flores rosadas.',
  'https://static.inaturalist.org/photos/252746872/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/125385914/large.jpg', 'https://static.inaturalist.org/photos/253384374/large.jpeg', 'https://static.inaturalist.org/photos/253384386/large.jpeg', 'https://static.inaturalist.org/photos/253384398/large.jpeg', 'https://static.inaturalist.org/photos/91958172/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe pumila')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Sexangularis', 'Kalanchoe sexangularis', 'Kalanchoe rojo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas verde brillante que se tiñen de rojo rubí al sol.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15318712/large.jpg', ARRAY['https://static.inaturalist.org/photos/168206401/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/479961775/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598730512/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598730553/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/598730598/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe sexangularis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Kalanchoe Tubiflora', 'Kalanchoe delagoensis', 'Madre de millones', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos cilíndricos atigrados con coronitas de hijuelos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/316705986/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/4476647/large.jpg', 'https://static.inaturalist.org/photos/508385889/large.jpg', 'https://static.inaturalist.org/photos/508385921/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/756227599/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/756227858/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Kalanchoe delagoensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Adromischus Cristatus', 'Adromischus cristatus', 'Patita de rana, Ravioles', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas triangulares onduladas en el borde muy simpáticas.',
  'https://static.inaturalist.org/photos/541648421/large.jpg', ARRAY['https://static.inaturalist.org/photos/541648424/large.jpg', 'https://static.inaturalist.org/photos/541648419/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/247067852/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/247067891/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/180346819/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Adromischus cristatus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Adromischus Maculatus', 'Adromischus maculatus', 'Corazón moteado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas planas manchadas en rojo bordó como corazones.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/114917674/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/60317605/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60317587/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/60317635/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/12183343/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/12183382/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Adromischus maculatus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Anacampseros Rufescens', 'Anacampseros rufescens', 'Rosa del atardecer', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Mini rosetas violeta oscuro con pelitos blancos en la base.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15792101/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/15792103/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/180088832/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/180088842/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/108520841/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15216970/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Anacampseros rufescens')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Senecio Collar de Delfines', '× Curio peregrinus', 'Collar de delfines', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Colgante muy popular cuyas hojas parecen pequeños delfines saltando.',
  'https://static.inaturalist.org/photos/229540275/large.jpeg', ARRAY['https://static.inaturalist.org/photos/229540310/large.jpeg', 'https://static.inaturalist.org/photos/229540366/large.jpeg', 'https://static.inaturalist.org/photos/565958331/large.jpg', 'https://static.inaturalist.org/photos/565958373/large.jpg', 'https://static.inaturalist.org/photos/565958398/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('× Curio peregrinus')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Senecio Collar de Bananas', 'Curio radicans', 'Collar de bananas, Rosario banana', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos colgantes con hojas curvas en forma de banana.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15191958/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/15191960/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15191962/large.jpg', 'https://static.inaturalist.org/photos/92428284/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/19216715/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/102614811/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Curio radicans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Senecio Citriformis', 'Curio citriformis', 'Collar de lágrimas', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas en forma de gota o limón chico verde azulado.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/37725031/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/430740239/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464988187/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464988333/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/464988390/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15307295/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Curio citriformis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Senecio Kleiniiformis', 'Curio kleiniiformis', 'Punta de lanza', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas grises en forma de flecha para macetas soleadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/327739159/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/575610933/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/68942942/large.jpg', 'https://static.inaturalist.org/photos/44724059/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/288644263/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/106955409/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Curio kleiniiformis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Hoya Kerrii (Corazón)', 'Hoya kerrii', 'Hoya corazón, Planta corazón', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas gruesas con forma perfecta de corazón muy vendida para regalo.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/179826470/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/179826472/large.jpeg', 'https://static.inaturalist.org/photos/247976457/large.jpeg', 'https://static.inaturalist.org/photos/664347752/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/536810869/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/536810897/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Hoya kerrii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Peperomia Graveolens', 'Peperomia graveolens', 'Peperomia rubí, Ventana roja', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas suculentas rojo vino por fuera y ventana verde brillante por dentro.',
  'https://static.inaturalist.org/photos/481926004/large.jpeg', ARRAY['https://static.inaturalist.org/photos/481926276/large.jpeg', 'https://static.inaturalist.org/photos/481926503/large.jpeg', 'https://static.inaturalist.org/photos/481926918/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/559052259/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/559052341/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Peperomia graveolens')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Peperomia Ferreyrae', 'Peperomia ferreyrae', 'Peperomia judía verde, Feliz', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas alargadas verde lima con ventana superior translúcida.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/184304819/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/184304832/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/184304849/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/184304867/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/184304809/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/112345388/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Peperomia ferreyrae')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Delosperma Cooperi', 'Delosperma cooperi', 'Rayito púrpura, Uña rosada', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tapizante suculento resistente a heladas cubierto de flores fucsia.',
  'https://static.inaturalist.org/photos/585366471/large.jpg', ARRAY['https://static.inaturalist.org/photos/585366503/large.jpg', 'https://static.inaturalist.org/photos/585366611/large.jpg', 'https://static.inaturalist.org/photos/585366697/large.jpg', 'https://static.inaturalist.org/photos/585366703/large.jpg', 'https://static.inaturalist.org/photos/585366745/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Delosperma cooperi')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Delosperma Echinatum', 'Delosperma echinatum', 'Planta pepinillo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbustiva enana de hojitas gordas con suaves pelitos blancos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/108515875/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/29862832/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/58186914/large.jpg', 'https://static.inaturalist.org/photos/689041406/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/743375059/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/743375064/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Delosperma echinatum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Fenestraria Rhopalophylla', 'Fenestraria rhopalophylla', 'Deditos de bebé', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Tallos cilíndricos agrupados con punta plana translúcida.',
  'https://static.inaturalist.org/photos/214360908/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/724614543/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/724615344/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/724615345/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/724615342/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/346000355/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Fenestraria rhopalophylla')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Titanopsis Calcarea', 'Titanopsis calcarea', 'Suculenta piedra rugosa', 'Suculentas', 'Intermedia',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta plana imitando roca caliza con flores amarillas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/205712227/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/205712233/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/186422272/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/186422329/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/186422371/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/186422405/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Titanopsis calcarea')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Corpuscularia Lehmannii', 'Corpuscularia lehmannii', 'Planta de hielo, Delosperma geométrico', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas prismáticas gris azuladas muy geométricas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/13487506/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/13487513/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63462074/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63462072/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63461968/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/63461950/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Corpuscularia lehmannii')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Oscularia Deltoides', 'Oscularia deltoides', 'Uña rosada, Mesemb dentado', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Arbustiva colgante de hojas grisáceas dentadas y flores rosas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/174820262/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/454939632/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/447549317/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/447549370/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/447549537/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/447549639/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Oscularia deltoides')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Bulbine Frutescens', 'Bulbine frutescens', 'Bulbine naranja, Aloe falso', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Muy usada en paisajismo argentino de flores naranja y amarillo todo el año.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/85495292/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/166568756/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/166568853/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/166568866/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/165153257/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/165154853/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Bulbine frutescens')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Cotyledon Ladismithiensis', 'Cotyledon ladismithiensis', 'Garra de oso gigante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas peludas anchas con puntas marrones dentadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/43240133/large.jpeg', ARRAY['https://static.inaturalist.org/photos/92852109/large.jpg', 'https://static.inaturalist.org/photos/92852225/large.jpg', 'https://static.inaturalist.org/photos/92852325/large.jpg', 'https://static.inaturalist.org/photos/92852452/large.jpg', 'https://static.inaturalist.org/photos/92852517/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Cotyledon ladismithiensis')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Portulacaria Afra Prostrata', 'Portulacaria afra Prostrata', 'Monedita rastrera, Árbol de la abundancia colgante', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Versión tapizante o colgante ideal para macetas altas.',
  'https://static.inaturalist.org/photos/506919289/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/387718905/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/335545256/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/335545278/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/335545307/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/335545325/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Portulacaria afra Prostrata')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sempervivum Arachnoideum', 'Sempervivum arachnoideum', 'Siempreviva telaraña', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas cubiertas de finos hilos blancos como tela de araña.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/26684735/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/26684793/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/229688653/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/101611375/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/425353115/large.png', 'https://static.inaturalist.org/photos/2837420/large.JPG']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sempervivum arachnoideum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Sempervivum Calcareum', 'Sempervivum calcareum', 'Siempreviva punta negra', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Rosetas verdes con puntas marrón oscuro muy resistentes a heladas.',
  'https://static.inaturalist.org/photos/9245794/large.jpg', ARRAY['https://static.inaturalist.org/photos/17899911/large.jpeg', 'https://static.inaturalist.org/photos/17899927/large.jpeg', 'https://static.inaturalist.org/photos/279436582/large.jpeg', 'https://static.inaturalist.org/photos/102668080/large.jpeg', 'https://static.inaturalist.org/photos/102668103/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Sempervivum calcareum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Agave Potatorum', 'Agave potatorum', 'Agave mariposa, Tobalá', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta compacta gris azulado ideal para macetones modernos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/186326446/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/186326510/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/447318373/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/447318405/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/124857465/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/318897363/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Agave potatorum')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Agave Parrasana', 'Agave parrasana', 'Agave repollo, Agave de Parras', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Roseta muy compacta y ancha verde azulado con espinas rojizas.',
  'https://static.inaturalist.org/photos/178368404/large.jpeg', ARRAY['https://static.inaturalist.org/photos/45371648/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/262730372/large.jpeg', 'https://static.inaturalist.org/photos/3015376/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/397055244/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/423205062/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Agave parrasana')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Agave Titanota', 'Agave titanota', 'Agave dientes blancos', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Muy buscado por coleccionistas por sus dientes blancos esculpidos.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/6748514/large.jpeg', ARRAY['https://static.inaturalist.org/photos/30248389/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/7014459/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/7017876/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/2431631/large.JPG', 'https://inaturalist-open-data.s3.amazonaws.com/photos/13394222/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Agave titanota')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Agave Stricta', 'Agave stricta', 'Agave erizo, Soyate', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Esfera perfecta de cientos de hojas finas rígidas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/5139272/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/5139291/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/321272206/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/321272208/large.jpg', 'https://static.inaturalist.org/photos/400071410/large.jpeg', 'https://static.inaturalist.org/photos/400071463/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Agave stricta')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Agave Filifera', 'Agave filifera', 'Agave de hilos, Maguey con hilos', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Hojas oscuras con hilos blancos rizados en los bordes.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/179755575/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/179756192/large.jpeg', 'https://static.inaturalist.org/photos/425330805/large.jpg', 'https://static.inaturalist.org/photos/425331644/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/101616339/large.jpg', 'https://static.inaturalist.org/photos/47319988/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Agave filifera')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Brevifolia', 'Aloe brevifolia', 'Diente de cocodrilo', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Pequeño aloe compacto azul verdoso que forma colonias rápidas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/240988989/large.jpg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/124723698/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/124723805/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/26694036/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/630499138/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/630499150/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe brevifolia')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Distans', 'Aloe distans', 'Aloe dorado rastrero', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Aloe rastrero muy resistente para rocallas soleadas.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/73743631/large.jpeg', ARRAY['https://inaturalist-open-data.s3.amazonaws.com/photos/73743618/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15263319/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15263323/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15263326/large.jpg', 'https://static.inaturalist.org/photos/205093824/large.jpg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe distans')
);

insert into public.master_species (
  name, scientific_name, common_names, category, difficulty,
  light, water, location, substrate, pets, description,
  default_image_url, gallery_urls
)
select
  'Aloe Marlothii', 'Aloe marlothii', 'Aloe de montaña', 'Suculentas', 'Fácil',
  'Sol suave o mucha luz natural', 'Escaso, solo con sustrato seco', 'Exterior luminoso o interior junto a ventana', 'Sustrato mineral muy drenante', 'Mayormente segura, revisar savia', 'Aloe escultural de gran porte con espinas en toda la hoja.',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/200234980/large.jpeg', ARRAY['https://static.inaturalist.org/photos/160042805/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/261570783/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/261570739/large.jpeg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/15220510/large.jpg', 'https://inaturalist-open-data.s3.amazonaws.com/photos/47349537/large.jpeg']::text[]
where not exists (
  select 1 from public.master_species where lower(scientific_name) = lower('Aloe marlothii')
);
