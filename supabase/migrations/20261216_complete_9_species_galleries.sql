-- Complete gallery_urls (4-6 photos each, starting with default_image_url) for the 9 remaining master_species with < 3 gallery photos.

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://static.inaturalist.org/photos/357077078/large.jpg',
  'https://static.inaturalist.org/photos/357077058/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/774543514/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/773390049/large.jpg',
  'https://static.inaturalist.org/photos/57174746/large.jpeg'
]::text[]
WHERE id = '7581af53-3a2b-46a3-8276-e34700a8f977';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/75/Delphinium_elatum-20200616-RM-080831.jpg/1280px-Delphinium_elatum-20200616-RM-080831.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5b/Rittersporn_%28Delphinium_elatum%29_mit_Wassertropfen-20160612-RM-123819.jpg/1280px-Rittersporn_%28Delphinium_elatum%29_mit_Wassertropfen-20160612-RM-123819.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/141128065/large.jpeg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/85807798/large.jpeg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/78816770/large.jpeg'
]::text[]
WHERE id = '6c26ba77-ed6f-42d8-9363-392ead132698';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://inaturalist-open-data.s3.amazonaws.com/photos/11075402/large.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a2/Pimpinella_anisum_1_2018-05-15.jpg/1280px-Pimpinella_anisum_1_2018-05-15.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f6/Pimpinella_anisum._An%C3%ADs.jpg/1280px-Pimpinella_anisum._An%C3%ADs.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/768251487/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/765939129/large.jpg'
]::text[]
WHERE id = 'a6c21ef8-aab3-4129-b876-2cc206bb2684';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8e/Plectranthus_ornatus_01.jpg/1280px-Plectranthus_ornatus_01.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/9a/%E5%AF%B6%E5%A1%94%E9%A6%99_Plectranthus_ornatus_-%E5%A2%A8%E7%88%BE%E6%9C%AC%E6%A4%8D%E7%89%A9%E5%9C%92_Royal_Botanic_Gardens%2C_Melbourne-_%289200911896%29.jpg/1280px-%E5%AF%B6%E5%A1%94%E9%A6%99_Plectranthus_ornatus_-%E5%A2%A8%E7%88%BE%E6%9C%AC%E6%A4%8D%E7%89%A9%E5%9C%92_Royal_Botanic_Gardens%2C_Melbourne-_%289200911896%29.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/99/Plectranthus_ornatus_DublBotGd_20220530_2.jpg/1280px-Plectranthus_ornatus_DublBotGd_20220530_2.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/309030142/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/531295864/large.jpg'
]::text[]
WHERE id = '25c5d5ba-d0a9-42df-aecd-eb2048353fba';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://upload.wikimedia.org/wikipedia/commons/2/2d/Cotyledon_Pendens_4.JPG',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/44/201030_009_Lakeside_CA_-_Daniel%27s_Specialty_Nursery%2C_Cotyledon_pendens_Bashe_Cliffs_Plant.jpg/1280px-201030_009_Lakeside_CA_-_Daniel%27s_Specialty_Nursery%2C_Cotyledon_pendens_Bashe_Cliffs_Plant.jpg',
  'https://upload.wikimedia.org/wikipedia/commons/b/b4/Cotyledon_pendens_8_-_Copy.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/771797561/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/683411168/large.jpg'
]::text[]
WHERE id = '7f528d7d-cd34-47af-b7ba-49376eff9332';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://inaturalist-open-data.s3.amazonaws.com/photos/11354685/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/160842785/large.jpg',
  'https://static.inaturalist.org/photos/162646252/large.jpeg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/94757808/large.jpeg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/15206605/large.jpg'
]::text[]
WHERE id = 'c6983366-9ca2-42a6-a366-f88776a531c5';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1b/%E5%81%87%E6%9B%87%E8%8A%B1_Rhipsalidopsis_gaertneri_-%E9%A6%99%E6%B8%AF%E5%85%AC%E5%9C%92_Hong_Kong_Park-_%2836166683670%29.jpg/1280px-%E5%81%87%E6%9B%87%E8%8A%B1_Rhipsalidopsis_gaertneri_-%E9%A6%99%E6%B8%AF%E5%85%AC%E5%9C%92_Hong_Kong_Park-_%2836166683670%29.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f8/%E5%81%87%E6%9B%87%E8%8A%B1%28%E5%BE%A9%E6%B4%BB%E7%AF%80%E4%BB%99%E4%BA%BA%E6%8E%8C%29_Rhipsalidopsis_gaertneri_%28Schlumbergera_gaertneri%29_-%E9%A6%99%E6%B8%AF%E9%9D%92%E6%9D%BE%E8%A7%80%E8%98%AD%E8%8A%B1%E5%B1%95_Tuen_Mun%2C_Hong_Kong-_%2814081251106%29.jpg/1280px-%E5%81%87%E6%9B%87%E8%8A%B1%28%E5%BE%A9%E6%B4%BB%E7%AF%80%E4%BB%99%E4%BA%BA%E6%8E%8C%29_Rhipsalidopsis_gaertneri_%28Schlumbergera_gaertneri%29_-%E9%A6%99%E6%B8%AF%E9%9D%92%E6%9D%BE%E8%A7%80%E8%98%AD%E8%8A%B1%E5%B1%95_Tuen_Mun%2C_Hong_Kong-_%2814081251106%29.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f1/Rhipsalidopsis_gaertneri_1.jpg/1280px-Rhipsalidopsis_gaertneri_1.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/67134133/large.jpeg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/167966925/large.jpeg'
]::text[]
WHERE id = '4916e94e-4864-4a92-82b1-e5bfab10019e';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b5/Monstera_karstenianum-1-NRI-bengaluru-India.jpg/1280px-Monstera_karstenianum-1-NRI-bengaluru-India.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/10/Monstera_karstenianum-2-NRI-bengaluru-India.jpg/1280px-Monstera_karstenianum-2-NRI-bengaluru-India.jpg',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/ab/Monstera_karstenianum-3-NRI-bengaluru-India.jpg/1280px-Monstera_karstenianum-3-NRI-bengaluru-India.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/248281502/large.jpeg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/530509326/large.jpg'
]::text[]
WHERE id = 'c3926801-85d1-4d19-b250-022b19077f36';

UPDATE public.master_species
SET gallery_urls = ARRAY[
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/90/Sedum_clavatum_2019-12-13_6570.jpg/1280px-Sedum_clavatum_2019-12-13_6570.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2f/Sedum_clavatum_2019-12-13_6569.jpg/1280px-Sedum_clavatum_2019-12-13_6569.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail',
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f1/Sedum_clavatum_2019-12-13_6568.jpg/1280px-Sedum_clavatum_2019-12-13_6568.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/771357158/large.jpg',
  'https://inaturalist-open-data.s3.amazonaws.com/photos/766343234/large.jpg'
]::text[]
WHERE id = 'ad569a35-e457-41d3-8484-aabddc562408';
