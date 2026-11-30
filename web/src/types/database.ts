export type PlantCategory =
  | 'Interior'
  | 'Exterior'
  | 'Suculentas'
  | 'Aromáticas'
  | 'Cactus';

export type PlantDifficulty = 'Fácil' | 'Intermedia' | 'Avanzada';

export interface Nursery {
  id: string;
  owner_id: string;
  name: string;
  slug: string;
  whatsapp_phone: string | null;
  logo_url: string | null;
  brand_color: string;
  plan: 'free' | 'pro' | 'enterprise';
  created_at: string;
  updated_at: string;
}

export interface MasterSpecies {
  id: string;
  name: string;
  scientific_name: string;
  category: PlantCategory;
  difficulty: PlantDifficulty;
  light: string;
  water: string;
  location: string;
  substrate: string;
  pets: string;
  description: string;
  default_image_url: string | null;
  gallery_urls?: string[] | null;
}

export interface Plant {
  id: string;
  nursery_id: string;
  short_code: string;
  slug: string;
  name: string;
  scientific_name: string;
  category: PlantCategory;
  difficulty: PlantDifficulty;
  light: string;
  water: string;
  location: string;
  substrate: string;
  pets: string;
  description: string;
  image_url: string | null;
  gallery_urls?: string[] | null;
  qr_active: boolean;
  created_at: string;
  updated_at: string;
}

export interface PlantAnalytics {
  plant_id: string;
  nursery_id: string;
  name: string;
  short_code: string;
  total_scans: number;
  total_whatsapp_clicks: number;
}
