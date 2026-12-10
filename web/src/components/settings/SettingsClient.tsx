'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import { Check, Save, Upload } from 'lucide-react';
import { createClient } from '@/lib/supabase/client';
import type { Nursery } from '@/types/database';

interface SettingsClientProps {
  nursery: Nursery;
}

const BRAND_COLORS = [
  { label: 'Verde Vivero', value: '#2E7D32' },
  { label: 'Bosque', value: '#1B5E20' },
  { label: 'Salvia', value: '#388E3C' },
  { label: 'Terracota', value: '#C65D3B' },
  { label: 'Pizarra', value: '#334155' },
];

export function SettingsClient({ nursery }: SettingsClientProps) {
  const router = useRouter();
  const [name, setName] = useState(nursery.name);
  const [whatsapp, setWhatsapp] = useState(nursery.whatsapp_phone || '');
  const [brandColor, setBrandColor] = useState(nursery.brand_color || '#2E7D32');
  const [logoUrl, setLogoUrl] = useState(nursery.logo_url || '');
  const [properNamesEnabled, setProperNamesEnabled] = useState(
    Boolean(nursery.proper_names_enabled)
  );
  const [uploadingLogo, setUploadingLogo] = useState(false);
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const handleLogoUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setUploadingLogo(true);
    try {
      const supabase = createClient();
      const ext = file.name.split('.').pop() || 'png';
      const path = `logos/${nursery.id}/${Date.now()}.${ext}`;
      const { error: uploadErr } = await supabase.storage
        .from('plant-images')
        .upload(path, file, { upsert: true });

      if (!uploadErr) {
        const { data } = supabase.storage.from('plant-images').getPublicUrl(path);
        setLogoUrl(data.publicUrl);
      } else {
        const reader = new FileReader();
        reader.onload = () => {
          if (typeof reader.result === 'string') setLogoUrl(reader.result);
        };
        reader.readAsDataURL(file);
      }
    } finally {
      setUploadingLogo(false);
    }
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    setSaving(true);
    setSaved(false);
    setError(null);

    try {
      const supabase = createClient();
      const { error: updateErr } = await supabase
        .from('nurseries')
        .update({
          name: name.trim(),
          whatsapp_phone: whatsapp.trim() || null,
          brand_color: brandColor,
          logo_url: logoUrl.trim() || null,
          proper_names_enabled: properNamesEnabled,
          updated_at: new Date().toISOString(),
        })
        .eq('id', nursery.id);

      if (updateErr) throw updateErr;
      setSaved(true);
      router.refresh();
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'Error guardando configuración'
      );
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="grid gap-6 lg:grid-cols-12 lg:items-start">
      <form
        onSubmit={handleSave}
        className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm sm:p-8 lg:col-span-7"
      >
      <h2 className="text-lg font-bold text-neutral-900">Datos del Vivero</h2>
      <p className="mt-1 text-xs text-neutral-500">
        Esta información aparece en tus fichas públicas QR y en las etiquetas
        impresas.
      </p>

      {error && (
        <div className="mt-4 rounded-xl border border-red-200 bg-red-50 px-3.5 py-2.5 text-xs font-medium text-red-700">
          {error}
        </div>
      )}

      {saved && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-green-200 bg-[#E8F5E9] px-3.5 py-2.5 text-xs font-semibold text-[#2E7D32]">
          <Check className="h-4 w-4" />
          Cambios guardados correctamente.
        </div>
      )}

      <div className="mt-5 space-y-4">
        <div>
          <label className="mb-1.5 block text-xs font-semibold text-neutral-700">
            Logo del Vivero (opcional)
          </label>
          <div className="flex items-center gap-3">
            <div className="grid h-14 w-14 shrink-0 place-items-center overflow-hidden rounded-2xl border border-neutral-200 bg-neutral-50">
              {logoUrl ? (
                // eslint-disable-next-line @next/next/no-img-element
                <img
                  src={logoUrl}
                  alt="Logo"
                  className="h-full w-full object-cover"
                />
              ) : (
                <span className="text-xs font-bold text-neutral-400">LOGO</span>
              )}
            </div>
            <label className="inline-flex cursor-pointer items-center gap-1.5 rounded-xl border border-neutral-200 bg-white px-3.5 py-2 text-xs font-semibold text-neutral-700 hover:bg-neutral-50">
              <Upload className="h-3.5 w-3.5" />
              {uploadingLogo ? 'Subiendo...' : 'Subir logo'}
              <input
                type="file"
                accept="image/*"
                className="hidden"
                onChange={handleLogoUpload}
              />
            </label>
            {logoUrl && (
              <button
                type="button"
                onClick={() => setLogoUrl('')}
                className="text-xs font-semibold text-neutral-400 hover:text-red-600"
              >
                Quitar
              </button>
            )}
          </div>
        </div>

        <div>
          <label className="mb-1 block text-xs font-semibold text-neutral-700">
            Nombre del Vivero *
          </label>
          <input
            type="text"
            required
            value={name}
            onChange={(e) => setName(e.target.value)}
            className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
          />
        </div>

        <div>
          <label className="mb-1 block text-xs font-semibold text-neutral-700">
            WhatsApp de atención (con código de país, sin +)
          </label>
          <input
            type="text"
            value={whatsapp}
            onChange={(e) => setWhatsapp(e.target.value)}
            placeholder="Ej. 5491155551234"
            className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
          />
          <p className="mt-1 text-[11px] text-neutral-400">
            Los clientes que escaneen el QR serán redirigidos a este número.
          </p>
        </div>

        <div>
          <label className="mb-2 block text-xs font-semibold text-neutral-700">
            Color de marca
          </label>
          <div className="flex flex-wrap gap-2.5">
            {BRAND_COLORS.map((c) => (
              <button
                key={c.value}
                type="button"
                onClick={() => setBrandColor(c.value)}
                className={`inline-flex items-center gap-2 rounded-full border px-3 py-1.5 text-xs font-semibold transition ${
                  brandColor === c.value
                    ? 'border-neutral-900 bg-neutral-900 text-white'
                    : 'border-neutral-200 bg-white text-neutral-700 hover:bg-neutral-50'
                }`}
              >
                <span
                  className="h-3 w-3 rounded-full"
                  style={{ backgroundColor: c.value }}
                />
                {c.label}
              </button>
            ))}
          </div>
        </div>

        <div className="flex flex-col justify-between gap-3 rounded-2xl border border-neutral-200 bg-neutral-50/70 p-4 sm:flex-row sm:items-center">
          <div>
            <div className="text-xs font-bold text-neutral-900">
              Usar nombres propios para las plantas
            </div>
            <div className="mt-0.5 text-[11px] text-neutral-500">
              Por defecto: <strong>No</strong>. Al activarlo en todo el catálogo, cada etiqueta QR impresa asigna un nombre único e irrepetible en el primer escaneo.
            </div>
          </div>
          <div className="inline-flex shrink-0 rounded-xl border border-neutral-200 bg-white p-1">
            <button
              type="button"
              onClick={() => setProperNamesEnabled(false)}
              className={`rounded-lg px-3.5 py-1.5 text-xs font-semibold transition ${
                !properNamesEnabled
                  ? 'bg-neutral-900 text-white'
                  : 'text-neutral-600 hover:text-neutral-900'
              }`}
            >
              No
            </button>
            <button
              type="button"
              onClick={() => setProperNamesEnabled(true)}
              className={`rounded-lg px-3.5 py-1.5 text-xs font-semibold transition ${
                properNamesEnabled
                  ? 'bg-[#2E7D32] text-white'
                  : 'text-neutral-600 hover:text-neutral-900'
              }`}
            >
              Sí
            </button>
          </div>
        </div>
      </div>

      <div className="mt-6 flex justify-end">
        <button
          type="submit"
          disabled={saving || uploadingLogo}
          className="inline-flex items-center gap-2 rounded-xl bg-[#2E7D32] px-5 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-[#256628] disabled:opacity-60"
        >
          <Save className="h-4 w-4" />
          {saving ? 'Guardando...' : 'Guardar Configuración'}
        </button>
      </div>
    </form>

    <aside className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm sm:p-8 lg:col-span-5">
      <div className="text-xs font-bold uppercase tracking-wider text-neutral-400">
        Vista previa de marca
      </div>
      <div className="mt-4 rounded-2xl border border-neutral-100 bg-neutral-50 p-5">
        <div className="flex items-center gap-3">
          <div
            className="grid h-11 w-11 shrink-0 place-items-center overflow-hidden rounded-xl text-xs font-bold text-white"
            style={{ backgroundColor: brandColor }}
          >
            {logoUrl ? (
              // eslint-disable-next-line @next/next/no-img-element
              <img src={logoUrl} alt={name} className="h-full w-full object-cover" />
            ) : (
              (name || 'GC').slice(0, 2).toUpperCase()
            )}
          </div>
          <div>
            <div className="text-sm font-bold text-neutral-900">{name || 'Tu Vivero'}</div>
            <div className="text-xs text-neutral-500">
              {whatsapp ? `WhatsApp: +${whatsapp.replace(/\D/g, '')}` : 'Sin WhatsApp configurado'}
            </div>
          </div>
        </div>
        <div className="mt-4 flex items-center justify-between border-t border-neutral-200 pt-3 text-xs">
          <span className="font-semibold text-neutral-600">Plan actual</span>
          <span
            className="rounded-full px-2.5 py-0.5 font-bold text-white"
            style={{ backgroundColor: brandColor }}
          >
            {nursery.plan.toUpperCase()}
          </span>
        </div>
      </div>
    </aside>
  </div>
  );
}
