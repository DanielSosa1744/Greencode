'use client';

import { useState } from 'react';
import Link from 'next/link';
import {
  QrCode,
  Printer,
  Search,
  Tag,
  Pencil,
  Trash2,
  Upload,
  X,
  CheckSquare,
  Sprout,
  LayoutGrid,
  Home,
  Sun,
  Flower2,
  Leaf,
  CheckCircle2,
  ArrowUp,
  ArrowDown,
  GripVertical,
  Star,
  Trees,
  Apple,
  Compass,
  Waves,
} from 'lucide-react';
import { createClient } from '@/lib/supabase/client';
import { matchesPlantQuery } from '@/lib/plant-aliases';
import { createShortCode, getPublicPlantUrl, slugify } from '@/lib/short-code';
import {
  buildSupportRenewWhatsAppUrl,
  formatPlanDate,
  getEffectivePlan,
  getPlanDaysRemaining,
  isPlanExpired,
} from '@/lib/plan';
import { QrSvg } from '@/components/qr/QrSvg';
import { DashboardNav } from '@/components/dashboard/DashboardNav';
import type {
  MasterSpecies,
  Nursery,
  Plant,
  PlantCategory,
  PlantDifficulty,
  PlantInstance,
} from '@/types/database';

interface DashboardClientProps {
  nursery: Nursery;
  initialPlants: Plant[];
  masterSpecies: MasterSpecies[];
  initialInstances?: PlantInstance[];
  initialAction?: 'import' | 'new';
  isAdmin?: boolean;
}

const EMPTY_FORM = {
  name: '',
  scientific_name: '',
  common_names: '',
  category: 'Interior' as PlantCategory,
  difficulty: 'Fácil' as PlantDifficulty,
  light: 'Luz indirecta brillante',
  water: 'Moderado (1 vez/sem)',
  location: 'Interior luminoso',
  substrate: 'Universal bien drenado',
  pets: 'Consultar',
  image_url: '',
  image_url_2: '',
  image_url_3: '',
  image_url_4: '',
  image_url_5: '',
  image_url_6: '',
  description: '',
  origin_history: '',
  botanical_fact: '',
  curiosities: '',
  qr_active: true,
};

type PhotoSlotKey =
  | 'image_url'
  | 'image_url_2'
  | 'image_url_3'
  | 'image_url_4'
  | 'image_url_5'
  | 'image_url_6';

const PHOTO_SLOTS: { key: PhotoSlotKey; label: string; placeholder: string }[] = [
  { key: 'image_url', label: 'Portada', placeholder: 'Foto 1 (Principal / planta entera) https://...' },
  { key: 'image_url_2', label: 'Foto 2', placeholder: 'Foto 2 (Detalle de hoja / flor) opcional' },
  { key: 'image_url_3', label: 'Foto 3', placeholder: 'Foto 3 (Otro estado / etapa) opcional' },
  { key: 'image_url_4', label: 'Foto 4', placeholder: 'Foto 4 (En maceta / ambiente) opcional' },
  { key: 'image_url_5', label: 'Foto 5', placeholder: 'Foto 5 (Vista adicional) opcional' },
  { key: 'image_url_6', label: 'Foto 6', placeholder: 'Foto 6 (Vista adicional) opcional' },
];

