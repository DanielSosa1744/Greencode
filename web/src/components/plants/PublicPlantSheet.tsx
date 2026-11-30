'use client';

import { useEffect } from 'react';
import type { Nursery, Plant } from '@/types/database';

interface PublicPlantSheetProps {
  plant: Plant;
  nursery: Pick<Nursery, 'id' | 'name' | 'whatsapp_phone' | 'brand_color' | 'logo_url'>;
}

export function PublicPlantSheet({ plant, nursery }: PublicPlantSheetProps) {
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

  return (
    <article className="mx-auto max-w-xl overflow-hidden rounded-3xl border border-neutral-200 bg-white shadow-lg">
      <div className="relative h-72 w-full bg-[#E8F5E9] sm:h-80">
        {plant.image_url ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={plant.image_url}
            alt={plant.name}
            className="h-full w-full object-cover"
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
      </div>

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
