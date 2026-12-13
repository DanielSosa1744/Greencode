'use client';

import { useState } from 'react';
import Link from 'next/link';
import {
  ArrowLeft,
  BarChart3,
  CloudDownload,
  Laptop,
  Leaf,
  Mail,
  MapPin,
  MessageCircle,
  PackageCheck,
  Printer,
  QrCode,
  Sprout,
  User,
} from 'lucide-react';
import { QrSvg } from '@/components/qr/QrSvg';

export interface FlyerPlantOption {
  id: string;
  name: string;
  scientific_name: string;
  short_code: string;
}

interface FlyerA5ClientProps {
  plants: FlyerPlantOption[];
  defaultBaseUrl: string;
  defaultEmail?: string;
  defaultPhone?: string;
}

function formatArgPhone(raw: string): string {
  const digits = raw.replace(/\D/g, '');
  if (digits.length === 10) {
    return `${digits.slice(0, 3)} ${digits.slice(3, 6)}-${digits.slice(6)}`;
  }
  return raw;
}

export function FlyerA5Client({
  plants,
  defaultBaseUrl,
  defaultEmail = '',
  defaultPhone = '2235269826',
}: FlyerA5ClientProps) {
  const monsteraPlant = plants.find(
    (p) =>
      p.name.toLowerCase().includes('monstera') ||
      p.scientific_name.toLowerCase().includes('monstera')
  );
  const initialPlant = monsteraPlant || plants[0] || null;

  const [selectedId, setSelectedId] = useState<string>(initialPlant?.id || '');
  const [contactName, setContactName] = useState<string>('Daniel Sosa');
  const [phone, setPhone] = useState<string>(defaultPhone);
  const [email, setEmail] = useState<string>(defaultEmail);
  const [location, setLocation] = useState<string>('Mar del Plata');
  const [customUrl, setCustomUrl] = useState<string>('');

  const selectedPlant = plants.find((p) => p.id === selectedId) || null;
  const cleanBase = defaultBaseUrl.replace(/\/$/, '');
  const qrTargetUrl =
    customUrl.trim() ||
    (selectedPlant
      ? `${cleanBase}/q/${selectedPlant.short_code}`
      : `${cleanBase}`);

  const qrLabel =
    customUrl.trim() || !selectedPlant
      ? 'Monstera Deliciosa'
      : selectedPlant.name;

  return (
    <div className="min-h-screen w-full bg-neutral-200/80 py-6 print:bg-white print:p-0">
      <style jsx global>{`
        @media print {
          @page {
            size: A5 portrait;
            margin: 0;
          }
          body {
            background: #ffffff !important;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
          }
        }
      `}</style>

      {/* Barra de control (oculta al imprimir) */}
      <div className="mx-auto mb-5 flex max-w-2xl flex-col gap-3 rounded-2xl border border-neutral-300 bg-white p-4 shadow-sm print:hidden">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2">
            <Link
              href="/admin"
              className="inline-flex items-center gap-1.5 rounded-xl border border-neutral-200 bg-white px-3 py-1.5 text-xs font-semibold text-neutral-700 hover:bg-neutral-50"
            >
              <ArrowLeft className="h-3.5 w-3.5" />
              Volver
            </Link>
            <h1 className="text-sm font-bold text-neutral-900">
              Folleto Publicitario A5 (148 × 210 mm)
            </h1>
          </div>

          <button
            type="button"
            onClick={() => window.print()}
            className="inline-flex items-center gap-1.5 rounded-xl bg-[#2E7D32] px-4 py-2 text-xs font-bold text-white shadow-sm transition hover:bg-[#256628]"
          >
            <Printer className="h-4 w-4" />
            Imprimir / Guardar PDF (A5)
          </button>
        </div>

        <div className="grid gap-3 sm:grid-cols-3">
          <div>
            <label className="block text-[11px] font-semibold text-neutral-600">
              Planta del QR demo
            </label>
            <select
              value={selectedId}
              onChange={(e) => {
                setSelectedId(e.target.value);
                setCustomUrl('');
              }}
              className="mt-1 w-full rounded-xl border border-neutral-200 bg-neutral-50 px-2.5 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
            >
              {plants.length === 0 ? (
                <option value="">Sin plantas cargadas</option>
              ) : (
                plants.map((p) => (
                  <option key={p.id} value={p.id}>
                    {p.name}
                  </option>
                ))
              )}
            </select>
          </div>

          <div>
            <label className="block text-[11px] font-semibold text-neutral-600">
              Tu nombre
            </label>
            <input
              type="text"
              value={contactName}
              onChange={(e) => setContactName(e.target.value)}
              placeholder="Daniel Sosa"
              className="mt-1 w-full rounded-xl border border-neutral-200 bg-neutral-50 px-2.5 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
            />
          </div>

          <div>
            <label className="block text-[11px] font-semibold text-neutral-600">
              Tu WhatsApp
            </label>
            <input
              type="text"
              value={phone}
              onChange={(e) => setPhone(e.target.value)}
              placeholder="2235269826"
              className="mt-1 w-full rounded-xl border border-neutral-200 bg-neutral-50 px-2.5 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
            />
          </div>

          <div>
            <label className="block text-[11px] font-semibold text-neutral-600">
              Tu email
            </label>
            <input
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="tu@email.com"
              className="mt-1 w-full rounded-xl border border-neutral-200 bg-neutral-50 px-2.5 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
            />
          </div>

          <div>
            <label className="block text-[11px] font-semibold text-neutral-600">
              Ciudad / Zona
            </label>
            <input
              type="text"
              value={location}
              onChange={(e) => setLocation(e.target.value)}
              placeholder="Mar del Plata"
              className="mt-1 w-full rounded-xl border border-neutral-200 bg-neutral-50 px-2.5 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
            />
          </div>

          <div>
            <label className="block text-[11px] font-semibold text-neutral-600">
              URL manual del QR (opcional)
            </label>
            <input
              type="text"
              value={customUrl}
              onChange={(e) => setCustomUrl(e.target.value)}
              placeholder={`${cleanBase}/q/...`}
              className="mt-1 w-full rounded-xl border border-neutral-200 bg-neutral-50 px-2.5 py-1.5 text-xs outline-none focus:border-[#2E7D32]"
            />
          </div>
        </div>

        {!monsteraPlant && (
          <p className="rounded-xl border border-amber-200 bg-amber-50 px-3 py-2 text-[11px] text-amber-800">
            Nota: todavía no tenés cargada una <strong>Monstera Deliciosa</strong> en tu catálogo; podés importarla desde el Panel para seleccionarla acá, o usar otra especie de la lista (actualmente apunta a{' '}
            <span className="font-mono">{qrTargetUrl}</span>).
          </p>
        )}
      </div>

      {/* Hoja A5 exacta: 148mm x 210mm */}
      <article className="relative mx-auto flex h-[210mm] w-[148mm] flex-col justify-between overflow-hidden bg-gradient-to-b from-[#F4FAF5] via-[#FFFFFF] to-[#EAF6EC] px-6 pb-4 pt-5 text-neutral-900 shadow-xl print:m-0 print:h-[210mm] print:w-[148mm] print:shadow-none">
        {/* Decoración sutil de hojas en esquinas */}
        <div className="pointer-events-none absolute -left-6 -top-6 h-24 w-24 rounded-full bg-[#2E7D32]/10 blur-xl" />
        <div className="pointer-events-none absolute -right-8 top-10 h-28 w-28 rounded-full bg-[#66BB6A]/15 blur-xl" />
        <div className="pointer-events-none absolute -bottom-10 left-1/2 h-24 w-64 -translate-x-1/2 rounded-full bg-[#2E7D32]/10 blur-xl" />

        {/* 1. Logo centrado */}
        <header className="relative z-10 text-center">
          <div className="inline-flex items-center justify-center gap-2.5">
            <div className="grid h-10 w-10 place-items-center rounded-2xl bg-[#1E6B24] text-white shadow-sm">
              <Leaf className="h-5 w-5" />
            </div>
            <div className="text-left">
              <div className="text-[22px] font-black leading-none tracking-tight text-[#142815]">
                GreenCode
              </div>
              <div className="mt-0.5 text-[8.5px] font-bold uppercase tracking-[0.16em] text-[#2E7D32]">
                Plataforma SaaS para Viveros
              </div>
            </div>
          </div>

          <h2 className="mt-3 text-[23px] font-black leading-[1.12] tracking-tight text-[#142815]">
            La plataforma inteligente
            <br />
            para{' '}
            <span className="relative inline-block text-[#1E6B24]">
              viveros
              <span className="absolute -bottom-0.5 left-0 right-0 h-1 rounded-full bg-[#66BB6A]/70" />
            </span>
          </h2>
          <p className="mx-auto mt-1.5 max-w-[330px] text-[11px] font-medium leading-snug text-neutral-600">
            Catalogá, organizá y controlá tu stock con códigos QR y consultas
            directas a tu WhatsApp.
          </p>
        </header>

        {/* 2. Mockup Laptop + Celular superpuesto */}
        <section className="relative z-10 mx-auto my-2 flex w-full max-w-[465px] items-end justify-center pt-1">
          {/* Laptop */}
          <div className="w-[82%] -translate-x-4">
            <div className="overflow-hidden rounded-t-xl border-[3px] border-[#1F2937] bg-[#1F2937] shadow-md">
              <div className="flex items-center justify-center gap-1 bg-[#1F2937] py-0.5">
                <span className="h-1 w-1 rounded-full bg-neutral-500" />
              </div>
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src="/images/flyer-pc.jpg"
                alt="Vista de GreenCode en PC"
                className="h-[158px] w-full bg-white object-cover object-top"
              />
            </div>
            {/* Base laptop */}
            <div className="mx-auto h-2 w-[106%] -translate-x-[3%] rounded-b-lg bg-gradient-to-b from-neutral-300 to-neutral-400 shadow-sm">
              <div className="mx-auto h-0.5 w-12 rounded-b bg-neutral-500/60" />
            </div>
          </div>

          {/* Celular superpuesto a la derecha */}
          <div className="absolute bottom-0 right-1 w-[84px] overflow-hidden rounded-[16px] border-[3px] border-[#111827] bg-[#111827] p-0.5 shadow-xl">
            <div className="mx-auto mb-0.5 h-1 w-5 rounded-full bg-neutral-700" />
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img
              src="/images/flyer-mobile.jpg"
              alt="Vista de GreenCode en celular"
              className="h-[156px] w-full rounded-[11px] bg-white object-cover object-top"
            />
          </div>
        </section>

        {/* 3. Grilla 3x2 de funcionalidades */}
        <section className="relative z-10 my-1.5 grid grid-cols-3 gap-x-3 gap-y-2.5">
          {[
            { icon: Sprout, label: 'Catálogo digital de plantas' },
            { icon: PackageCheck, label: 'Gestión de stock y precios' },
            { icon: QrCode, label: 'Códigos QR por especie' },
            { icon: Laptop, label: 'Compatible con móvil y PC' },
            { icon: CloudDownload, label: 'Importación masiva (+500)' },
            { icon: BarChart3, label: 'Estadísticas del vivero' },
          ].map((feat) => {
            const Icon = feat.icon;
            return (
              <div key={feat.label} className="flex items-center gap-2">
                <div className="grid h-7 w-7 shrink-0 place-items-center rounded-full bg-[#E3F3E5] text-[#1E6B24] ring-1 ring-[#2E7D32]/15">
                  <Icon className="h-3.5 w-3.5" strokeWidth={2} />
                </div>
                <span className="text-[9.5px] font-semibold leading-tight text-neutral-800">
                  {feat.label}
                </span>
              </div>
            );
          })}
        </section>

        {/* 4. Bloque inferior: 2 QRs (Demo + Inicio) + CTA + Datos de contacto */}
        <section className="relative z-10 grid grid-cols-12 items-center gap-2.5 rounded-2xl border border-[#2E7D32]/20 bg-white/90 p-2.5 shadow-sm backdrop-blur-xs">
          <div className="col-span-5 grid grid-cols-2 gap-1.5">
            <div className="flex flex-col items-center rounded-xl border border-neutral-200 bg-white p-1.5 text-center">
              <QrSvg value={qrTargetUrl} size={66} />
              <span className="mt-1 text-[7.5px] font-extrabold uppercase tracking-wider text-[#1E6B24]">
                Demo ficha
              </span>
              <span className="line-clamp-1 text-[8px] font-semibold text-neutral-700">
                {qrLabel}
              </span>
            </div>

            <div className="flex flex-col items-center rounded-xl border border-neutral-200 bg-white p-1.5 text-center">
              <QrSvg value={cleanBase} size={66} />
              <span className="mt-1 text-[7.5px] font-extrabold uppercase tracking-wider text-[#1E6B24]">
                Página inicio
              </span>
              <span className="line-clamp-1 text-[8px] font-semibold text-neutral-700">
                GreenCode
              </span>
            </div>
          </div>

          <div className="col-span-7 flex flex-col justify-between gap-1.5">
            <div className="inline-flex items-center justify-between rounded-full bg-gradient-to-r from-[#1E6B24] to-[#2E7D32] px-3.5 py-1.5 text-white shadow-xs">
              <span className="text-[11px] font-extrabold tracking-tight">
                Probá 10 plantas GRATIS →
              </span>
              <span className="rounded-full bg-white/20 px-2 py-0.5 text-[8.5px] font-bold">
                Plan FREE
              </span>
            </div>

            <div className="grid grid-cols-2 gap-1.5 rounded-xl bg-[#F4FAF5] px-2.5 py-1.5 text-[9.5px] text-neutral-800">
              <div className="flex items-center gap-1.5 font-extrabold text-[#142815]">
                <MessageCircle className="h-3.5 w-3.5 shrink-0 text-[#25D366]" />
                <span>{formatArgPhone(phone)}</span>
              </div>
              {contactName.trim() && (
                <div className="flex items-center gap-1.5 font-semibold">
                  <User className="h-3 w-3 shrink-0 text-[#2E7D32]" />
                  <span className="truncate">{contactName}</span>
                </div>
              )}
              {email.trim() && (
                <div className="col-span-2 flex items-center gap-1.5 text-[9px] text-neutral-700">
                  <Mail className="h-3 w-3 shrink-0 text-[#2E7D32]" />
                  <span className="truncate">{email}</span>
                </div>
              )}
              <div className="col-span-2 flex items-center justify-between border-t border-[#2E7D32]/10 pt-1 text-[8.5px] text-neutral-500">
                <span className="font-bold text-[#1E6B24]">
                  {cleanBase.replace(/^https?:\/\//, '')}
                </span>
                {location.trim() && (
                  <span className="inline-flex items-center gap-0.5">
                    <MapPin className="h-2.5 w-2.5 text-[#2E7D32]" />
                    {location}
                  </span>
                )}
              </div>
            </div>
          </div>
        </section>
      </article>
    </div>
  );
}
