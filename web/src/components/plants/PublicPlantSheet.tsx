'use client';

import { useEffect, useRef, useState } from 'react';
import {
  ChevronLeft,
  ChevronRight,
  ChevronDown,
  Sun,
  Droplets,
  Home,
  Sprout,
  PawPrint,
  Snowflake,
  Ruler,
  Flower2,
  Calendar,
  Stethoscope,
  HelpCircle,
  Scissors,
  FlaskConical,
  Users,
  MessageCircle,
  Info,
  X,
  BookOpen,
} from 'lucide-react';
import { getEffectiveCareDetails } from '@/lib/care-defaults';
import type { Nursery, Plant } from '@/types/database';

interface PublicPlantSheetProps {
  plant: Plant;
  nursery: Pick<Nursery, 'id' | 'name' | 'whatsapp_phone' | 'brand_color' | 'logo_url'>;
  properName?: string | null;
  properNamePrefix?: string | null;
  properNameStory?: string | null;
}

export function PublicPlantSheet({
  plant,
  nursery,
  properName,
  properNamePrefix,
  properNameStory,
}: PublicPlantSheetProps) {
  const seenPhotoKeys = new Set<string>();
  const photos = [plant.image_url, ...(plant.gallery_urls || [])]
    .filter((u): u is string => Boolean(u && u.trim()))
    .filter((u) => {
      const key = u.split('?')[0].trim();
      if (seenPhotoKeys.has(key)) return false;
      seenPhotoKeys.add(key);
      return true;
    })
    .slice(0, 6);

  const [activeIdx, setActiveIdx] = useState(0);
  const [dragOffset, setDragOffset] = useState(0);
  const [isDragging, setIsDragging] = useState(false);
  const dragStartX = useRef<number | null>(null);

  const [activeTab, setActiveTab] = useState<'care' | 'diagnosis' | 'faq'>('care');
  const [openDiag, setOpenDiag] = useState<string>('yellow_leaves');
  const [activeSpecKey, setActiveSpecKey] = useState<string | null>(null);
  const [showFactsModal, setShowFactsModal] = useState(false);
  const [showNameStory, setShowNameStory] = useState(false);

  const care = getEffectiveCareDetails(plant);

  const handlePointerDown = (e: React.PointerEvent<HTMLDivElement>) => {
    if (photos.length <= 1) return;
    if ((e.target as HTMLElement).closest('button')) return;
    dragStartX.current = e.clientX;
    setIsDragging(true);
    setDragOffset(0);
  };

  const handlePointerMove = (e: React.PointerEvent<HTMLDivElement>) => {
    if (!isDragging || dragStartX.current === null) return;
    setDragOffset(e.clientX - dragStartX.current);
  };

  const finishSwipe = () => {
    if (!isDragging) return;
    const threshold = 45;
    if (dragOffset < -threshold && photos.length > 1) {
      setActiveIdx((prev) => (prev + 1) % photos.length);
    } else if (dragOffset > threshold && photos.length > 1) {
      setActiveIdx((prev) => (prev - 1 + photos.length) % photos.length);
    }
    dragStartX.current = null;
    setIsDragging(false);
    setDragOffset(0);
  };

  useEffect(() => {
    fetch('/api/events', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        plant_id: plant.id,
        nursery_id: nursery.id,
        event_type: 'scan',
      }),
      keepalive: true,
    }).catch(() => {});
  }, [plant.id, nursery.id]);

  const handleWhatsAppClick = () => {
    fetch('/api/events', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        plant_id: plant.id,
        nursery_id: nursery.id,
        event_type: 'whatsapp_click',
      }),
      keepalive: true,
    }).catch(() => {});
  };

  const diffDotColor =
    plant.difficulty === 'Avanzada'
      ? '#DC2626'
      : plant.difficulty === 'Intermedia'
      ? '#D97706'
      : '#2E7D32';

  const phone = (nursery.whatsapp_phone || '').replace(/\D/g, '');
  const message = encodeURIComponent(
    `Hola ${nursery.name}! Escaneé el QR de GreenCode y quiero consultar por "${plant.name}".`
  );
  const waHref = phone
    ? `https://wa.me/${phone}?text=${message}`
    : `https://wa.me/?text=${message}`;

  const accent = nursery.brand_color || '#2E7D32';

  const specCards = [
    {
      key: 'light',
      label: 'Luz',
      value: plant.light,
      icon: Sun,
      sections: [
        {
          title: 'Exposición e intensidad recomendada',
          body: `${plant.light}. Evitá el sol directo del mediodía detrás de vidrios sin cortina si es de follaje sensible, y priorizá ambientes bien iluminados.`,
        },
        {
          title: 'Señales de falta o exceso de luz',
          body: 'Hojas pálidas, tallos alargados buscando la ventana o pérdida de variegado indican falta de luz. Bordes secos o manchas tostadas señalan exceso de radiación directa.',
        },
        {
          title: 'Rotación para crecimiento parejo',
          body: 'Girar la maceta un cuarto de vuelta cada 10 a 15 días evita que la planta se incline hacia un solo lado y mantiene la copa equilibrada.',
        },
      ],
    },
    {
      key: 'water',
      label: 'Riego',
      value: plant.water,
      icon: Droplets,
      sections: [
        {
          title: 'Cómo comprobar la humedad antes de regar',
          body: care.troubleshooting.watering_check,
        },
        {
          title: 'Técnica correcta y drenaje',
          body: 'Regá de manera uniforme hasta que el agua asome por los orificios inferiores y vaciá el plato a los 10 minutos para evitar asfixia en las raíces.',
        },
        {
          title: 'Señales de alerta y ajuste estacional',
          body: `${care.troubleshooting.yellow_leaves} En verano: ${care.calendar.summer} En invierno: ${care.calendar.winter}`,
        },
      ],
    },
    {
      key: 'size_5_years',
      label: 'Porte en 5 años',
      value: care.size_5_years,
      icon: Ruler,
      sections: [
        {
          title: 'Desarrollo proyectado y ritmo',
          body: `Alcanza ${care.size_5_years} con un ritmo de crecimiento ${care.growth_speed.toLowerCase()}.`,
        },
        {
          title: 'Maceta vs. tierra firme',
          body: `Follaje: ${care.foliage_type}. En maceta el volumen radicular regula el tamaño final; en suelo abierto desarrolla su porte completo.`,
        },
        {
          title: 'Guía de poda y formación',
          body: care.pruning,
        },
      ],
    },
    {
      key: 'flowering',
      label: 'Floración',
      value: care.flowering,
      icon: Flower2,
      sections: [
        {
          title: 'Ciclo floral y estímulo',
          body: `${care.flowering}. ${care.troubleshooting.no_flowers}`,
        },
        {
          title: 'Polinizadores y vida del jardín',
          body: care.pollinators,
        },
        {
          title: 'Limpieza post-floración',
          body: 'Retirar flores marchitas desde la base del pedúnculo evita que la planta invierta energía en semillas y favorece nuevos brotes florales.',
        },
      ],
    },
    {
      key: 'location',
      label: 'Ubicación',
      value: plant.location,
      icon: Home,
      sections: [
        {
          title: 'Microclima y tolerancia térmica',
          body: `${plant.location}. ${care.frost_resistance}. Evitá ubicarla frente a corrientes frías, estufas o salidas directas de aire acondicionado.`,
        },
        {
          title: 'Adaptación al moverla de lugar',
          body: care.faqs.can_move,
        },
        {
          title: 'Especies compatibles cerca',
          body: `Se complementa muy bien en conjunto con: ${care.compatibility.join(', ')}.`,
        },
      ],
    },
    {
      key: 'substrate',
      label: 'Sustrato',
      value: plant.substrate,
      icon: Sprout,
      sections: [
        {
          title: 'Estructura, aireación y mezcla',
          body: `${plant.substrate}. Una mezcla equilibrada retiene la humedad justa mientras deja circular oxígeno alrededor de las raíces.`,
        },
        {
          title: 'Nutrición y fertilización',
          body: care.fertilization,
        },
        {
          title: 'Trasplante y renovación',
          body: `Mantenimiento: ${care.maintenance}. Conviene renovar sustrato o pasar a una maceta apenas más grande cada 1 a 2 años en primavera.`,
        },
      ],
    },
  ];

  const activeSpec = specCards.find((s) => s.key === activeSpecKey) || null;

  const diagItems = [
    {
      id: 'yellow_leaves',
      title: '¿Por qué se están poniendo amarillas las hojas?',
      body: care.troubleshooting.yellow_leaves,
    },
    {
      id: 'watering_check',
      title: '¿La estoy regando demasiado o poco?',
      body: care.troubleshooting.watering_check,
    },
    {
      id: 'no_flowers',
      title: '¿Por qué no florece o no crece?',
      body: care.troubleshooting.no_flowers,
    },
    {
      id: 'pests',
      title: 'Puntitos blancos, cochinillas u hormigas',
      body: care.troubleshooting.pests,
    },
  ];

  return (
    <article className="w-full overflow-hidden rounded-3xl border border-neutral-200 bg-white shadow-lg lg:p-8">
      <div className="lg:grid lg:grid-cols-12 lg:items-start lg:gap-8">
        {/* Columna Izquierda: Galería + Píldoras + WhatsApp en Desktop */}
        <div className="min-w-0 lg:sticky lg:top-8 lg:col-span-5">
          <div
            className="relative h-72 w-full touch-pan-y select-none overflow-hidden bg-[#E8F5E9] sm:h-80 lg:h-[420px] lg:rounded-2xl"
            onPointerDown={handlePointerDown}
            onPointerMove={handlePointerMove}
            onPointerUp={finishSwipe}
            onPointerCancel={finishSwipe}
            onPointerLeave={finishSwipe}
          >
            {photos.length > 0 ? (
              <div
                className={`flex h-full w-full ${
                  isDragging ? '' : 'transition-transform duration-300 ease-out'
                }`}
                style={{
                  transform: `translateX(calc(-${activeIdx * 100}% + ${dragOffset}px))`,
                }}
              >
                {photos.map((url, idx) => (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img
                    key={`${url}-${idx}`}
                    src={url}
                    alt={`${plant.name} - vista ${idx + 1}`}
                    draggable={false}
                    className="h-full w-full shrink-0 object-cover"
                  />
                ))}
              </div>
            ) : (
              <div className="flex h-full w-full items-center justify-center text-sm font-medium text-[#2E7D32]">
                {plant.name}
              </div>
            )}

            <span
              className="absolute left-4 top-4 rounded-full bg-white/95 px-3 py-1 text-xs font-semibold shadow-sm backdrop-blur"
              style={{ color: accent }}
            >
              {plant.category}
            </span>

            {nursery.logo_url && (
              <div className="absolute right-4 top-4 flex items-center gap-2 rounded-full bg-white/95 px-2.5 py-1 shadow-sm backdrop-blur">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img
                  src={nursery.logo_url}
                  alt={nursery.name}
                  className="h-5 w-5 rounded-full object-cover"
                />
                <span className="text-[11px] font-bold text-neutral-800">
                  {nursery.name}
                </span>
              </div>
            )}

            {photos.length > 1 && (
              <>
                <button
                  type="button"
                  onClick={() =>
                    setActiveIdx((prev) => (prev - 1 + photos.length) % photos.length)
                  }
                  aria-label="Foto anterior"
                  className="absolute left-3 top-1/2 grid h-8 w-8 -translate-y-1/2 place-items-center rounded-full bg-white/85 text-neutral-800 shadow-sm backdrop-blur transition hover:bg-white"
                >
                  <ChevronLeft className="h-4 w-4" />
                </button>
                <button
                  type="button"
                  onClick={() => setActiveIdx((prev) => (prev + 1) % photos.length)}
                  aria-label="Siguiente foto"
                  className="absolute right-3 top-1/2 grid h-8 w-8 -translate-y-1/2 place-items-center rounded-full bg-white/85 text-neutral-800 shadow-sm backdrop-blur transition hover:bg-white"
                >
                  <ChevronRight className="h-4 w-4" />
                </button>

                <div className="absolute bottom-3 left-1/2 flex -translate-x-1/2 items-center gap-1.5 rounded-full bg-black/35 px-2.5 py-1 backdrop-blur-sm">
                  {photos.map((_, idx) => (
                    <button
                      key={idx}
                      type="button"
                      onClick={() => setActiveIdx(idx)}
                      aria-label={`Ver foto ${idx + 1}`}
                      className={`h-1.5 rounded-full transition-all ${
                        idx === activeIdx ? 'w-4 bg-white' : 'w-1.5 bg-white/60'
                      }`}
                    />
                  ))}
                </div>
              </>
            )}
          </div>

          {photos.length > 1 && (
            <div className="flex gap-2 overflow-x-auto border-b border-neutral-100 bg-neutral-50/70 px-6 py-2.5 lg:mt-3 lg:border-b-0 lg:bg-transparent lg:px-0 lg:py-0">
              {photos.map((url, idx) => (
                <button
                  key={idx}
                  type="button"
                  onClick={() => setActiveIdx(idx)}
                  className={`relative h-14 w-14 shrink-0 overflow-hidden rounded-xl border-2 transition ${
                    idx === activeIdx
                      ? 'border-[#2E7D32] shadow-sm'
                      : 'border-transparent opacity-70 hover:opacity-100'
                  }`}
                >
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  <img
                    src={url}
                    alt={`${plant.name} miniatura ${idx + 1}`}
                    className="h-full w-full object-cover"
                  />
                </button>
              ))}
            </div>
          )}

          {/* CTA WhatsApp fijo en desktop debajo de la galería */}
          <div className="mt-5 hidden lg:block">
            <a
              href={waHref}
              target="_blank"
              rel="noopener noreferrer"
              onClick={handleWhatsAppClick}
              className="flex w-full items-center justify-center gap-2 rounded-2xl bg-[#25D366] px-5 py-3.5 text-sm font-bold text-white shadow-md transition hover:bg-[#20BD5A]"
            >
              <MessageCircle className="h-4 w-4" />
              Consultar a {nursery.name} por WhatsApp
            </a>
          </div>
        </div>

        {/* Columna Derecha: Encabezado, Especificaciones, Descripción y Pestañas */}
        <div className="min-w-0 p-5 sm:p-8 lg:col-span-7 lg:p-0">
          {/* Encabezado */}
          <div className="mb-4">
            <h1 className="text-xl font-extrabold tracking-tight text-neutral-900 sm:text-2xl lg:text-[29px]">
              {plant.name}{' '}
              <span className="text-base font-medium italic text-neutral-500 sm:text-lg lg:text-xl">
                ({plant.scientific_name})
              </span>
            </h1>
            {plant.common_names && (
              <p className="mt-1 text-xs text-neutral-500 sm:text-sm">
                También conocida como:{' '}
                <span className="font-medium text-neutral-700">{plant.common_names}</span>
              </p>
            )}
            {properName && (
              <div className="mt-2.5">
                <div className="inline-flex items-start gap-1.5">
                  <p className="text-base font-medium text-neutral-700 sm:text-[19px] lg:text-[23px]">
                    {properNamePrefix || 'Me llamo'}{' '}
                    <span className="font-bold text-[#2E7D32]">{properName}</span>
                  </p>
                  {properNameStory && (
                    <button
                      type="button"
                      onClick={() => setShowNameStory((prev) => !prev)}
                      aria-expanded={showNameStory}
                      aria-label="¿Por qué se llama así?"
                      title="¿Por qué se llama así?"
                      className={`-mt-0.5 inline-flex h-5 w-5 shrink-0 items-center justify-center rounded-full border text-[11px] font-extrabold leading-none transition ${
                        showNameStory
                          ? 'border-[#2E7D32] bg-[#2E7D32] text-white'
                          : 'border-[#2E7D32]/40 bg-[#E8F5E9] text-[#2E7D32] hover:bg-[#2E7D32] hover:text-white'
                      }`}
                    >
                      !
                    </button>
                  )}
                </div>
                {properNameStory && showNameStory && (
                  <p className="mt-2 rounded-2xl border border-[#2E7D32]/20 bg-[#E8F5E9]/65 px-3.5 py-2.5 text-xs leading-relaxed text-neutral-700 sm:text-sm">
                    {properNameStory}
                  </p>
                )}
              </div>
            )}
          </div>

          {/* Píldoras rápidas de decisión */}
          <div className="mb-4 flex flex-wrap gap-2">
            <span className="inline-flex items-center gap-1.5 rounded-full border border-sky-200/80 bg-sky-50 px-3 py-1 text-[11px] font-semibold text-sky-900">
              <Snowflake className="h-3.5 w-3.5 text-sky-700" />
              {care.frost_resistance}
            </span>
            <span className="inline-flex items-center gap-1.5 rounded-full border border-sky-200/80 bg-sky-50 px-3 py-1 text-[11px] font-semibold text-sky-900">
              <PawPrint className="h-3.5 w-3.5 text-sky-700" />
              {plant.pets}
            </span>
          </div>

          {/* Segmented control: Ficha técnica | Historia y datos */}
          <div className="mb-5 grid grid-cols-2 gap-1 rounded-2xl bg-neutral-100 p-1">
            <button
              type="button"
              onClick={() => setShowFactsModal(false)}
              className={`inline-flex items-center justify-center gap-1.5 rounded-xl py-2 text-xs font-semibold transition ${
                !showFactsModal
                  ? 'bg-white text-neutral-900 shadow-sm'
                  : 'text-neutral-600 hover:text-neutral-900'
              }`}
            >
              <Sprout className="h-3.5 w-3.5 text-[#2E7D32]" />
              Ficha técnica
            </button>
            <button
              type="button"
              onClick={() => setShowFactsModal(true)}
              className={`inline-flex items-center justify-center gap-1.5 rounded-xl py-2 text-xs font-semibold transition ${
                showFactsModal
                  ? 'bg-white text-neutral-900 shadow-sm'
                  : 'text-neutral-600 hover:text-neutral-900'
              }`}
            >
              <BookOpen className="h-3.5 w-3.5 text-[#2E7D32]" />
              Historia y datos
            </button>
          </div>

          {/* Grilla 6 tarjetas esenciales (interactivas con modal de detalle) */}
          <div className="mb-6 grid grid-cols-2 gap-3 sm:grid-cols-3">
            {specCards.map((card) => {
              const Icon = card.icon;
              return (
                <button
                  key={card.key}
                  type="button"
                  onClick={() => setActiveSpecKey(card.key)}
                  className="group cursor-pointer rounded-2xl border border-[#2E7D32]/15 bg-[#E8F5E9] p-3.5 text-left transition hover:bg-[#d8eedb] hover:shadow-sm focus:outline-none focus:ring-2 focus:ring-[#2E7D32]/30"
                >
                  <div className="flex items-center justify-between gap-1.5 text-xs font-semibold text-[#2E7D32]">
                    <span className="flex items-center gap-1.5">
                      <Icon className="h-3.5 w-3.5 text-[#2E7D32]" />
                      {card.label}
                    </span>
                    <Info className="h-3.5 w-3.5 text-[#2E7D32]/60 transition group-hover:text-[#2E7D32]" />
                  </div>
                  <div className="mt-1 text-sm font-semibold text-neutral-900">
                    {card.value}
                  </div>
                </button>
              );
            })}
          </div>

          {/* Descripción */}
          <div className="mb-6">
            <div className="mb-2 flex flex-wrap items-center justify-between gap-2">
              <h2 className="text-sm font-bold text-neutral-900">
                Sobre esta especie
              </h2>
              <span className="inline-flex items-center gap-2 rounded-full border border-sky-200/80 bg-sky-50 px-3 py-1 text-xs font-semibold text-sky-900">
                <span
                  className="h-2 w-2 rounded-full"
                  style={{ backgroundColor: diffDotColor }}
                />
                Dificultad de cuidados:{' '}
                <strong className="text-sky-950">{plant.difficulty}</strong>
              </span>
            </div>
            <p className="text-sm leading-relaxed text-neutral-600">
              {plant.description}
            </p>
          </div>

          {/* Pestañas Posventa */}
          <div className="mb-6 lg:mb-0">
            <div className="mb-4 grid grid-cols-3 gap-1 rounded-2xl bg-neutral-100 p-1">
              <button
                type="button"
                onClick={() => setActiveTab('care')}
                className={`inline-flex items-center justify-center gap-1.5 rounded-xl py-2 text-xs font-semibold transition ${
                  activeTab === 'care'
                    ? 'bg-white text-neutral-900 shadow-sm'
                    : 'text-neutral-600 hover:text-neutral-900'
                }`}
              >
                <Calendar className="h-3.5 w-3.5" />
                Calendario
              </button>
              <button
                type="button"
                onClick={() => setActiveTab('diagnosis')}
                className={`inline-flex items-center justify-center gap-1.5 rounded-xl py-2 text-xs font-semibold transition ${
                  activeTab === 'diagnosis'
                    ? 'bg-white text-neutral-900 shadow-sm'
                    : 'text-neutral-600 hover:text-neutral-900'
                }`}
              >
                <Stethoscope className="h-3.5 w-3.5" />
                Diagnóstico
              </button>
              <button
                type="button"
                onClick={() => setActiveTab('faq')}
                className={`inline-flex items-center justify-center gap-1.5 rounded-xl py-2 text-xs font-semibold transition ${
                  activeTab === 'faq'
                    ? 'bg-white text-neutral-900 shadow-sm'
                    : 'text-neutral-600 hover:text-neutral-900'
                }`}
              >
                <HelpCircle className="h-3.5 w-3.5" />
                Preguntas
              </button>
            </div>

            {activeTab === 'care' && (
              <div className="space-y-4">
                <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-2">
                  <div className="rounded-2xl border border-neutral-200 p-3.5">
                    <div className="text-xs font-bold text-[#2E7D32]">Primavera</div>
                    <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                      {care.calendar.spring}
                    </p>
                  </div>
                  <div className="rounded-2xl border border-neutral-200 p-3.5">
                    <div className="text-xs font-bold text-neutral-900">Verano</div>
                    <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                      {care.calendar.summer}
                    </p>
                  </div>
                  <div className="rounded-2xl border border-neutral-200 p-3.5">
                    <div className="text-xs font-bold text-neutral-900">Otoño</div>
                    <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                      {care.calendar.autumn}
                    </p>
                  </div>
                  <div className="rounded-2xl border border-neutral-200 p-3.5">
                    <div className="text-xs font-bold text-neutral-900">Invierno</div>
                    <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                      {care.calendar.winter}
                    </p>
                  </div>
                </div>

                <div className="space-y-2.5 rounded-2xl bg-neutral-50 p-4">
                  <div className="flex items-start gap-2.5">
                    <Scissors className="mt-0.5 h-4 w-4 shrink-0 text-neutral-600" />
                    <div>
                      <div className="text-xs font-bold text-neutral-900">Poda</div>
                      <p className="text-xs text-neutral-600">{care.pruning}</p>
                    </div>
                  </div>
                  <div className="flex items-start gap-2.5">
                    <FlaskConical className="mt-0.5 h-4 w-4 shrink-0 text-neutral-600" />
                    <div>
                      <div className="text-xs font-bold text-neutral-900">
                        Fertilización
                      </div>
                      <p className="text-xs text-neutral-600">
                        {care.fertilization}
                      </p>
                    </div>
                  </div>
                  <div className="flex items-start gap-2.5">
                    <Users className="mt-0.5 h-4 w-4 shrink-0 text-neutral-600" />
                    <div>
                      <div className="text-xs font-bold text-neutral-900">
                        Combina bien con
                      </div>
                      <p className="text-xs text-neutral-600">
                        {care.compatibility.join(' · ')}
                      </p>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {activeTab === 'diagnosis' && (
              <div className="space-y-2">
                {diagItems.map((item) => {
                  const isOpen = openDiag === item.id;
                  return (
                    <div
                      key={item.id}
                      className="overflow-hidden rounded-2xl border border-neutral-200"
                    >
                      <button
                        type="button"
                        onClick={() => setOpenDiag(isOpen ? '' : item.id)}
                        className="flex w-full items-center justify-between gap-3 px-4 py-3 text-left text-xs font-bold text-neutral-900 hover:bg-neutral-50"
                      >
                        <span>{item.title}</span>
                        <ChevronDown
                          className={`h-4 w-4 shrink-0 text-neutral-400 transition-transform ${
                            isOpen ? 'rotate-180' : ''
                          }`}
                        />
                      </button>
                      {isOpen && (
                        <div className="border-t border-neutral-100 bg-neutral-50/70 px-4 py-3 text-xs leading-relaxed text-neutral-600">
                          {item.body}
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            )}

            {activeTab === 'faq' && (
              <div className="grid gap-2.5 sm:grid-cols-2">
                <div className="rounded-2xl border border-neutral-200 p-3.5">
                  <div className="text-xs font-bold text-neutral-900">
                    ¿La puedo mover de lugar?
                  </div>
                  <p className="mt-1 text-xs text-neutral-600">
                    {care.faqs.can_move}
                  </p>
                </div>
                <div className="rounded-2xl border border-neutral-200 p-3.5">
                  <div className="text-xs font-bold text-neutral-900">
                    ¿Pierde las hojas?
                  </div>
                  <p className="mt-1 text-xs text-neutral-600">
                    {care.faqs.loses_leaves}
                  </p>
                </div>
                <div className="rounded-2xl border border-neutral-200 p-3.5">
                  <div className="text-xs font-bold text-neutral-900">
                    ¿Necesita mucho mantenimiento? ({care.maintenance})
                  </div>
                  <p className="mt-1 text-xs text-neutral-600">
                    {care.faqs.maintenance_note}
                  </p>
                </div>
                <div className="rounded-2xl border border-neutral-200 p-3.5">
                  <div className="text-xs font-bold text-neutral-900">
                    ¿Atrae mariposas o picaflores?
                  </div>
                  <p className="mt-1 text-xs text-neutral-600">
                    {care.pollinators}
                  </p>
                </div>
              </div>
            )}
          </div>

          {/* CTA WhatsApp en Mobile */}
          <a
            href={waHref}
            target="_blank"
            rel="noopener noreferrer"
            onClick={handleWhatsAppClick}
            className="flex w-full items-center justify-center gap-2 rounded-2xl bg-[#25D366] px-5 py-3.5 text-sm font-bold text-white shadow-md transition hover:bg-[#20BD5A] lg:hidden"
          >
            <MessageCircle className="h-4 w-4" />
            Consultar a {nursery.name} por WhatsApp
          </a>
        </div>
      </div>

      {/* Modal de detalle de tarjeta */}
      {activeSpec && (() => {
        const Icon = activeSpec.icon;
        return (
          <div
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/45 p-4 backdrop-blur-sm"
            onClick={() => setActiveSpecKey(null)}
          >
            <div
              className="w-full max-w-md rounded-3xl bg-white p-6 shadow-2xl"
              onClick={(e) => e.stopPropagation()}
            >
              <div className="mb-4 flex items-center justify-between gap-3">
                <div className="flex items-center gap-2.5">
                  <span className="grid h-9 w-9 place-items-center rounded-xl bg-[#E8F5E9] text-[#2E7D32]">
                    <Icon className="h-4 w-4" />
                  </span>
                  <div>
                    <div className="text-xs font-semibold uppercase tracking-wider text-neutral-400">
                      {plant.name}
                    </div>
                    <h3 className="text-lg font-bold text-neutral-900">
                      {activeSpec.label}
                    </h3>
                  </div>
                </div>
                <button
                  type="button"
                  onClick={() => setActiveSpecKey(null)}
                  aria-label="Cerrar detalle"
                  className="rounded-lg p-1.5 text-neutral-400 hover:bg-neutral-100 hover:text-neutral-700"
                >
                  <X className="h-5 w-5" />
                </button>
              </div>

              <div className="mb-4 rounded-2xl border border-[#2E7D32]/20 bg-[#E8F5E9]/60 px-4 py-3">
                <div className="text-[11px] font-semibold uppercase tracking-wide text-[#2E7D32]">
                  Recomendación principal
                </div>
                <div className="mt-0.5 text-sm font-bold text-neutral-900">
                  {activeSpec.value}
                </div>
              </div>

              <div className="space-y-3">
                {activeSpec.sections.map((sec) => (
                  <div
                    key={sec.title}
                    className="rounded-2xl border border-neutral-200 bg-neutral-50/70 p-3.5"
                  >
                    <div className="text-xs font-bold text-neutral-800">
                      {sec.title}
                    </div>
                    <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                      {sec.body}
                    </p>
                  </div>
                ))}
              </div>
            </div>
          </div>
        );
      })()}
      {/* Modal de Historia y datos interesantes */}
      {showFactsModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/45 p-4 backdrop-blur-sm"
          onClick={() => setShowFactsModal(false)}
        >
          <div
            className="max-h-[88vh] w-full max-w-lg overflow-y-auto rounded-3xl bg-white p-6 shadow-2xl"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="mb-4 flex items-center justify-between gap-3">
              <div className="flex items-center gap-2.5">
                <span className="grid h-9 w-9 place-items-center rounded-xl bg-[#E8F5E9] text-[#2E7D32]">
                  <BookOpen className="h-4 w-4" />
                </span>
                <div>
                  <div className="text-xs font-semibold uppercase tracking-wider text-neutral-400">
                    Historia y datos
                  </div>
                  <h3 className="text-lg font-bold text-neutral-900">
                    {plant.name}{' '}
                    <span className="text-sm font-medium italic text-neutral-500">
                      ({plant.scientific_name})
                    </span>
                  </h3>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setShowFactsModal(false)}
                aria-label="Cerrar historia y datos"
                className="rounded-lg p-1.5 text-neutral-400 hover:bg-neutral-100 hover:text-neutral-700"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="mb-4 flex flex-wrap gap-2">
              <span className="rounded-full border border-sky-200/80 bg-sky-50 px-3 py-1 text-[11px] font-semibold text-sky-900">
                Categoría: {plant.category}
              </span>
              <span className="rounded-full border border-sky-200/80 bg-sky-50 px-3 py-1 text-[11px] font-semibold text-sky-900">
                Follaje: {care.foliage_type}
              </span>
            </div>

            <div className="space-y-3">
              <div className="rounded-2xl border border-[#2E7D32]/15 bg-[#E8F5E9]/50 p-4">
                <div className="text-xs font-bold text-[#2E7D32]">
                  Origen e historia
                </div>
                <p className="mt-1 text-xs leading-relaxed text-neutral-700">
                  {care.interesting_facts.origin_history}
                </p>
              </div>
              <div className="rounded-2xl border border-neutral-200 bg-neutral-50/80 p-4">
                <div className="text-xs font-bold text-neutral-800">
                  Datos botánicos
                </div>
                <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                  {care.interesting_facts.botanical_fact}
                </p>
              </div>
              <div className="rounded-2xl border border-neutral-200 bg-neutral-50/80 p-4">
                <div className="text-xs font-bold text-neutral-800">
                  Curiosidades y referencias
                </div>
                <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                  {care.interesting_facts.curiosities}
                </p>
              </div>
            </div>
          </div>
        </div>
      )}
    </article>
  );
}
