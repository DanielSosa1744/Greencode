export type PlantCategory =
  | 'Interior'
  | 'Exterior'
  | 'Suculentas'
  | 'Aromáticas'
  | 'Cactus'
  | 'Árboles y Arbustos'
  | 'Frutales'
  | 'Nativas Argentinas'
  | 'Trepadoras y Cubresuelos'
  | 'Acuáticas';

export type PlantDifficulty = 'Fácil' | 'Intermedia' | 'Avanzada';

export interface CareDetails {
  frost_resistance?: string;
  foliage_type?: string;
  pollinators?: string;
  size_5_years?: string;
  growth_speed?: string;
  flowering?: string;
  maintenance?: string;
  pruning?: string;
  fertilization?: string;
  compatibility?: string[];
  calendar?: {
    spring?: string;
    summer?: string;
    autumn?: string;
    winter?: string;
  };
  troubleshooting?: {
    yellow_leaves?: string;
    watering_check?: string;
    no_flowers?: string;
    pests?: string;
  };
  faqs?: {
    can_move?: string;
    loses_leaves?: string;
    maintenance_note?: string;
  };
  interesting_facts?: {
    origin_history?: string;
    botanical_fact?: string;
    curiosities?: string;
  };
}

export interface Nursery {
  id: string;
  owner_id: string;
  name: string;
  slug: string;
  whatsapp_phone: string | null;
  logo_url: string | null;
  brand_color: string;
  plan: 'free' | 'pro' | 'enterprise';
  plan_expires_at?: string | null;
  proper_names_enabled?: boolean;
  created_at: string;
  updated_at: string;
}

export interface PlantInstance {
  id: string;
  nursery_id: string;
  plant_id: string;
  qr_token: string;
  assigned_name_id: string | null;
  epithet_id?: string | null;
  name_prefix?: string | null;
  display_name?: string | null;
  name_story?: string | null;
  status: 'pending' | 'activated' | 'void';
  created_at: string;
  activated_at: string | null;
  plant_names?: { name: string } | null;
}

export interface MasterSpecies {
  id: string;
  name: string;
  scientific_name: string;
  common_names?: string | null;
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
  care_details?: CareDetails | null;
}

export interface Plant {
  id: string;
  nursery_id: string;
  short_code: string;
  slug: string;
  name: string;
  scientific_name: string;
  common_names?: string | null;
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
  care_details?: CareDetails | null;
  stock?: number;
  price?: number | null;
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
