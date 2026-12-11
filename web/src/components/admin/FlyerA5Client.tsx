'use client';

import { useState } from 'react';
import Link from 'next/link';
import {
  ArrowLeft,
  Check,
  Leaf,
  Mail,
  MapPin,
  MessageCircle,
  Printer,
  QrCode,
  Smartphone,
  Sparkles,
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
}: FlyerA5ClientProps) {
  const monsteraPlant = plants.find(
    (p) =>
      p.name.toLowerCase().includes('monstera') ||
      p.scientific_name.toLowerCase().includes('monstera')
  );
  const initialPlant = monsteraPlant || plants[0] || null;

  const [selectedId, setSelectedId] = useState<string>(initialPlant?.id || '');
  const [contactName, setContactName] = useState<string>('Daniel Sosa');
  const [phone, setPhone] = useState<string>('2235269826');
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
      <article className="mx-auto flex h-[210mm] w-[148mm] flex-col justify-between overflow-hidden bg-white shadow-xl print:m-0 print:h-[210mm] print:w-[148mm] print:shadow-none">
        {/* Cabecera verde */}
        <header className="bg-gradient-to-br from-[#1B5E20] via-[#2E7D32] to-[#388E3C] px-6 pb-5 pt-6 text-white">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-2.5">
              <div className="grid h-9 w-9 place-items-center rounded-xl bg-white/15 ring-1 ring-white/25">
                <Leaf className="h-5 w-5 text-white" />
              </div>
              <div>
                <div className="text-lg font-extrabold tracking-tight">
                  GreenCode
                </div>
                <div className="text-[10px] font-medium text-emerald-100">
                  Etiquetas QR inteligentes para viveros
                </div>
              </div>
            </div>
            <span className="rounded-full bg-white px-3 py-1 text-[10px] font-extrabold uppercase tracking-wide text-[#1B5E20]">
              Plan FREE gratis
            </span>
          </div>

          <h2 className="mt-4 text-[22px] font-extrabold leading-[1.15] tracking-tight">
            Que cada planta de tu vivero hable por vos.
          </h2>
          <p className="mt-2 text-xs leading-relaxed text-emerald-50/95">
            Sumá códigos QR en tus macetas para que tus clientes vean los
            cuidados al instante y te consulten directo por WhatsApp.
          </p>
        </header>

        {/* Cuerpo de beneficios */}
        <div className="flex-1 px-6 py-4">
          <div className="space-y-2.5">
            <div className="flex items-start gap-3 rounded-2xl border border-emerald-100 bg-[#F4FAF5] p-3">
              <div className="grid h-8 w-8 shrink-0 place-items-center rounded-xl bg-[#2E7D32] text-white">
                <Smartphone className="h-4 w-4" />
              </div>
              <div>
                <h3 className="text-xs font-bold text-neutral-900">
                  1. Menos preguntas repetitivas en el mostrador
                </h3>
                <p className="mt-0.5 text-[11px] leading-snug text-neutral-600">
                  Tus clientes escanean la etiqueta y consultan luz, riego,
                  ubicación, sustrato y si es apta para mascotas.
                </p>
              </div>
            </div>

            <div className="flex items-start gap-3 rounded-2xl border border-emerald-100 bg-[#F4FAF5] p-3">
              <div className="grid h-8 w-8 shrink-0 place-items-center rounded-xl bg-[#2E7D32] text-white">
                <MessageCircle className="h-4 w-4" />
              </div>
              <div>
                <h3 className="text-xs font-bold text-neutral-900">
                  2. Más ventas y consultas a tu WhatsApp
                </h3>
                <p className="mt-0.5 text-[11px] leading-snug text-neutral-600">
                  Cada ficha incluye tu logo y un botón directo a tu WhatsApp
                  con el nombre de la planta ya cargado.
                </p>
              </div>
            </div>

            <div className="flex items-start gap-3 rounded-2xl border border-emerald-100 bg-[#F4FAF5] p-3">
              <div className="grid h-8 w-8 shrink-0 place-items-center rounded-xl bg-[#2E7D32] text-white">
                <QrCode className="h-4 w-4" />
              </div>
              <div>
                <h3 className="text-xs font-bold text-neutral-900">
                  3. Listo en minutos e impresión A4 o térmica
                </h3>
                <p className="mt-0.5 text-[11px] leading-snug text-neutral-600">
                  Importá especies de un catálogo botánico de +500 plantas y
                  descargá planchas QR en PDF listas para imprimir.
                </p>
              </div>
            </div>
          </div>

          {/* Bloque inferior: QR Demo + CTA Contacto */}
          <div className="mt-4 grid grid-cols-12 items-center gap-4 rounded-2xl border-2 border-[#2E7D32]/20 bg-neutral-50 p-3.5">
            <div className="col-span-5 flex flex-col items-center rounded-xl border border-neutral-200 bg-white p-2.5 text-center shadow-xs">
              <QrSvg value={qrTargetUrl} size={112} />
              <span className="mt-1.5 text-[9px] font-bold uppercase tracking-wider text-[#2E7D32]">
                Escaneá y probá
              </span>
              <span className="line-clamp-1 text-[10px] font-semibold text-neutral-800">
                {qrLabel}
              </span>
            </div>

            <div className="col-span-7 space-y-2">
              <div className="inline-flex items-center gap-1 rounded-full bg-[#E8F5E9] px-2.5 py-0.5 text-[10px] font-bold text-[#2E7D32]">
                <Sparkles className="h-3 w-3" />
                Empezá sin costo
              </div>
              <h3 className="text-sm font-extrabold leading-tight text-neutral-900">
                Activamos tu vivero hoy mismo
              </h3>
              <ul className="space-y-1 text-[10.5px] text-neutral-700">
                <li className="flex items-center gap-1.5">
                  <Check className="h-3.5 w-3.5 shrink-0 text-[#2E7D32]" />
                  <span>Hasta 10 especies gratis (sin tarjeta)</span>
                </li>
                <li className="flex items-center gap-1.5">
                  <Check className="h-3.5 w-3.5 shrink-0 text-[#2E7D32]" />
                  <span>Estadísticas de escaneos en tiempo real</span>
                </li>
              </ul>

              <div className="rounded-xl bg-[#25D366]/15 px-3 py-2">
                <div className="text-[9.5px] font-bold uppercase tracking-wider text-[#1B5E20]">
                  Escribinos por WhatsApp
                </div>
                <div className="text-base font-black tracking-tight text-neutral-900">
                  {formatArgPhone(phone)}
                </div>
                <div className="mt-1 space-y-0.5 text-[10px] text-neutral-700">
                  {contactName.trim() && (
                    <div className="flex items-center gap-1 font-semibold">
                      <User className="h-3 w-3 text-[#2E7D32]" />
                      <span>{contactName}</span>
                    </div>
                  )}
                  {email.trim() && (
                    <div className="flex items-center gap-1">
                      <Mail className="h-3 w-3 text-[#2E7D32]" />
                      <span className="truncate">{email}</span>
                    </div>
                  )}
                  {location.trim() && (
                    <div className="flex items-center gap-1">
                      <MapPin className="h-3 w-3 text-[#2E7D32]" />
                      <span>{location}</span>
                    </div>
                  )}
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Pie */}
        <footer className="flex items-center justify-between border-t border-neutral-200 bg-neutral-50 px-6 py-2.5 text-[10px] text-neutral-500">
          <span className="font-semibold text-[#2E7D32]">
            {cleanBase.replace(/^https?:\/\//, '')}
          </span>
          <span>GreenCode · Tecnología simple para viveros</span>
        </footer>
      </article>
    </div>
  );
}