export function DashboardClient({
  nursery,
  initialPlants,
  masterSpecies,
  initialInstances = [],
  initialAction,
  isAdmin = false,
}: DashboardClientProps) {
  const [plants, setPlants] = useState<Plant[]>(initialPlants);
  const [instances, setInstances] = useState<PlantInstance[]>(initialInstances);
  const [selectedQrToken, setSelectedQrToken] = useState<string | null>(null);
  const [dragPhotoIdx, setDragPhotoIdx] = useState<number | null>(null);
  const [dragOverPhotoIdx, setDragOverPhotoIdx] = useState<number | null>(null);
  const [syncMasterPhotos, setSyncMasterPhotos] = useState(false);
  const [query, setQuery] = useState('');
  const [category, setCategory] = useState<string>('Todas');
  const [selectedIds, setSelectedIds] = useState<string[]>([]);
  const [printingPdf, setPrintingPdf] = useState(false);

  const effectivePlan = getEffectivePlan(nursery);
  const planExpired = isPlanExpired(nursery);
  const planDaysLeft = getPlanDaysRemaining(nursery.plan_expires_at);

  // Modals
  const [showPlantModal, setShowPlantModal] = useState(
    initialAction === 'new' && !(effectivePlan === 'free' && initialPlants.length >= 10)
  );
  const [editingPlantId, setEditingPlantId] = useState<string | null>(null);
  const [showCatalogModal, setShowCatalogModal] = useState(
    initialAction === 'import'
  );
  const [catalogQuery, setCatalogQuery] = useState('');
  const [catalogCategory, setCatalogCategory] = useState('Todas');
  const [catalogLimit, setCatalogLimit] = useState(100);
  const [selectedCatalogIds, setSelectedCatalogIds] = useState<string[]>([]);
  const [showPrintModal, setShowPrintModal] = useState(false);
  const [reprintTarget, setReprintTarget] = useState<{
    plant: Plant;
    qrToken: string;
    label: string;
  } | null>(null);
  const [printMode, setPrintMode] = useState<'fill_page' | 'copies' | 'once'>('fill_page');
  const [printLayout, setPrintLayout] = useState<'3x4' | '4x6' | '30x40' | 'thermal_60x40'>('3x4');
  const [printNote, setPrintNote] = useState('');
  const [requestingPrint, setRequestingPrint] = useState(false);
  const [printRequestFeedback, setPrintRequestFeedback] = useState<{
    type: 'success' | 'error';
    title: string;
    message: string;
  } | null>(null);
  const [copiesPerPlant, setCopiesPerPlant] = useState<number>(6);
  const [qrPlant, setQrPlant] = useState<Plant | null>(null);
  const [stockPricePlant, setStockPricePlant] = useState<Plant | null>(null);
  const [stockInput, setStockInput] = useState('0');
  const [priceInput, setPriceInput] = useState('');
  const [savingStockPrice, setSavingStockPrice] = useState(false);
  const [saving, setSaving] = useState(false);
  const [uploadingImg, setUploadingImg] = useState(false);

  const [form, setForm] = useState(EMPTY_FORM);

  const categories = [
    'Todas',
    'Interior',
    'Cactus',
    'Suculentas',
    'Árboles y Arbustos',
    'Frutales',
    'Aromáticas',
    'Nativas Argentinas',
    'Trepadoras y Cubresuelos',
    'Acuáticas',
  ];

  const categoryIcons: Record<string, typeof LayoutGrid> = {
    Todas: LayoutGrid,
    Interior: Home,
    Exterior: Sun,
    Suculentas: Sprout,
    Aromáticas: Flower2,
    Cactus: Leaf,
    'Árboles y Arbustos': Trees,
    Frutales: Apple,
    'Nativas Argentinas': Compass,
    'Trepadoras y Cubresuelos': Sun,
    Acuáticas: Waves,
  };

  const categoryCounts = categories.reduce<Record<string, number>>((acc, c) => {
    acc[c] =
      c === 'Todas'
        ? plants.length
        : plants.filter((p) => p.category === c).length;
    return acc;
  }, {});

  const filtered = plants.filter((p) => {
    const matchCat = category === 'Todas' || p.category === category;
    const matchText = matchesPlantQuery(query, [
      p.name,
      p.scientific_name,
      p.common_names,
      p.description,
    ]);
    return matchCat && matchText;
  });

  const refreshInstances = async () => {
    try {
      const supabase = createClient();
      const { data } = await supabase
        .from('plant_instances')
        .select('id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)')
        .eq('nursery_id', nursery.id)
        .neq('status', 'void')
        .order('created_at', { ascending: false });
      if (data) {
        setInstances(data as unknown as PlantInstance[]);
      }
    } catch {
      // Ignore background refresh errors
    }
  };

  const toggleSelect = (id: string) => {
    setSelectedIds((prev) =>
      prev.includes(id) ? prev.filter((item) => item !== id) : [...prev, id]
    );
  };

  const toggleSelectAll = () => {
    if (selectedIds.length === filtered.length) {
      setSelectedIds([]);
    } else {
      setSelectedIds(filtered.map((p) => p.id));
    }
  };

  const isFreeLimitReached = effectivePlan === 'free' && plants.length >= 10;

  const openNewModal = () => {
    if (isFreeLimitReached) {
      alert('Alcanzaste el límite de 10 plantas del Plan FREE. Actualizá a Plan PRO para crear especies y QR ilimitados.');
      return;
    }
    setEditingPlantId(null);
    setForm(EMPTY_FORM);
    setSyncMasterPhotos(false);
    setShowPlantModal(true);
  };

  const openEditModal = (p: Plant) => {
    setEditingPlantId(p.id);
    setSyncMasterPhotos(false);
    setForm({
      name: p.name,
      scientific_name: p.scientific_name,
      common_names: p.common_names || '',
      category: p.category,
      difficulty: p.difficulty,
      light: p.light,
      water: p.water,
      location: p.location,
      substrate: p.substrate,
      pets: p.pets,
      image_url: p.image_url || '',
      image_url_2: p.gallery_urls?.[0] || '',
      image_url_3: p.gallery_urls?.[1] || '',
      image_url_4: p.gallery_urls?.[2] || '',
      image_url_5: p.gallery_urls?.[3] || '',
      image_url_6: p.gallery_urls?.[4] || '',
      description: p.description,
      origin_history: p.care_details?.interesting_facts?.origin_history || '',
      botanical_fact: p.care_details?.interesting_facts?.botanical_fact || '',
      curiosities: p.care_details?.interesting_facts?.curiosities || '',
      qr_active: p.qr_active,
    });
    setShowPlantModal(true);
  };

  const movePhotoSlot = (fromIdx: number, toIdx: number) => {
    if (
      fromIdx === toIdx ||
      fromIdx < 0 ||
      toIdx < 0 ||
      fromIdx >= PHOTO_SLOTS.length ||
      toIdx >= PHOTO_SLOTS.length
    ) {
      return;
    }
    setForm((prev) => {
      const values = PHOTO_SLOTS.map((s) => prev[s.key]);
      const [moved] = values.splice(fromIdx, 1);
      values.splice(toIdx, 0, moved);
      const next = { ...prev };
      PHOTO_SLOTS.forEach((s, i) => {
        next[s.key] = values[i];
      });
      return next;
    });
  };

  const handleImageUpload = async (
    e: React.ChangeEvent<HTMLInputElement>,
    field: PhotoSlotKey = 'image_url'
  ) => {
    const inputEl = e.target;
    const file = inputEl.files?.[0];
    if (!file) return;
    setUploadingImg(true);
    try {
      const supabase = createClient();
      const ext = file.name.split('.').pop() || 'jpg';
      const path = `${nursery.id}/${Date.now()}-${field}.${ext}`;
      const { error: uploadErr } = await supabase.storage
        .from('plant-images')
        .upload(path, file, { upsert: true });

      if (!uploadErr) {
        const { data } = supabase.storage.from('plant-images').getPublicUrl(path);
        setForm((prev) => ({ ...prev, [field]: data.publicUrl }));
      } else {
        const reader = new FileReader();
        reader.onload = () => {
          if (typeof reader.result === 'string') {
            setForm((prev) => ({ ...prev, [field]: reader.result as string }));
          }
        };
        reader.readAsDataURL(file);
      }
    } finally {
      inputEl.value = '';
      setUploadingImg(false);
    }
  };

  const handleSavePlant = async (e: React.FormEvent) => {
    e.preventDefault();
    setSaving(true);
    try {
      const supabase = createClient();

      const allOrderedPhotos = [
        form.image_url.trim(),
        form.image_url_2.trim(),
        form.image_url_3.trim(),
        form.image_url_4.trim(),
        form.image_url_5.trim(),
        form.image_url_6.trim(),
      ].filter(Boolean);
      const uniqueOrderedPhotos = Array.from(new Set(allOrderedPhotos));
      const primaryImageUrl = uniqueOrderedPhotos[0] || null;
      const gallery_urls = uniqueOrderedPhotos.slice(1);

      const interesting_facts = {
        ...(form.origin_history.trim() ? { origin_history: form.origin_history.trim() } : {}),
        ...(form.botanical_fact.trim() ? { botanical_fact: form.botanical_fact.trim() } : {}),
        ...(form.curiosities.trim() ? { curiosities: form.curiosities.trim() } : {}),
      };

      if (editingPlantId) {
        const existingPlant = plants.find((item) => item.id === editingPlantId);
        const nextCareDetails = {
          ...(existingPlant?.care_details || {}),
          ...(Object.keys(interesting_facts).length > 0
            ? { interesting_facts }
            : {}),
        };
        if (Object.keys(interesting_facts).length === 0 && nextCareDetails.interesting_facts) {
          delete nextCareDetails.interesting_facts;
        }

        const { data, error } = await supabase
          .from('plants')
          .update({
            name: form.name.trim(),
            scientific_name: form.scientific_name.trim(),
            common_names: form.common_names.trim() || null,
            category: form.category,
            difficulty: form.difficulty,
            light: form.light.trim(),
            water: form.water.trim(),
            location: form.location.trim(),
            substrate: form.substrate.trim(),
            pets: form.pets.trim(),
            image_url: primaryImageUrl,
            gallery_urls,
            description: form.description.trim(),
            care_details: nextCareDetails,
            qr_active: form.qr_active,
            updated_at: new Date().toISOString(),
          })
          .eq('id', editingPlantId)
          .select()
          .single();

        if (error) throw error;
        if (data) {
          setPlants((prev) =>
            prev.map((item) => (item.id === editingPlantId ? (data as Plant) : item))
          );
        }
      } else {
        const short_code = createShortCode();
        const slug = `${slugify(form.name) || 'planta'}-${short_code}`;

        const { data, error } = await supabase
          .from('plants')
          .insert({
            nursery_id: nursery.id,
            short_code,
            slug,
            name: form.name.trim(),
            scientific_name: form.scientific_name.trim(),
            common_names: form.common_names.trim() || null,
            category: form.category,
            difficulty: form.difficulty,
            light: form.light.trim(),
            water: form.water.trim(),
            location: form.location.trim(),
            substrate: form.substrate.trim(),
            pets: form.pets.trim(),
            image_url: primaryImageUrl,
            gallery_urls,
            description: form.description.trim(),
            care_details:
              Object.keys(interesting_facts).length > 0
                ? { interesting_facts }
                : {},
            qr_active: form.qr_active,
          })
          .select()
          .single();

        if (error) throw error;
        if (data) {
          const createdPlant = data as Plant;
          setPlants((prev) => [createdPlant, ...prev]);
          if (nursery.proper_names_enabled) {
            const { data: inst } = await supabase
              .from('plant_instances')
              .insert({
                nursery_id: nursery.id,
                plant_id: createdPlant.id,
                qr_token: crypto.randomUUID().replace(/-/g, '').slice(0, 8),
                status: 'pending',
              })
              .select('id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)')
              .single();
            if (inst) {
              setInstances((prev) => [inst as unknown as PlantInstance, ...prev]);
            }
          }
        }
      }

      if (isAdmin && syncMasterPhotos && form.scientific_name.trim()) {
        const res = await fetch('/api/admin/master-species-photos', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            scientificName: form.scientific_name.trim(),
            defaultImageUrl: primaryImageUrl,
            galleryUrls: gallery_urls,
          }),
        });
        if (!res.ok) {
          const payload = (await res.json().catch(() => null)) as { error?: string } | null;
          alert(
            `La ficha se guardó en tu vivero, pero no se pudo actualizar la Biblioteca global: ${payload?.error || 'error desconocido'}`
          );
        }
      }

      setShowPlantModal(false);
      setEditingPlantId(null);
      setForm(EMPTY_FORM);
      setSyncMasterPhotos(false);
    } catch (err) {
      alert(err instanceof Error ? err.message : 'Error guardando planta');
    } finally {
      setSaving(false);
    }
  };

  const handleDeletePlant = async (p: Plant) => {
    if (!confirm(`¿Eliminar "${p.name}"? Su código QR dejará de funcionar.`)) return;
    try {
      const supabase = createClient();
      const { error } = await supabase.from('plants').delete().eq('id', p.id);
      if (error) throw error;
      setPlants((prev) => prev.filter((item) => item.id !== p.id));
      setSelectedIds((prev) => prev.filter((id) => id !== p.id));
    } catch (err) {
      alert(err instanceof Error ? err.message : 'Error eliminando planta');
    }
  };

  const openStockPriceModal = (p: Plant) => {
    setStockPricePlant(p);
    setStockInput(String(p.stock ?? 0));
    setPriceInput(p.price != null ? String(p.price) : '');
  };

  const handleSaveStockPrice = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!stockPricePlant) return;

    const parsedStock = Number.parseInt(stockInput.trim() || '0', 10);
    if (!Number.isFinite(parsedStock) || parsedStock < 0) {
      alert('El stock debe ser un número entero mayor o igual a 0.');
      return;
    }

    const rawPrice = priceInput.trim().replace(',', '.');
    let parsedPrice: number | null = null;
    if (rawPrice !== '') {
      const numericPrice = Number(rawPrice);
      if (!Number.isFinite(numericPrice) || numericPrice < 0) {
        alert('El precio debe ser un número mayor o igual a 0.');
        return;
      }
      parsedPrice = Math.round(numericPrice * 100) / 100;
    }

    setSavingStockPrice(true);
    try {
      const supabase = createClient();
      const { data, error } = await supabase
        .from('plants')
        .update({ stock: parsedStock, price: parsedPrice })
        .eq('id', stockPricePlant.id)
        .eq('nursery_id', nursery.id)
        .select()
        .single();

      if (error) throw error;
      if (data) {
        setPlants((prev) =>
          prev.map((item) => (item.id === stockPricePlant.id ? (data as Plant) : item))
        );
      }
      setStockPricePlant(null);
    } catch (err) {
      alert(err instanceof Error ? err.message : 'Error guardando stock y precio');
    } finally {
      setSavingStockPrice(false);
    }
  };

  const isSpecImported = (spec: MasterSpecies) => {
    const specSci = spec.scientific_name.trim().toLowerCase();
    const specName = spec.name.trim().toLowerCase();
    return plants.some((p) => {
      const pSci = p.scientific_name.trim().toLowerCase();
      const pName = p.name.trim().toLowerCase();
      return (specSci !== '' && pSci === specSci) || (specName !== '' && pName === specName);
    });
  };

  const toggleCatalogSelect = (id: string) => {
    const spec = masterSpecies.find((s) => s.id === id);
    if (spec && isSpecImported(spec)) return;
    setSelectedCatalogIds((prev) =>
      prev.includes(id) ? prev.filter((item) => item !== id) : [...prev, id]
    );
  };

  const handleImportSelected = async () => {
    if (selectedCatalogIds.length === 0) return;
    const specs = masterSpecies.filter(
      (s) => selectedCatalogIds.includes(s.id) && !isSpecImported(s)
    );
    if (specs.length === 0) {
      setSelectedCatalogIds([]);
      alert('Las especies seleccionadas ya están en tu catálogo.');
      return;
    }

    if (effectivePlan === 'free') {
      const remaining = Math.max(0, 10 - plants.length);
      if (remaining === 0) {
        alert(
          'Alcanzaste el límite de 10 plantas del Plan FREE. Actualizá a Plan PRO para importar más especies.'
        );
        return;
      }
      if (specs.length > remaining) {
        alert(
          `En Plan FREE podés sumar hasta ${remaining} especie(s) más (seleccionaste ${specs.length}).`
        );
        return;
      }
    }

    setSaving(true);
    try {
      const supabase = createClient();
      const rows = specs.map((spec) => {
        const short_code = createShortCode();
        return {
          nursery_id: nursery.id,
          short_code,
          slug: `${slugify(spec.name) || 'planta'}-${short_code}`,
          name: spec.name,
          scientific_name: spec.scientific_name,
          common_names: spec.common_names || null,
          category: spec.category,
          difficulty: spec.difficulty,
          light: spec.light,
          water: spec.water,
          location: spec.location,
          substrate: spec.substrate,
          pets: spec.pets,
          description: spec.description,
          image_url: spec.default_image_url,
          gallery_urls: spec.gallery_urls || [],
          care_details: spec.care_details || {},
          qr_active: true,
        };
      });

      const { data, error } = await supabase
        .from('plants')
        .insert(rows)
        .select();

      if (error) throw error;
      if (data) {
        const createdPlants = data as Plant[];
        setPlants((prev) => [...createdPlants, ...prev]);
        if (nursery.proper_names_enabled && createdPlants.length > 0) {
          const newInstances = createdPlants.map((pl) => ({
            nursery_id: nursery.id,
            plant_id: pl.id,
            qr_token: crypto.randomUUID().replace(/-/g, '').slice(0, 8),
            status: 'pending' as const,
          }));
          const { data: instData } = await supabase
            .from('plant_instances')
            .insert(newInstances)
            .select('id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)');
          if (instData) {
            setInstances((prev) => [
              ...(instData as unknown as PlantInstance[]),
              ...prev,
            ]);
          }
        }
        setSelectedCatalogIds([]);
        setShowCatalogModal(false);
      }
    } catch (err) {
      alert(err instanceof Error ? err.message : 'Error importando especies');
    } finally {
      setSaving(false);
    }
  };

  const handleImportSpecies = async (spec: MasterSpecies) => {
    if (isSpecImported(spec)) {
      alert(`"${spec.name}" ya está importada en tu catálogo.`);
      return;
    }
    if (effectivePlan === 'free' && plants.length >= 10) {
      alert(
        'Alcanzaste el límite de 10 plantas del Plan FREE. Actualizá a Plan PRO para importar más especies.'
      );
      return;
    }
    setSaving(true);
    try {
      const supabase = createClient();
      const short_code = createShortCode();
      const slug = `${slugify(spec.name) || 'planta'}-${short_code}`;

      const { data, error } = await supabase
        .from('plants')
        .insert({
          nursery_id: nursery.id,
          short_code,
          slug,
          name: spec.name,
          scientific_name: spec.scientific_name,
          common_names: spec.common_names || null,
          category: spec.category,
          difficulty: spec.difficulty,
          light: spec.light,
          water: spec.water,
          location: spec.location,
          substrate: spec.substrate,
          pets: spec.pets,
          description: spec.description,
          image_url: spec.default_image_url,
          gallery_urls: spec.gallery_urls || [],
          care_details: spec.care_details || {},
          qr_active: true,
        })
        .select()
        .single();

      if (error) throw error;
      if (data) {
        const createdPlant = data as Plant;
        setPlants((prev) => [createdPlant, ...prev]);
        if (nursery.proper_names_enabled) {
          const { data: inst } = await supabase
            .from('plant_instances')
            .insert({
              nursery_id: nursery.id,
              plant_id: createdPlant.id,
              qr_token: crypto.randomUUID().replace(/-/g, '').slice(0, 8),
              status: 'pending',
            })
            .select('id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)')
            .single();
          if (inst) {
            setInstances((prev) => [inst as unknown as PlantInstance, ...prev]);
          }
        }
        setShowCatalogModal(false);
      }
    } catch (err) {
      alert(err instanceof Error ? err.message : 'Error importando especie');
    } finally {
      setSaving(false);
    }
  };

  const handleDownloadPdf = async () => {
    if (!reprintTarget && selectedIds.length === 0) return;
    setPrintingPdf(true);
    try {
      const payload = reprintTarget
        ? {
            reprintInstanceToken: reprintTarget.qrToken,
            mode: 'once',
            layout: printLayout,
          }
        : {
            plantIds: selectedIds,
            mode: printMode,
            layout: printLayout,
            copiesPerPlant,
          };

      const res = await fetch('/api/labels/pdf', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload),
      });
      if (!res.ok) throw new Error('Error generando PDF');
      const blob = await res.blob();
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = reprintTarget
        ? `greencode-reimpresion-${reprintTarget.qrToken}.pdf`
        : `greencode-etiquetas-${nursery.slug}.pdf`;
      a.click();
      URL.revokeObjectURL(url);
      if (!reprintTarget && nursery.proper_names_enabled) {
        refreshInstances();
      }
      setShowPrintModal(false);
      setReprintTarget(null);
    } catch (err) {
      alert(err instanceof Error ? err.message : 'No se pudo generar el PDF');
    } finally {
      setPrintingPdf(false);
    }
  };

  const handleRequestPrintToManager = async () => {
    if (selectedIds.length === 0) return;
    setRequestingPrint(true);
    try {
      const supabase = createClient();
      const {
        data: { user },
      } = await supabase.auth.getUser();
      if (!user) throw new Error('Sesión expirada');

      const perPage =
        printLayout === '30x40'
          ? 36
          : printLayout === '4x6'
          ? 24
          : printLayout === 'thermal_60x40'
          ? 1
          : 12;
      const totalLabels =
        printMode === 'fill_page'
          ? Math.ceil(selectedIds.length / perPage) * perPage
          : printMode === 'copies'
          ? selectedIds.length * copiesPerPlant
          : selectedIds.length;

      const { error } = await supabase.from('print_requests').insert({
        nursery_id: nursery.id,
        requested_by: user.id,
        layout: printLayout,
        mode: printMode,
        copies_per_plant: copiesPerPlant,
        plant_ids: selectedIds,
        total_labels: totalLabels,
        note: printNote.trim() || null,
        status: 'pending',
      });

      if (error) throw new Error(error.message);
      setPrintNote('');
      setShowPrintModal(false);
      setPrintRequestFeedback({
        type: 'success',
        title: 'Solicitud enviada',
        message:
          'Tu pedido de impresión fue enviado a GreenCode Manager. Te avisaremos cuando esté listo.',
      });
    } catch (err) {
      setPrintRequestFeedback({
        type: 'error',
        title: 'No se pudo enviar',
        message:
          err instanceof Error
            ? err.message
            : 'No se pudo enviar la solicitud de impresión.',
      });
    } finally {
      setRequestingPrint(false);
    }
  };

  return (
    <div className="min-h-screen w-full overflow-x-hidden bg-[#F5F5F5] text-[#333333]">
      <DashboardNav
        nurseryName={nursery.name}
        plan={nursery.plan}
        isAdmin={isAdmin}
        onImportCatalog={() => setShowCatalogModal(true)}
        onNewPlant={openNewModal}
      />

      <main className="w-full px-4 pb-24 pt-3 sm:px-6 sm:py-6 lg:px-8">
        {(planExpired ||
          (nursery.plan !== 'free' &&
            planDaysLeft !== null &&
            planDaysLeft <= 5)) && (
          <div
            className={`mb-4 flex flex-wrap items-center justify-between gap-3 rounded-2xl border px-4 py-3 text-xs ${
              planExpired
                ? 'border-red-200 bg-red-50 text-red-800'
                : 'border-amber-200 bg-amber-50 text-amber-900'
            }`}
          >
            <div>
              <span className="font-bold">
                {planExpired
                  ? `Tu Plan ${nursery.plan.toUpperCase()} venció el ${formatPlanDate(nursery.plan_expires_at)}.`
                  : `Tu Plan ${nursery.plan.toUpperCase()} vence en ${planDaysLeft} día(s) (${formatPlanDate(nursery.plan_expires_at)}).`}
              </span>{' '}
              <span>
                {planExpired
                  ? 'Tus plantas siguen activas, pero aplican los límites del Plan FREE hasta que renueves.'
                  : 'Renová a tiempo para mantener tus funciones sin interrupciones.'}
              </span>
            </div>
            <a
              href={buildSupportRenewWhatsAppUrl({
                nurseryId: nursery.id,
                nurseryName: nursery.name,
                plan: nursery.plan,
              })}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1.5 rounded-xl bg-[#25D366] px-3 py-1.5 text-xs font-bold text-white transition hover:bg-[#20BD5A]"
            >
              Renovar por WhatsApp
            </a>
          </div>
        )}

        {/* Toolbar */}
        <div className="mb-4 flex flex-col gap-2.5 rounded-2xl border border-neutral-200 bg-white p-2.5 shadow-sm sm:mb-5 sm:gap-3 sm:p-3.5">
          <div className="grid grid-cols-4 gap-1.5 sm:grid-cols-6 lg:flex lg:items-stretch lg:gap-1.5">
            {categories.map((c) => {
              const Icon = categoryIcons[c] || Leaf;
              const count = categoryCounts[c] ?? 0;
              const isActive = category === c;
              return (
                <button
                  key={c}
                  onClick={() => setCategory(c)}
                  className={`flex min-w-0 flex-col items-center justify-center gap-1 rounded-xl border px-1.5 py-2 text-center transition lg:flex-1 lg:px-1.5 lg:py-2 ${
                    isActive
                      ? 'border-[#2E7D32] bg-[#2E7D32] text-white shadow-sm'
                      : 'border-neutral-200 bg-neutral-50 text-neutral-700 hover:border-neutral-300 hover:bg-neutral-100 hover:text-neutral-900'
                  }`}
                >
                  <span className="flex items-center justify-center gap-1">
                    <Icon className="h-5 w-5 shrink-0 sm:h-6 sm:w-6" strokeWidth={1.75} />
                    <span
                      className={`rounded-full px-1.5 py-0.5 text-[10px] font-bold leading-none tabular-nums ${
                        isActive
                          ? 'bg-white/20 text-white'
                          : 'bg-neutral-200/80 text-neutral-600'
                      }`}
                    >
                      {count}
                    </span>
                  </span>
                  <span className="line-clamp-2 w-full text-[10px] font-semibold leading-tight sm:text-[11px]">
                    {c}
                  </span>
                </button>
              );
            })}

            {filtered.length > 0 && (
              <button
                onClick={toggleSelectAll}
                className="flex min-w-0 flex-col items-center justify-center gap-1 rounded-xl border border-neutral-200 bg-white px-1.5 py-2 text-center text-[10px] font-semibold leading-tight text-neutral-700 transition hover:bg-neutral-50 sm:text-[11px] lg:flex-1 lg:px-1.5 lg:py-2"
              >
                <CheckSquare className="h-5 w-5 shrink-0 sm:h-6 sm:w-6" strokeWidth={1.75} />
                <span>
                  {selectedIds.length === filtered.length ? 'Ninguna' : 'Todas'}
                </span>
              </button>
            )}

            {selectedIds.length > 0 && (
              <button
                onClick={() => setShowPrintModal(true)}
                className="flex min-w-0 flex-col items-center justify-center gap-1 rounded-xl bg-neutral-900 px-1.5 py-2 text-center text-[10px] font-semibold leading-tight text-white transition hover:bg-neutral-800 sm:text-[11px] lg:flex-1 lg:px-1.5 lg:py-2"
              >
                <span className="flex items-center justify-center gap-1">
                  <Printer className="h-5 w-5 shrink-0 sm:h-6 sm:w-6" strokeWidth={1.75} />
                  <span className="rounded-full bg-white/20 px-1.5 py-0.5 text-[10px] font-bold leading-none tabular-nums">
                    {selectedIds.length}
                  </span>
                </span>
                <span>PDF</span>
              </button>
            )}
          </div>

          <div className="relative w-full">
            <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-neutral-400" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Buscar por nombre, científico o coloquial..."
              className="w-full rounded-xl border border-neutral-200 bg-neutral-50 py-2.5 pl-9 pr-3 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
            />
          </div>
        </div>

        {/* Species Grid */}
        {filtered.length === 0 ? (
          <div className="rounded-3xl border border-dashed border-neutral-300 bg-white p-12 text-center">
            <p className="font-semibold text-neutral-800">
              Todavía no tenés plantas cargadas
            </p>
            <p className="mt-1 text-sm text-neutral-500">
              Usá &ldquo;Importar Catálogo&rdquo; para sumar especies en 1 clic o
              creá una nueva planta.
            </p>
          </div>
        ) : (
          <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 2xl:grid-cols-5">
            {filtered.map((p) => {
              const checked = selectedIds.includes(p.id);
              return (
                <article
                  key={p.id}
                  className={`group flex flex-col overflow-hidden rounded-2xl border bg-white shadow-sm transition hover:shadow-md ${
                    checked
                      ? 'border-[#2E7D32] ring-2 ring-[#2E7D32]/15'
                      : 'border-neutral-200'
                  }`}
                >
                  {/* Imagen principal (~2/3 de la tarjeta) */}
                  <div className="relative aspect-[4/3] w-full overflow-hidden bg-[#E8F5E9]">
                    <Link
                      href={`/q/${p.short_code}`}
                      target="_blank"
                      title={`Abrir ficha de ${p.name}`}
                      aria-label={`Abrir ficha de ${p.name}`}
                      className="block h-full w-full cursor-pointer"
                    >
                      {p.image_url ? (
                        // eslint-disable-next-line @next/next/no-img-element
                        <img
                          src={p.image_url}
                          alt={p.name}
                          className="h-full w-full object-cover transition duration-300 group-hover:scale-105"
                        />
                      ) : (
                        <div className="flex h-full w-full items-center justify-center text-[#2E7D32]/35">
                          <Sprout className="h-14 w-14" />
                        </div>
                      )}
                    </Link>

                    {/* Checkbox de selección sobre la imagen */}
                    <label
                      className="absolute left-3 top-3 z-10 flex cursor-pointer items-center justify-center rounded-lg bg-white/90 p-1.5 shadow-sm backdrop-blur-sm transition hover:bg-white"
                      title="Seleccionar para imprimir PDF"
                    >
                      <input
                        type="checkbox"
                        checked={checked}
                        onChange={() => toggleSelect(p.id)}
                        className="h-4 w-4 cursor-pointer accent-[#2E7D32]"
                      />
                    </label>

                    {/* Categoría y estado pausado */}
                    <div className="pointer-events-none absolute right-3 top-3 flex items-center gap-1.5">
                      <span className="rounded-full bg-white/90 px-2.5 py-0.5 text-[11px] font-semibold text-neutral-700 shadow-sm backdrop-blur-sm">
                        {p.category}
                      </span>
                      {!p.qr_active && (
                        <span className="rounded-full bg-neutral-900/75 px-2.5 py-0.5 text-[11px] font-semibold text-white shadow-sm backdrop-blur-sm">
                          Pausado
                        </span>
                      )}
                    </div>
                  </div>

                  {/* Información compacta (~1/3 inferior junto con acciones) */}
                  <div className="px-4 py-3">
                    <h3 className="truncate text-base font-bold text-neutral-900">
                      {p.name}
                    </h3>
                    <p className="truncate text-xs italic text-neutral-500">
                      {p.scientific_name}
                    </p>
                    <div className="mt-1.5 flex items-center justify-between gap-2 text-xs">
                      <span
                        className={`font-semibold ${
                          (p.stock ?? 0) > 0 ? 'text-[#2E7D32]' : 'text-neutral-400'
                        }`}
                      >
                        Stock: {p.stock ?? 0}
                      </span>
                      <span className="font-semibold text-neutral-700">
                        {p.price != null
                          ? `$${Number(p.price).toLocaleString('es-AR', {
                              minimumFractionDigits: 0,
                              maximumFractionDigits: 2,
                            })}`
                          : 'Sin precio'}
                      </span>
                    </div>
                  </div>

                  <div className="mt-auto flex items-center gap-1.5 border-t border-neutral-100 bg-neutral-50/70 px-3 py-2.5">
                    <button
                      onClick={() => {
                        setSelectedQrToken(null);
                        setQrPlant(p);
                      }}
                      className="inline-flex flex-1 items-center justify-center gap-1 rounded-lg bg-[#E8F5E9] py-1.5 text-xs font-semibold text-[#2E7D32] transition hover:bg-[#d8eedb]"
                    >
                      <QrCode className="h-3.5 w-3.5" />
                      QR
                    </button>
                    <button
                      type="button"
                      onClick={() => openStockPriceModal(p)}
                      className="inline-flex flex-1 items-center justify-center gap-1 rounded-lg border border-neutral-200 bg-white py-1.5 text-xs font-semibold text-neutral-700 transition hover:bg-neutral-100"
                      title="Editar stock y precio"
                    >
                      <Tag className="h-3.5 w-3.5" />
                      Stock / $
                    </button>
                    <button
                      onClick={() => openEditModal(p)}
                      className="inline-flex items-center justify-center rounded-lg border border-neutral-200 bg-white p-1.5 text-neutral-600 transition hover:bg-neutral-100"
                      title="Editar"
                    >
                      <Pencil className="h-3.5 w-3.5" />
                    </button>
                    <button
                      onClick={() => handleDeletePlant(p)}
                      className="inline-flex items-center justify-center rounded-lg border border-neutral-200 bg-white p-1.5 text-neutral-400 transition hover:border-red-200 hover:bg-red-50 hover:text-red-600"
                      title="Eliminar"
                    >
                      <Trash2 className="h-3.5 w-3.5" />
                    </button>
                  </div>
                </article>
              );
            })}
          </div>
        )}
      </main>

      {/* Modal QR */}
      {qrPlant && (() => {
        const plantInstances = nursery.proper_names_enabled
          ? instances.filter((inst) => inst.plant_id === qrPlant.id)
          : [];
        const activeToken =
          selectedQrToken && plantInstances.some((i) => i.qr_token === selectedQrToken)
            ? selectedQrToken
            : null;
        const qrUrl = getPublicPlantUrl(qrPlant.short_code, activeToken || undefined);

        return (
          <div
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm"
            onClick={() => {
              setQrPlant(null);
              setSelectedQrToken(null);
            }}
          >
            <div
              className="max-h-[90vh] w-full max-w-sm overflow-y-auto rounded-3xl bg-white p-6 text-center shadow-xl"
              onClick={(e) => e.stopPropagation()}
            >
              <div className="mb-3 flex items-center justify-between">
                <span className="text-xs font-bold tracking-widest text-[#2E7D32]">
                  {nursery.name.toUpperCase()}
                </span>
                <button
                  onClick={() => {
                    setQrPlant(null);
                    setSelectedQrToken(null);
                  }}
                  className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>
              <div className="mx-auto mb-4 flex w-full max-w-[216px] items-center justify-center rounded-2xl border border-neutral-200 bg-white p-3">
                <QrSvg value={qrUrl} size={190} />
              </div>
              <h3 className="text-lg font-bold text-neutral-900">{qrPlant.name}</h3>
              <p className="text-xs italic text-neutral-500">
                {qrPlant.scientific_name}
              </p>

              {plantInstances.length > 0 && (
                <div className="mt-3 rounded-xl border border-neutral-200 bg-neutral-50 p-2.5 text-left">
                  <div className="mb-1.5 text-[11px] font-semibold text-neutral-600">
                    Modo del QR ({plantInstances.length} muestra{plantInstances.length === 1 ? '' : 's'}):
                  </div>
                  <div className="flex max-h-28 flex-wrap gap-1.5 overflow-y-auto pr-1">
                    <button
                      type="button"
                      onClick={() => setSelectedQrToken(null)}
                      className={`rounded-lg px-2 py-1 text-[11px] font-semibold ${
                        !activeToken
                          ? 'bg-[#2E7D32] text-white'
                          : 'bg-white text-neutral-700 border border-neutral-200'
                      }`}
                    >
                      Estándar
                    </button>
                    {plantInstances.map((inst, idx) => (
                      <button
                        key={inst.id}
                        type="button"
                        onClick={() => setSelectedQrToken(inst.qr_token)}
                        className={`rounded-lg px-2 py-1 text-[11px] font-semibold ${
                          activeToken === inst.qr_token
                            ? 'bg-[#2E7D32] text-white'
                            : 'bg-white text-neutral-700 border border-neutral-200'
                        }`}
                      >
                        {inst.display_name || inst.plant_names?.name || `Muestra #${idx + 1}`}
                      </button>
                    ))}
                  </div>
                </div>
              )}

              <p className="mt-3 break-all rounded-lg bg-neutral-100 px-3 py-1.5 text-xs text-neutral-600">
                {qrUrl}
              </p>
              <div className="mt-4 flex gap-2">
                <Link
                  href={activeToken ? `/q/${qrPlant.short_code}?i=${activeToken}` : `/q/${qrPlant.short_code}`}
                  target="_blank"
                  className="flex-1 rounded-xl bg-[#2E7D32] py-2 text-xs font-semibold text-white hover:bg-[#256628]"
                >
                  Abrir Ficha
                </Link>
                <button
                  onClick={() => {
                    if (activeToken) {
                      const activeInst = plantInstances.find(
                        (i) => i.qr_token === activeToken
                      );
                      const label =
                        activeInst?.display_name ||
                        activeInst?.plant_names?.name ||
                        activeToken;
                      setReprintTarget({
                        plant: qrPlant,
                        qrToken: activeToken,
                        label,
                      });
                    } else {
                      setReprintTarget(null);
                      setSelectedIds([qrPlant.id]);
                    }
                    setQrPlant(null);
                    setSelectedQrToken(null);
                    setShowPrintModal(true);
                  }}
                  className="flex-1 rounded-xl border border-neutral-200 py-2 text-xs font-semibold text-neutral-700 hover:bg-neutral-50"
                >
                  {activeToken ? 'Reimprimir PDF' : 'Imprimir PDF'}
                </button>
              </div>
            </div>
          </div>
        );
      })()}

      {/* Modal Opciones de Impresión PDF */}
      {showPrintModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm">
          <div className="max-h-[90vh] w-full max-w-md overflow-y-auto rounded-3xl bg-white p-6 shadow-xl">
            <div className="mb-4 flex items-center justify-between">
              <h2 className="text-lg font-bold text-neutral-900">
                {reprintTarget ? 'Reimprimir Etiqueta PDF' : 'Imprimir Etiquetas PDF'}
              </h2>
              <button
                onClick={() => {
                  setShowPrintModal(false);
                  setReprintTarget(null);
                }}
                className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="space-y-4">
              {reprintTarget && (
                <div className="rounded-xl border border-[#2E7D32]/20 bg-[#E8F5E9]/70 px-3.5 py-2.5 text-xs text-[#1B5E20]">
                  Reimprimiendo QR existente de{' '}
                  <strong>{reprintTarget.plant.name}</strong> (
                  <strong>{reprintTarget.label}</strong>). Mantiene su nombre,
                  historia y escaneos.
                </div>
              )}

              <div>
                <label className="mb-2 block text-xs font-semibold text-neutral-700">
                  Formato de etiqueta
                </label>
                <div className="grid grid-cols-2 gap-2">
                  <button
                    type="button"
                    onClick={() => setPrintLayout('3x4')}
                    className={`rounded-xl border p-2.5 text-left transition ${
                      printLayout === '3x4'
                        ? 'border-[#2E7D32] bg-[#E8F5E9]/60'
                        : 'border-neutral-200 hover:bg-neutral-50'
                    }`}
                  >
                    <div className="text-xs font-bold text-neutral-900">
                      A4 (3×4)
                    </div>
                    <div className="text-[11px] text-neutral-500">
                      12 por hoja
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => setPrintLayout('4x6')}
                    className={`rounded-xl border p-2.5 text-left transition ${
                      printLayout === '4x6'
                        ? 'border-[#2E7D32] bg-[#E8F5E9]/60'
                        : 'border-neutral-200 hover:bg-neutral-50'
                    }`}
                  >
                    <div className="text-xs font-bold text-neutral-900">
                      A4 (4×6)
                    </div>
                    <div className="text-[11px] text-neutral-500">
                      24 por hoja
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => setPrintLayout('30x40')}
                    className={`rounded-xl border p-2.5 text-left transition ${
                      printLayout === '30x40'
                        ? 'border-[#2E7D32] bg-[#E8F5E9]/60'
                        : 'border-neutral-200 hover:bg-neutral-50'
                    }`}
                  >
                    <div className="text-xs font-bold text-neutral-900">
                      A4 (30×40 mm)
                    </div>
                    <div className="text-[11px] text-neutral-500">
                      36 por hoja (porta QR)
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={() => {
                      setPrintLayout('thermal_60x40');
                      if (printMode === 'fill_page') setPrintMode('copies');
                    }}
                    className={`rounded-xl border p-2.5 text-left transition ${
                      printLayout === 'thermal_60x40'
                        ? 'border-[#2E7D32] bg-[#E8F5E9]/60'
                        : 'border-neutral-200 hover:bg-neutral-50'
                    }`}
                  >
                    <div className="text-xs font-bold text-neutral-900">
                      Térmica
                    </div>
                    <div className="text-[11px] text-neutral-500">
                      60×40mm
                    </div>
                  </button>
                </div>
              </div>

              {!reprintTarget && (
              <div>
                <label className="mb-2 block text-xs font-semibold text-neutral-700">
                  Cantidad de etiquetas
                </label>
                <div className="space-y-2">
                  <label className="flex cursor-pointer items-start gap-2.5 rounded-xl border border-neutral-200 p-3 hover:bg-neutral-50">
                    <input
                      type="radio"
                      name="printMode"
                      checked={printMode === 'fill_page'}
                      onChange={() => setPrintMode('fill_page')}
                      className="mt-0.5 accent-[#2E7D32]"
                    />
                    <div>
                      <div className="text-xs font-bold text-neutral-900">
                        Hoja llena (sin desperdicio)
                      </div>
                      <div className="text-[11px] text-neutral-500">
                        Repite las {selectedIds.length} planta(s) hasta completar toda la hoja A4.
                      </div>
                    </div>
                  </label>

                  <label className="flex cursor-pointer items-start gap-2.5 rounded-xl border border-neutral-200 p-3 hover:bg-neutral-50">
                    <input
                      type="radio"
                      name="printMode"
                      checked={printMode === 'copies'}
                      onChange={() => setPrintMode('copies')}
                      className="mt-0.5 accent-[#2E7D32]"
                    />
                    <div className="flex-1">
                      <div className="text-xs font-bold text-neutral-900">
                        Cantidad fija por planta
                      </div>
                      {printMode === 'copies' && (
                        <div className="mt-2 flex flex-wrap items-center gap-1.5">
                          {[4, 6, 12, 24, 36].map((n) => (
                            <button
                              key={n}
                              type="button"
                              onClick={() => setCopiesPerPlant(n)}
                              className={`rounded-lg px-2.5 py-1 text-xs font-semibold ${
                                copiesPerPlant === n
                                  ? 'bg-[#2E7D32] text-white'
                                  : 'bg-neutral-100 text-neutral-700'
                              }`}
                            >
                              {n}
                            </button>
                          ))}
                          <input
                            type="number"
                            min={1}
                            max={120}
                            value={copiesPerPlant}
                            onChange={(e) =>
                              setCopiesPerPlant(Math.max(1, Number(e.target.value) || 1))
                            }
                            className="w-24 rounded-lg border border-neutral-200 px-2.5 py-1 text-center text-sm font-semibold text-neutral-900 outline-none focus:border-[#2E7D32]"
                          />
                        </div>
                      )}
                    </div>
                  </label>

                  <label className="flex cursor-pointer items-start gap-2.5 rounded-xl border border-neutral-200 p-3 hover:bg-neutral-50">
                    <input
                      type="radio"
                      name="printMode"
                      checked={printMode === 'once'}
                      onChange={() => setPrintMode('once')}
                      className="mt-0.5 accent-[#2E7D32]"
                    />
                    <div>
                      <div className="text-xs font-bold text-neutral-900">
                        1 etiqueta por planta seleccionada
                      </div>
                      <div className="text-[11px] text-neutral-500">
                        Genera exactamente {selectedIds.length} etiqueta(s).
                      </div>
                    </div>
                  </label>
                </div>
              </div>
              )}

              <div className="rounded-xl bg-[#E8F5E9] px-3.5 py-2.5 text-xs font-semibold text-[#2E7D32]">
                {reprintTarget
                  ? `Se descargará 1 etiqueta de reposición (token: ${reprintTarget.qrToken}).`
                  : (() => {
                      const perPage =
                        printLayout === '30x40'
                          ? 36
                          : printLayout === '4x6'
                          ? 24
                          : printLayout === 'thermal_60x40'
                          ? 1
                          : 12;
                      const total =
                        printMode === 'fill_page'
                          ? Math.ceil(selectedIds.length / perPage) * perPage
                          : printMode === 'copies'
                          ? selectedIds.length * copiesPerPlant
                          : selectedIds.length;
                      const pages = Math.ceil(total / perPage);
                      if (printLayout === 'thermal_60x40') {
                        return `Se descargarán ${total} etiqueta(s) individuales de 60×40mm.`;
                      }
                      return `Se descargará ${pages} hoja(s) A4 con ${total} etiqueta(s).`;
                    })()}
              </div>

              {!reprintTarget && (
                <div>
                  <label className="mb-1 block text-[11px] font-semibold text-neutral-600">
                    Nota para Manager (opcional, si pedís impresión)
                  </label>
                  <input
                    type="text"
                    value={printNote}
                    onChange={(e) => setPrintNote(e.target.value)}
                    placeholder="Ej: Para porta-QR 30x40, retiro viernes"
                    className="w-full rounded-xl border border-neutral-200 px-3 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
                  />
                </div>
              )}
            </div>

            <div className="mt-5 flex flex-wrap justify-end gap-2">
              <button
                type="button"
                onClick={() => {
                  setShowPrintModal(false);
                  setReprintTarget(null);
                }}
                className="rounded-xl border border-neutral-200 px-4 py-2 text-sm font-semibold"
              >
                Cancelar
              </button>
              {!reprintTarget && (
                <button
                  type="button"
                  disabled={printingPdf || requestingPrint}
                  onClick={handleRequestPrintToManager}
                  className="inline-flex items-center gap-1.5 rounded-xl border border-[#2E7D32] bg-white px-3.5 py-2 text-sm font-semibold text-[#2E7D32] hover:bg-[#E8F5E9] disabled:opacity-60"
                >
                  {requestingPrint ? 'Enviando...' : 'Solicitar a Manager'}
                </button>
              )}
              <button
                type="button"
                disabled={printingPdf || requestingPrint}
                onClick={handleDownloadPdf}
                className="inline-flex items-center gap-1.5 rounded-xl bg-[#2E7D32] px-4 py-2 text-sm font-semibold text-white hover:bg-[#256628] disabled:opacity-60"
              >
                <Printer className="h-4 w-4" />
                {printingPdf ? 'Generando...' : 'Descargar PDF'}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Confirmación Solicitud a Manager */}
      {printRequestFeedback && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm"
          onClick={() => setPrintRequestFeedback(null)}
        >
          <div
            className="w-full max-w-sm rounded-3xl bg-white p-6 text-center shadow-xl"
            onClick={(e) => e.stopPropagation()}
          >
            <div
              className={`mx-auto mb-3 grid h-12 w-12 place-items-center rounded-2xl ${
                printRequestFeedback.type === 'success'
                  ? 'bg-[#E8F5E9] text-[#2E7D32]'
                  : 'bg-red-50 text-red-600'
              }`}
            >
              {printRequestFeedback.type === 'success' ? (
                <CheckCircle2 className="h-6 w-6" />
              ) : (
                <X className="h-6 w-6" />
              )}
            </div>
            <h3 className="text-base font-bold text-neutral-900">
              {printRequestFeedback.title}
            </h3>
            <p className="mt-1.5 text-xs leading-relaxed text-neutral-600">
              {printRequestFeedback.message}
            </p>
            <button
              type="button"
              onClick={() => setPrintRequestFeedback(null)}
              className="mt-5 w-full rounded-xl bg-[#2E7D32] py-2.5 text-sm font-semibold text-white hover:bg-[#256628]"
            >
              Aceptar
            </button>
          </div>
        </div>
      )}

      {/* Modal Importar Catálogo */}
      {showCatalogModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm">
          <div className="flex max-h-[85vh] w-full max-w-2xl flex-col rounded-3xl bg-white p-6 shadow-xl">
            <div className="mb-3 flex items-center justify-between">
              <div>
                <h2 className="text-lg font-bold">Importar desde Catálogo</h2>
                <p className="text-xs text-neutral-500">
                  {masterSpecies.length} especies disponibles para importar en 1 clic
                </p>
              </div>
              <button
                onClick={() => setShowCatalogModal(false)}
                className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="mb-3 space-y-2">
              <div className="relative">
                <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-neutral-400" />
                <input
                  type="text"
                  value={catalogQuery}
                  onChange={(e) => setCatalogQuery(e.target.value)}
                  placeholder="Buscar especie (ej. Ceibo, Limonero, Lavanda, Potus)..."
                  className="w-full rounded-xl border border-neutral-200 bg-neutral-50 py-2 pl-9 pr-3 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
                />
              </div>
              <div className="flex flex-wrap gap-1.5">
                {categories.map((c) => (
                  <button
                    key={c}
                    type="button"
                    onClick={() => setCatalogCategory(c)}
                    className={`rounded-full px-2.5 py-1 text-[11px] font-semibold transition ${
                      catalogCategory === c
                        ? 'bg-[#2E7D32] text-white'
                        : 'bg-neutral-100 text-neutral-600 hover:bg-neutral-200'
                    }`}
                  >
                    {c}
                  </button>
                ))}
              </div>
            </div>

            <div className="flex-1 space-y-2 overflow-y-auto pr-1">
              {(() => {
                const matches = masterSpecies.filter((s) => {
                  const okCat = catalogCategory === 'Todas' || s.category === catalogCategory;
                  const okTxt = matchesPlantQuery(catalogQuery, [
                    s.name,
                    s.scientific_name,
                    s.common_names,
                    s.description,
                  ]);
                  return okCat && okTxt;
                });

                if (matches.length === 0) {
                  return (
                    <div className="py-8 text-center text-xs text-neutral-500">
                      No se encontraron especies con ese filtro.
                    </div>
                  );
                }

                const visible = matches.slice(0, catalogLimit);

                return (
                  <>
                    {visible.map((spec) => {
                      const alreadyImported = isSpecImported(spec);
                      const isChecked = !alreadyImported && selectedCatalogIds.includes(spec.id);
                      return (
                        <div
                          key={spec.id}
                          className={`flex items-center justify-between gap-3 rounded-2xl border p-3 transition ${
                            alreadyImported
                              ? 'border-neutral-200 bg-neutral-50/80 opacity-75'
                              : isChecked
                              ? 'border-[#2E7D32] bg-[#E8F5E9]/35'
                              : 'border-neutral-200'
                          }`}
                        >
                          <label
                            className={`flex min-w-0 flex-1 items-center gap-3 ${
                              alreadyImported ? 'cursor-default' : 'cursor-pointer'
                            }`}
                          >
                            <input
                              type="checkbox"
                              checked={isChecked}
                              disabled={alreadyImported}
                              onChange={() => toggleCatalogSelect(spec.id)}
                              className="h-4 w-4 shrink-0 accent-[#2E7D32] disabled:cursor-not-allowed disabled:opacity-40"
                            />
                            {spec.default_image_url && (
                              // eslint-disable-next-line @next/next/no-img-element
                              <img
                                src={spec.default_image_url}
                                alt={spec.name}
                                loading="lazy"
                                className="h-16 w-16 shrink-0 rounded-xl bg-[#E8F5E9] object-cover shadow-sm sm:h-20 sm:w-20"
                              />
                            )}
                            <div className="min-w-0">
                              <div className="truncate text-sm font-bold text-neutral-900">
                                {spec.name}
                              </div>
                              <div className="truncate text-xs italic text-neutral-500">
                                {spec.scientific_name} · {spec.category}
                              </div>
                              {spec.common_names && (
                                <div className="truncate text-[11px] text-neutral-500">
                                  También: {spec.common_names}
                                </div>
                              )}
                            </div>
                          </label>
                          <button
                            disabled={saving || alreadyImported}
                            onClick={() => handleImportSpecies(spec)}
                            className={`shrink-0 rounded-lg px-3 py-1.5 text-xs font-semibold transition ${
                              alreadyImported
                                ? 'cursor-not-allowed bg-neutral-200/80 text-neutral-500'
                                : 'bg-[#E8F5E9] text-[#2E7D32] hover:bg-[#d8eedb] disabled:opacity-50'
                            }`}
                          >
                            {alreadyImported ? 'Ya importada' : 'Importar'}
                          </button>
                        </div>
                      );
                    })}
                    {matches.length > visible.length && (
                      <div className="flex items-center justify-center gap-2 pt-2">
                        <button
                          type="button"
                          onClick={() => setCatalogLimit((prev) => prev + 100)}
                          className="rounded-xl border border-neutral-200 bg-white px-4 py-2 text-xs font-semibold text-neutral-700 hover:bg-neutral-50"
                        >
                          Mostrar 100 más ({visible.length} de {matches.length})
                        </button>
                        <button
                          type="button"
                          onClick={() => setCatalogLimit(matches.length)}
                          className="rounded-xl bg-[#E8F5E9] px-4 py-2 text-xs font-semibold text-[#2E7D32] hover:bg-[#d8eedb]"
                        >
                          Ver todas ({matches.length})
                        </button>
                      </div>
                    )}
                  </>
                );
              })()}
            </div>

            {selectedCatalogIds.length > 0 && (
              <div className="mt-3 flex flex-wrap items-center justify-between gap-2 border-t border-neutral-200 pt-3">
                <button
                  type="button"
                  onClick={() => setSelectedCatalogIds([])}
                  className="text-xs font-semibold text-neutral-500 hover:text-neutral-800"
                >
                  Limpiar selección ({selectedCatalogIds.length})
                </button>
                <button
                  type="button"
                  disabled={saving}
                  onClick={handleImportSelected}
                  className="rounded-xl bg-[#2E7D32] px-4 py-2 text-xs font-semibold text-white shadow-sm transition hover:bg-[#256628] disabled:opacity-50"
                >
                  {saving
                    ? 'Importando...'
                    : `Importar seleccionadas (${selectedCatalogIds.length})`}
                </button>
              </div>
            )}
          </div>
        </div>
      )}

      {/* Modal Nueva / Editar Planta */}
      {showPlantModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm">
          <div className="max-h-[90vh] w-full max-w-2xl overflow-y-auto rounded-3xl bg-white p-6 shadow-xl">
            <div className="mb-4 flex items-center justify-between">
              <h2 className="text-lg font-bold">
                {editingPlantId ? 'Editar Planta' : 'Nueva Planta'}
              </h2>
              <button
                onClick={() => setShowPlantModal(false)}
                className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <form onSubmit={handleSavePlant} className="space-y-3.5">
              <div className="grid gap-3 sm:grid-cols-2">
                <div>
                  <label className="mb-1 block text-xs font-semibold">
                    Nombre común *
                  </label>
                  <input
                    required
                    value={form.name}
                    onChange={(e) => setForm({ ...form, name: e.target.value })}
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  />
                </div>
                <div>
                  <label className="mb-1 block text-xs font-semibold">
                    Nombre científico *
                  </label>
                  <input
                    required
                    value={form.scientific_name}
                    onChange={(e) =>
                      setForm({ ...form, scientific_name: e.target.value })
                    }
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  />
                </div>
              </div>

              <div>
                <label className="mb-1 block text-xs font-semibold">
                  Otros nombres comunes / coloquiales
                </label>
                <input
                  value={form.common_names}
                  onChange={(e) =>
                    setForm({ ...form, common_names: e.target.value })
                  }
                  placeholder="Ej: Nopal, Tuna, Chumbera (separados por coma)"
                  className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                />
              </div>

              <div className="grid gap-3 sm:grid-cols-2">
                <div>
                  <label className="mb-1 block text-xs font-semibold">
                    Categoría
                  </label>
                  <select
                    value={form.category}
                    onChange={(e) =>
                      setForm({
                        ...form,
                        category: e.target.value as PlantCategory,
                      })
                    }
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  >
                    <option value="Interior">Interior</option>
                    <option value="Cactus">Cactus</option>
                    <option value="Suculentas">Suculentas</option>
                    <option value="Árboles y Arbustos">Árboles y Arbustos</option>
                    <option value="Frutales">Frutales</option>
                    <option value="Aromáticas">Aromáticas</option>
                    <option value="Nativas Argentinas">Nativas Argentinas</option>
                    <option value="Trepadoras y Cubresuelos">Trepadoras y Cubresuelos</option>
                    <option value="Acuáticas">Acuáticas</option>
                    <option value="Exterior">Exterior (General)</option>
                  </select>
                </div>
                <div>
                  <label className="mb-1 block text-xs font-semibold">
                    Dificultad
                  </label>
                  <select
                    value={form.difficulty}
                    onChange={(e) =>
                      setForm({
                        ...form,
                        difficulty: e.target.value as PlantDifficulty,
                      })
                    }
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  >
                    <option value="Fácil">Fácil</option>
                    <option value="Intermedia">Intermedia</option>
                    <option value="Avanzada">Avanzada</option>
                  </select>
                </div>
              </div>

              <div className="grid gap-3 sm:grid-cols-2">
                <div>
                  <label className="mb-1 block text-xs font-semibold">Luz *</label>
                  <input
                    required
                    value={form.light}
                    onChange={(e) => setForm({ ...form, light: e.target.value })}
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  />
                </div>
                <div>
                  <label className="mb-1 block text-xs font-semibold">Riego *</label>
                  <input
                    required
                    value={form.water}
                    onChange={(e) => setForm({ ...form, water: e.target.value })}
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  />
                </div>
              </div>

              <div className="grid gap-3 sm:grid-cols-2">
                <div>
                  <label className="mb-1 block text-xs font-semibold">
                    Ubicación
                  </label>
                  <input
                    value={form.location}
                    onChange={(e) =>
                      setForm({ ...form, location: e.target.value })
                    }
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  />
                </div>
                <div>
                  <label className="mb-1 block text-xs font-semibold">
                    Sustrato
                  </label>
                  <input
                    value={form.substrate}
                    onChange={(e) =>
                      setForm({ ...form, substrate: e.target.value })
                    }
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                  />
                </div>
              </div>

              <div className="space-y-2">
                <div className="flex items-center justify-between gap-2">
                  <label className="block text-xs font-semibold">
                    Fotos de la planta (hasta 6 vistas — arrastrá o usá las flechas para ordenar)
                  </label>
                </div>
                <div className="space-y-2">
                  {PHOTO_SLOTS.map((slot, idx) => {
                    const url = form[slot.key].trim();
                    const isDragTarget = dragOverPhotoIdx === idx && dragPhotoIdx !== idx;
                    return (
                      <div
                        key={slot.key}
                        data-photo-slot-idx={idx}
                        draggable
                        onDragStart={(e) => {
                          const targetEl = e.target as HTMLElement | null;
                          if (targetEl?.closest('input, button, label')) {
                            e.preventDefault();
                            return;
                          }
                          e.dataTransfer.effectAllowed = 'move';
                          e.dataTransfer.setData('text/plain', String(idx));
                          setDragPhotoIdx(idx);
                          setDragOverPhotoIdx(idx);
                        }}
                        onDragEnter={(e) => {
                          e.preventDefault();
                          if (dragOverPhotoIdx !== idx) setDragOverPhotoIdx(idx);
                        }}
                        onDragOver={(e) => {
                          e.preventDefault();
                          e.dataTransfer.dropEffect = 'move';
                          if (dragOverPhotoIdx !== idx) setDragOverPhotoIdx(idx);
                        }}
                        onDrop={(e) => {
                          e.preventDefault();
                          const rawIdx = e.dataTransfer.getData('text/plain');
                          const parsedIdx = rawIdx !== '' ? Number(rawIdx) : NaN;
                          const fromIdx =
                            dragPhotoIdx !== null
                              ? dragPhotoIdx
                              : !Number.isNaN(parsedIdx)
                                ? parsedIdx
                                : null;
                          if (fromIdx !== null) {
                            movePhotoSlot(fromIdx, idx);
                          }
                          setDragPhotoIdx(null);
                          setDragOverPhotoIdx(null);
                        }}
                        onDragEnd={() => {
                          setDragPhotoIdx(null);
                          setDragOverPhotoIdx(null);
                        }}
                        className={`flex flex-wrap items-center gap-2 rounded-xl border p-2 transition ${
                          isDragTarget
                            ? 'border-emerald-500 bg-emerald-50/70'
                            : dragPhotoIdx === idx
                              ? 'border-emerald-300 bg-emerald-50/40 opacity-75'
                              : 'border-neutral-200 bg-neutral-50/60'
                        }`}
                      >
                        <span
                          data-drag-handle
                          onTouchStart={() => {
                            setDragPhotoIdx(idx);
                            setDragOverPhotoIdx(idx);
                          }}
                          onTouchMove={(e) => {
                            const touch = e.touches[0];
                            if (!touch) return;
                            const el = document.elementFromPoint(
                              touch.clientX,
                              touch.clientY
                            );
                            const row = el?.closest('[data-photo-slot-idx]');
                            const overAttr = row?.getAttribute('data-photo-slot-idx');
                            if (overAttr !== null && overAttr !== undefined) {
                              const overIdx = Number(overAttr);
                              if (!Number.isNaN(overIdx) && overIdx !== dragOverPhotoIdx) {
                                setDragOverPhotoIdx(overIdx);
                              }
                            }
                          }}
                          onTouchEnd={() => {
                            if (
                              dragPhotoIdx !== null &&
                              dragOverPhotoIdx !== null &&
                              dragPhotoIdx !== dragOverPhotoIdx
                            ) {
                              movePhotoSlot(dragPhotoIdx, dragOverPhotoIdx);
                            }
                            setDragPhotoIdx(null);
                            setDragOverPhotoIdx(null);
                          }}
                          className="cursor-grab touch-none rounded p-1 text-neutral-400 hover:text-neutral-600 active:cursor-grabbing"
                          title="Arrastrar para reordenar"
                          aria-label={`Arrastrar ${slot.label} para reordenar`}
                        >
                          <GripVertical className="h-4 w-4" />
                        </span>

                        <div className="relative h-24 w-24 shrink-0 overflow-hidden rounded-xl border border-neutral-200 bg-white sm:h-28 sm:w-28">
                          {url ? (
                            // eslint-disable-next-line @next/next/no-img-element
                            <img
                              src={url}
                              alt={`${slot.label}`}
                              draggable={false}
                              className="h-full w-full select-none object-cover"
                            />
                          ) : (
                            <div className="flex h-full w-full items-center justify-center text-xs font-bold text-neutral-400">
                              {idx + 1}
                            </div>
                          )}
                          {idx === 0 && (
                            <span className="absolute inset-x-0 bottom-0 bg-emerald-700/90 py-0.5 text-center text-[10px] font-bold text-white">
                              Portada
                            </span>
                          )}
                        </div>

                        <input
                          type="text"
                          value={form[slot.key]}
                          onChange={(e) =>
                            setForm((prev) => ({
                              ...prev,
                              [slot.key]: e.target.value,
                            }))
                          }
                          placeholder={slot.placeholder}
                          className="min-w-[140px] flex-1 rounded-xl border border-neutral-200 bg-white px-3 py-2 text-xs"
                        />

                        <div className="flex items-center gap-1">
                          <button
                            type="button"
                            disabled={idx === 0}
                            onClick={() => movePhotoSlot(idx, idx - 1)}
                            title="Subir orden"
                            aria-label={`Subir ${slot.label}`}
                            className="inline-flex h-8 w-8 items-center justify-center rounded-lg border border-neutral-200 bg-white text-neutral-600 hover:bg-neutral-100 disabled:cursor-not-allowed disabled:opacity-35"
                          >
                            <ArrowUp className="h-3.5 w-3.5" />
                          </button>
                          <button
                            type="button"
                            disabled={idx === PHOTO_SLOTS.length - 1}
                            onClick={() => movePhotoSlot(idx, idx + 1)}
                            title="Bajar orden"
                            aria-label={`Bajar ${slot.label}`}
                            className="inline-flex h-8 w-8 items-center justify-center rounded-lg border border-neutral-200 bg-white text-neutral-600 hover:bg-neutral-100 disabled:cursor-not-allowed disabled:opacity-35"
                          >
                            <ArrowDown className="h-3.5 w-3.5" />
                          </button>
                          {idx === 0 && url && (
                            <span
                              title="Foto principal / portada de la ficha"
                              className="inline-flex h-8 items-center gap-1 rounded-lg border border-emerald-200 bg-emerald-50 px-2 text-[11px] font-bold text-emerald-700"
                            >
                              <Star className="h-3 w-3 fill-emerald-600 text-emerald-600" />
                              Portada
                            </span>
                          )}
                          {idx > 0 && url && (
                            <button
                              type="button"
                              onClick={() => movePhotoSlot(idx, 0)}
                              title="Usar como portada"
                              aria-label={`Usar ${slot.label} como portada`}
                              className="inline-flex h-8 items-center gap-1 rounded-lg border border-amber-200 bg-amber-50 px-2 text-[11px] font-semibold text-amber-700 hover:bg-amber-100"
                            >
                              <Star className="h-3.5 w-3.5" />
                              <span className="hidden sm:inline">Portada</span>
                            </button>
                          )}
                          {url && (
                            <button
                              type="button"
                              onClick={() =>
                                setForm((prev) => ({ ...prev, [slot.key]: '' }))
                              }
                              title="Quitar foto"
                              aria-label={`Quitar ${slot.label}`}
                              className="inline-flex h-8 w-8 items-center justify-center rounded-lg border border-neutral-200 bg-white text-neutral-500 hover:bg-red-50 hover:text-red-600"
                            >
                              <X className="h-3.5 w-3.5" />
                            </button>
                          )}
                          <label className="inline-flex h-8 cursor-pointer items-center gap-1 rounded-lg border border-neutral-200 bg-white px-2.5 text-xs font-semibold text-neutral-700 hover:bg-neutral-50">
                            <Upload className="h-3.5 w-3.5" />
                            {uploadingImg ? '...' : 'Subir'}
                            <input
                              type="file"
                              accept="image/*"
                              className="hidden"
                              onChange={(e) => handleImageUpload(e, slot.key)}
                            />
                          </label>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>

              <div>
                <label className="mb-1 block text-xs font-semibold">
                  Descripción *
                </label>
                <textarea
                  required
                  rows={3}
                  value={form.description}
                  onChange={(e) =>
                    setForm({ ...form, description: e.target.value })
                  }
                  className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-sm"
                />
              </div>

              <details className="rounded-2xl border border-neutral-200 bg-neutral-50/70 p-3">
                <summary className="cursor-pointer text-xs font-bold text-neutral-800">
                  Historia y datos interesantes (opcional — si se deja vacío usa texto automático)
                </summary>
                <div className="mt-3 space-y-2.5">
                  <div>
                    <label className="mb-1 block text-[11px] font-semibold text-neutral-600">
                      Origen e historia
                    </label>
                    <textarea
                      rows={2}
                      value={form.origin_history}
                      onChange={(e) =>
                        setForm({ ...form, origin_history: e.target.value })
                      }
                      placeholder="Ej. Originaria de selvas tropicales de América Central..."
                      className="w-full rounded-xl border border-neutral-200 bg-white px-3 py-1.5 text-xs"
                    />
                  </div>
                  <div>
                    <label className="mb-1 block text-[11px] font-semibold text-neutral-600">
                      Datos botánicos
                    </label>
                    <textarea
                      rows={2}
                      value={form.botanical_fact}
                      onChange={(e) =>
                        setForm({ ...form, botanical_fact: e.target.value })
                      }
                      placeholder="Ej. Sus hojas desarrollan fenestraciones para resistir vientos y dejar pasar luz..."
                      className="w-full rounded-xl border border-neutral-200 bg-white px-3 py-1.5 text-xs"
                    />
                  </div>
                  <div>
                    <label className="mb-1 block text-[11px] font-semibold text-neutral-600">
                      Curiosidades y referencias
                    </label>
                    <textarea
                      rows={2}
                      value={form.curiosities}
                      onChange={(e) =>
                        setForm({ ...form, curiosities: e.target.value })
                      }
                      placeholder="Ej. Muy utilizada en arquitectura interior desde los años 70..."
                      className="w-full rounded-xl border border-neutral-200 bg-white px-3 py-1.5 text-xs"
                    />
                  </div>
                </div>
              </details>

              {editingPlantId && (
                <label className="flex items-center gap-2 text-xs font-semibold text-neutral-700">
                  <input
                    type="checkbox"
                    checked={form.qr_active}
                    onChange={(e) =>
                      setForm({ ...form, qr_active: e.target.checked })
                    }
                    className="h-4 w-4 accent-[#2E7D32]"
                  />
                  QR Activo (ficha visible al público)
                </label>
              )}

              {isAdmin &&
                form.scientific_name.trim() &&
                masterSpecies.some(
                  (m) =>
                    m.scientific_name.trim().toLowerCase() ===
                    form.scientific_name.trim().toLowerCase()
                ) && (
                  <label className="flex items-center gap-2 rounded-xl border border-emerald-200 bg-emerald-50/70 px-3 py-2 text-xs font-semibold text-emerald-900">
                    <input
                      type="checkbox"
                      checked={syncMasterPhotos}
                      onChange={(e) => setSyncMasterPhotos(e.target.checked)}
                      className="h-4 w-4 accent-[#2E7D32]"
                    />
                    Aplicar también esta portada y orden de fotos en la Biblioteca global
                  </label>
                )}

              <div className="flex justify-end gap-2 pt-2">
                <button
                  type="button"
                  onClick={() => setShowPlantModal(false)}
                  className="rounded-xl border border-neutral-200 px-4 py-2 text-sm font-semibold"
                >
                  Cancelar
                </button>
                <button
                  type="submit"
                  disabled={saving || uploadingImg}
                  className="rounded-xl bg-[#2E7D32] px-4 py-2 text-sm font-semibold text-white hover:bg-[#256628] disabled:opacity-60"
                >
                  {saving
                    ? 'Guardando...'
                    : editingPlantId
                    ? 'Guardar Cambios'
                    : 'Guardar y Generar QR'}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal rápido Stock y Precio */}
      {stockPricePlant && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm"
          onClick={() => setStockPricePlant(null)}
        >
          <div
            className="w-full max-w-sm rounded-3xl bg-white p-6 shadow-xl"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="mb-4 flex items-start justify-between gap-3">
              <div>
                <h2 className="text-lg font-bold text-neutral-900">Stock y Precio</h2>
                <p className="text-xs text-neutral-500">{stockPricePlant.name}</p>
              </div>
              <button
                type="button"
                onClick={() => setStockPricePlant(null)}
                className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <form onSubmit={handleSaveStockPrice} className="space-y-4">
              <div>
                <label className="mb-1.5 block text-xs font-semibold text-neutral-700">
                  Stock disponible
                </label>
                <div className="flex items-center gap-2">
                  <button
                    type="button"
                    onClick={() => {
                      const current = Number.parseInt(stockInput || '0', 10) || 0;
                      setStockInput(String(Math.max(0, current - 1)));
                    }}
                    className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl border border-neutral-200 bg-neutral-50 text-base font-bold text-neutral-700 hover:bg-neutral-100"
                  >
                    −
                  </button>
                  <input
                    type="number"
                    min={0}
                    step={1}
                    required
                    value={stockInput}
                    onChange={(e) => setStockInput(e.target.value)}
                    className="w-full rounded-xl border border-neutral-200 px-3 py-2 text-center text-sm font-bold text-neutral-900 outline-none focus:border-[#2E7D32]"
                  />
                  <button
                    type="button"
                    onClick={() => {
                      const current = Number.parseInt(stockInput || '0', 10) || 0;
                      setStockInput(String(current + 1));
                    }}
                    className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl border border-neutral-200 bg-neutral-50 text-base font-bold text-neutral-700 hover:bg-neutral-100"
                  >
                    +
                  </button>
                </div>
              </div>

              <div>
                <label className="mb-1.5 block text-xs font-semibold text-neutral-700">
                  Precio (opcional)
                </label>
                <div className="relative">
                  <span className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-sm font-semibold text-neutral-400">
                    $
                  </span>
                  <input
                    type="number"
                    min={0}
                    step="0.01"
                    placeholder="Ej: 8500"
                    value={priceInput}
                    onChange={(e) => setPriceInput(e.target.value)}
                    className="w-full rounded-xl border border-neutral-200 py-2 pl-7 pr-3 text-sm font-semibold text-neutral-900 outline-none focus:border-[#2E7D32]"
                  />
                </div>
              </div>

              <div className="flex justify-end gap-2 pt-2">
                <button
                  type="button"
                  onClick={() => setStockPricePlant(null)}
                  className="rounded-xl border border-neutral-200 px-4 py-2 text-sm font-semibold text-neutral-700"
                >
                  Cancelar
                </button>
                <button
                  type="submit"
                  disabled={savingStockPrice}
                  className="rounded-xl bg-[#2E7D32] px-4 py-2 text-sm font-semibold text-white hover:bg-[#256628] disabled:opacity-60"
                >
                  {savingStockPrice ? 'Guardando...' : 'Guardar'}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
