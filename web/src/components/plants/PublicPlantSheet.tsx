'use client';

import { useEffect, useState } from 'react';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import type { Nursery, Plant } from '@/types/database';

interface PublicPlantSheetProps {
  plant: Plant;
  nursery: Pick<Nursery, 'id' | 'name' | 'whatsapp_phone' | 'brand_color' | 'logo_url'>;
}

export function PublicPlantSheet({ plant, nursery }: PublicPlantSheetProps) {
  const photos = [plant.image_url, ...(plant.gallery_urls || [])].filter(
    (u): u is string => Boolean(u && u.trim())
  ).slice(0, 3);

  const [activeIdx, setActiveIdx] = useState(0);

  useEffect(() => {
    // Registro no bloqueante del escaneo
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

  const difficultyLabel =
    plant.difficulty === 'Avanzada'
      ? '🔴 Avanzada'
      : plant.difficulty === 'Intermedia'
      ? '🟡 Intermedia'
      : '🟢 Fácil';

  const phone = (nursery.whatsapp_phone || '').replace(/\D/g, '');
  const message = encodeURIComponent(
    `Hola ${nursery.name}! Escaneé el QR de GreenCode y quiero consultar por "${plant.name}".`
  );
  const waHref = phone
    ? `https://wa.me/${phone}?text=${message}`
    : `https://wa.me/?text=${message}`;

  const currentPhoto = photos[activeIdx] || photos[0] || null;

  return (
    <article className="mx-auto max-w-xl overflow-hidden rounded-3xl border border-neutral-200 bg-white shadow-lg">
      <div className="relative h-72 w-full bg-[#E8F5E9] sm:h-80">
        {currentPhoto ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={currentPhoto}
            alt={`${plant.name} - vista ${activeIdx + 1}`}
            className="h-full w-full object-cover transition-opacity duration-300"
          />
        ) : (
          <div className="flex h-full w-full items-center justify-center text-sm font-medium text-[#2E7D32]">
            {plant.name}
          </div>
        )}

        <span
          className="absolute left-4 top-4 rounded-full bg-white/95 px-3 py-1 text-xs font-semibold shadow-sm backdrop-blur"
          style={{ color: nursery.brand_color || '#2E7D32' }}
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
        <div className="flex gap-2 border-b border-neutral-100 bg-neutral-50/70 px-6 py-2.5">
          {photos.map((url, idx) => (
            <button
              key={idx}
              type="button"
              onClick={() => setActiveIdx(idx)}
              className={`relative h-14 w-16 overflow-hidden rounded-xl border-2 transition ${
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

      <div className="p-6 sm:p-8">
        <div className="mb-5 flex flex-wrap items-start justify-between gap-3">
          <div>
            <h1 className="text-2xl font-extrabold tracking-tight text-neutral-900 sm:text-3xl">
              {plant.name}
            </h1>
            <p className="mt-1 text-sm italic text-neutral-500">
              {plant.scientific_name}
            </p>
          </div>
          <span className="rounded-full border border-neutral-200 bg-neutral-50 px-3.5 py-1.5 text-xs font-bold text-neutral-800">
            {difficultyLabel}
          </span>
        </div>

        <div className="mb-6 grid grid-cols-2 gap-3 sm:grid-cols-3">
          <div className="rounded-2xl bg-neutral-100 p-3.5">
            <div className="text-xs font-semibold text-neutral-500">☀️ Luz</div>
            <div className="mt-1 text-sm font-semibold text-neutral-900">
              {plant.light}
            </div>
          </div>
          <div className="rounded-2xl bg-neutral-100 p-3.5">
            <div className="text-xs font-semibold text-neutral-500">💧 Riego</div>
            <div className="mt-1 text-sm font-semibold text-neutral-900">
              {plant.water}
            </div>
          </div>
          <div className="rounded-2xl bg-neutral-100 p-3.5">
            <div className="text-xs font-semibold text-neutral-500">🏠 Ubicación</div>
            <div className="mt-1 text-sm font-semibold text-neutral-900">
              {plant.location}
            </div>
          </div>
          <div className="rounded-2xl bg-neutral-100 p-3.5">
            <div className="text-xs font-semibold text-neutral-500">🌱 Sustrato</div>
            <div className="mt-1 text-sm font-semibold text-neutral-900">
              {plant.substrate}
            </div>
          </div>
          <div className="col-span-2 rounded-2xl bg-neutral-100 p-3.5">
            <div className="text-xs font-semibold text-neutral-500">🐾 Mascotas</div>
            <div className="mt-1 text-sm font-semibold text-neutral-900">
              {plant.pets}
            </div>
          </div>
        </div>

        <div className="mb-6">
          <h2 className="mb-1.5 text-sm font-bold text-neutral-900">
            Sobre esta especie
          </h2>
          <p className="text-sm leading-relaxed text-neutral-600">
            {plant.description}
          </p>
        </div>

        <a
          href={waHref}
          target="_blank"
          rel="noopener noreferrer"
          onClick={handleWhatsAppClick}
          className="flex w-full items-center justify-center gap-2 rounded-2xl bg-[#25D366] px-5 py-3.5 text-sm font-bold text-white shadow-md transition hover:bg-[#20BD5A]"
        >
          Consultar a {nursery.name} por WhatsApp
        </a>
      </div>
    </article>
  );
}
