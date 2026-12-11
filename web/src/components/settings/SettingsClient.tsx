'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import {
  Check,
  CreditCard,
  FileText,
  HelpCircle,
  Info,
  KeyRound,
  Leaf,
  Mail,
  MessageCircle,
  Save,
  ShieldCheck,
  Sparkles,
  Upload,
} from 'lucide-react';
import { createClient } from '@/lib/supabase/client';
import type { Nursery } from '@/types/database';

interface SettingsClientProps {
  nursery: Nursery;
  userEmail: string;
  plantCount: number;
  pendingPlanRequest?: string | null;
}

const BRAND_COLORS = [
  { label: 'Verde Vivero', value: '#2E7D32' },
  { label: 'Bosque', value: '#1B5E20' },
  { label: 'Salvia', value: '#388E3C' },
  { label: 'Terracota', value: '#C65D3B' },
  { label: 'Pizarra', value: '#334155' },
];

const PLANS = [
  {
    id: 'free' as const,
    name: 'Plan FREE',
    price: 'Gratis',
    subtitle: 'Ideal para probar GreenCode en tu vivero',
    features: [
      'Hasta 10 especies activas',
      'Códigos QR estándar e impresión A4',
      'Estadísticas básicas de escaneos',
    ],
  },
  {
    id: 'pro' as const,
    name: 'Plan PRO',
    price: 'A medida / mensual',
    subtitle: 'Para viveros en crecimiento sin límites',
    features: [
      'Especies y códigos QR ilimitados',
      'Etiquetas térmicas (60×40mm) y A4',
      'Logo, color de marca y nombres propios en QR',
    ],
  },
  {
    id: 'enterprise' as const,
    name: 'Plan ENTERPRISE',
    price: 'Corporativo',
    subtitle: 'Cadenas de viveros y grandes productores',
    features: [
      'Múltiples sucursales y usuarios',
      'Catálogo personalizado e integraciones',
      'Soporte prioritario dedicado',
    ],
  },
];

export function SettingsClient({
  nursery,
  userEmail,
  plantCount,
  pendingPlanRequest = null,
}: SettingsClientProps) {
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

  // Sistema de claves
  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [pwdSaving, setPwdSaving] = useState(false);
  const [pwdMsg, setPwdMsg] = useState<string | null>(null);
  const [pwdError, setPwdError] = useState<string | null>(null);
  const [resetSent, setResetSent] = useState(false);

  // Contratación de plan
  const [requestedPlan, setRequestedPlan] = useState<string | null>(
    pendingPlanRequest
      ? pendingPlanRequest === 'enterprise'
        ? 'Plan ENTERPRISE'
        : 'Plan PRO'
      : null
  );
  const [requestingPlan, setRequestingPlan] = useState(false);
  const [planError, setPlanError] = useState<string | null>(null);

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

  const handlePasswordChange = async (e: React.FormEvent) => {
    e.preventDefault();
    setPwdError(null);
    setPwdMsg(null);

    if (newPassword.length < 6) {
      setPwdError('La nueva contraseña debe tener al menos 6 caracteres.');
      return;
    }
    if (newPassword !== confirmPassword) {
      setPwdError('Las contraseñas no coinciden.');
      return;
    }

    setPwdSaving(true);
    try {
      const supabase = createClient();
      const { error: authErr } = await supabase.auth.updateUser({
        password: newPassword,
      });
      if (authErr) throw authErr;
      setNewPassword('');
      setConfirmPassword('');
      setPwdMsg('Contraseña actualizada correctamente.');
    } catch (err) {
      setPwdError(
        err instanceof Error ? err.message : 'No se pudo actualizar la contraseña.'
      );
    } finally {
      setPwdSaving(false);
    }
  };

  const handleSendResetEmail = async () => {
    if (!userEmail) return;
    setPwdError(null);
    setPwdMsg(null);
    try {
      const supabase = createClient();
      const { error: resetErr } = await supabase.auth.resetPasswordForEmail(
        userEmail,
        { redirectTo: `${window.location.origin}/settings` }
      );
      if (resetErr) throw resetErr;
      setResetSent(true);
      setPwdMsg(`Enviamos un enlace de recuperación a ${userEmail}.`);
    } catch (err) {
      setPwdError(
        err instanceof Error
          ? err.message
          : 'No se pudo enviar el correo de recuperación.'
      );
    }
  };

  const buildSupportWhatsAppUrl = (text: string) => {
    const supportPhone = (process.env.NEXT_PUBLIC_SUPPORT_WHATSAPP || '').replace(/\D/g, '');
    const msg = encodeURIComponent(text);
    return supportPhone
      ? `https://wa.me/${supportPhone}?text=${msg}`
      : `https://wa.me/?text=${msg}`;
  };

  const getPlanWhatsAppUrl = (planLabel: string) =>
    buildSupportWhatsAppUrl(
      `Hola! Quiero contratar el ${planLabel} para mi vivero "${nursery.name}" (Email: ${userEmail || 'N/A'}, ID: ${nursery.id}).`
    );

  const getGeneralSupportWhatsAppUrl = () =>
    buildSupportWhatsAppUrl(
      `Hola equipo de GreenCode! Necesito ayuda con mi vivero "${nursery.name}" (Email: ${userEmail || 'N/A'}).`
    );

  const handleRequestPlan = async (planId: 'pro' | 'enterprise', planLabel: string) => {
    setRequestingPlan(true);
    setPlanError(null);
    try {
      const supabase = createClient();
      const { error: reqErr } = await supabase.from('plan_requests').insert({
        nursery_id: nursery.id,
        requested_plan: planId,
        contact_email: userEmail || null,
      });
      if (reqErr) throw reqErr;
      setRequestedPlan(planLabel);
      window.open(getPlanWhatsAppUrl(planLabel), '_blank', 'noopener,noreferrer');
    } catch (err) {
      setPlanError(
        err instanceof Error ? err.message : 'No se pudo registrar la solicitud.'
      );
    } finally {
      setRequestingPlan(false);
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

    <aside className="space-y-6 lg:col-span-5">
      <div className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm sm:p-8">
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
          <div className="mt-2 flex items-center justify-between text-xs text-neutral-500">
            <span>Especies cargadas</span>
            <span className="font-semibold text-neutral-800">
              {nursery.plan === 'free' ? `${plantCount} / 10` : `${plantCount} (Ilimitadas)`}
            </span>
          </div>
        </div>
      </div>

      {/* Sistema de claves y seguridad */}
      <section className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm sm:p-8">
        <div className="flex items-center gap-2">
          <KeyRound className="h-5 w-5 text-[#2E7D32]" />
          <h2 className="text-lg font-bold text-neutral-900">
            Seguridad y Claves
          </h2>
        </div>
        <p className="mt-1 text-xs text-neutral-500">
          Administrá la contraseña y recuperación de acceso de tu cuenta.
        </p>

        {userEmail && (
          <div className="mt-4 flex items-center gap-2 rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-xs text-neutral-700">
            <Mail className="h-4 w-4 shrink-0 text-neutral-400" />
            <span className="truncate font-medium">{userEmail}</span>
          </div>
        )}

        {pwdError && (
          <div className="mt-3 rounded-xl border border-red-200 bg-red-50 px-3.5 py-2.5 text-xs font-medium text-red-700">
            {pwdError}
          </div>
        )}
        {pwdMsg && (
          <div className="mt-3 flex items-center gap-2 rounded-xl border border-green-200 bg-[#E8F5E9] px-3.5 py-2.5 text-xs font-semibold text-[#2E7D32]">
            <ShieldCheck className="h-4 w-4 shrink-0" />
            {pwdMsg}
          </div>
        )}

        <form onSubmit={handlePasswordChange} className="mt-4 space-y-3">
          <div>
            <label className="mb-1 block text-xs font-semibold text-neutral-700">
              Nueva contraseña
            </label>
            <input
              type="password"
              required
              minLength={6}
              value={newPassword}
              onChange={(e) => setNewPassword(e.target.value)}
              placeholder="Mínimo 6 caracteres"
              className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
            />
          </div>
          <div>
            <label className="mb-1 block text-xs font-semibold text-neutral-700">
              Confirmar contraseña
            </label>
            <input
              type="password"
              required
              minLength={6}
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              placeholder="Repetí la nueva contraseña"
              className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
            />
          </div>
          <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
            <button
              type="button"
              onClick={handleSendResetEmail}
              disabled={!userEmail || resetSent}
              className="text-xs font-semibold text-neutral-600 underline underline-offset-4 hover:text-neutral-900 disabled:opacity-50"
            >
              {resetSent ? 'Enlace enviado' : 'Enviar enlace de recuperación'}
            </button>
            <button
              type="submit"
              disabled={pwdSaving}
              className="inline-flex items-center gap-1.5 rounded-xl bg-neutral-900 px-4 py-2 text-xs font-semibold text-white transition hover:bg-neutral-800 disabled:opacity-60"
            >
              <KeyRound className="h-3.5 w-3.5" />
              {pwdSaving ? 'Actualizando...' : 'Actualizar clave'}
            </button>
          </div>
        </form>
      </section>
    </aside>

    {/* Contratación del Plan */}
    <section className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm sm:p-8 lg:col-span-12">
      <div className="flex flex-col justify-between gap-2 sm:flex-row sm:items-center">
        <div>
          <div className="flex items-center gap-2">
            <CreditCard className="h-5 w-5 text-[#2E7D32]" />
            <h2 className="text-lg font-bold text-neutral-900">
              Contratación y Planes
            </h2>
          </div>
          <p className="mt-1 text-xs text-neutral-500">
            Elegí el plan que mejor se adapte al tamaño de tu vivero.
          </p>
        </div>
        {requestedPlan && (
          <div className="flex flex-wrap items-center gap-2 rounded-xl border border-green-200 bg-[#E8F5E9] px-3.5 py-2 text-xs font-semibold text-[#2E7D32]">
            <span>Solicitud pendiente: {requestedPlan}.</span>
            <a
              href={getPlanWhatsAppUrl(requestedPlan)}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1 rounded-lg bg-[#25D366] px-2.5 py-1 text-[11px] font-bold text-white hover:bg-[#20BD5A]"
            >
              <MessageCircle className="h-3.5 w-3.5" />
              Enviar por WhatsApp
            </a>
          </div>
        )}
      </div>

      {planError && (
        <div className="mt-3 rounded-xl border border-red-200 bg-red-50 px-3.5 py-2.5 text-xs font-medium text-red-700">
          {planError}
        </div>
      )}

      <div className="mt-5 grid gap-4 md:grid-cols-3">
        {PLANS.map((planItem) => {
          const isCurrent = nursery.plan === planItem.id;
          return (
            <div
              key={planItem.id}
              className={`flex flex-col justify-between rounded-2xl border p-5 transition ${
                isCurrent
                  ? 'border-[#2E7D32] bg-[#E8F5E9]/40 ring-2 ring-[#2E7D32]/15'
                  : 'border-neutral-200 bg-white'
              }`}
            >
              <div>
                <div className="flex items-center justify-between gap-2">
                  <h3 className="text-base font-bold text-neutral-900">
                    {planItem.name}
                  </h3>
                  {isCurrent && (
                    <span className="rounded-full bg-[#2E7D32] px-2.5 py-0.5 text-[11px] font-bold text-white">
                      Plan actual
                    </span>
                  )}
                </div>
                <div className="mt-1 text-sm font-semibold text-[#2E7D32]">
                  {planItem.price}
                </div>
                <p className="mt-1 text-xs text-neutral-500">
                  {planItem.subtitle}
                </p>
                <ul className="mt-4 space-y-2">
                  {planItem.features.map((feat) => (
                    <li
                      key={feat}
                      className="flex items-start gap-2 text-xs text-neutral-700"
                    >
                      <Check className="mt-0.5 h-3.5 w-3.5 shrink-0 text-[#2E7D32]" />
                      <span>{feat}</span>
                    </li>
                  ))}
                </ul>
              </div>

              <div className="mt-5">
                {isCurrent ? (
                  <button
                    type="button"
                    disabled
                    className="w-full rounded-xl border border-[#2E7D32]/30 bg-white py-2 text-xs font-semibold text-[#2E7D32] opacity-80"
                  >
                    Activo actualmente
                  </button>
                ) : planItem.id === 'free' ? (
                  <button
                    type="button"
                    disabled
                    className="w-full rounded-xl border border-neutral-200 bg-neutral-50 py-2 text-xs font-semibold text-neutral-500"
                  >
                    Plan base
                  </button>
                ) : (
                  <button
                    type="button"
                    disabled={requestingPlan}
                    onClick={() => handleRequestPlan(planItem.id, planItem.name)}
                    className="w-full rounded-xl bg-[#2E7D32] py-2 text-xs font-semibold text-white transition hover:bg-[#256628] disabled:opacity-60"
                  >
                    {requestingPlan ? 'Registrando...' : `Solicitar ${planItem.name}`}
                  </button>
                )}
              </div>
            </div>
          );
        })}
      </div>
    </section>

    {/* Sobre GreenCode */}
    <section className="lg:col-span-12 rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm">
      <div className="flex flex-wrap items-center justify-between gap-4 border-b border-neutral-100 pb-5">
        <div className="flex items-center gap-3">
          <div className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-[#2E7D32] text-white shadow-sm">
            <Leaf className="h-6 w-6" />
          </div>
          <div>
            <div className="flex flex-wrap items-center gap-2">
              <h2 className="text-lg font-bold text-neutral-900">Sobre GreenCode</h2>
              <span className="rounded-full bg-[#E8F5E9] px-2.5 py-0.5 text-[11px] font-semibold text-[#2E7D32]">
                v0.1.0
              </span>
              <span className="rounded-full border border-neutral-200 bg-neutral-50 px-2.5 py-0.5 text-[11px] font-medium text-neutral-600">
                PWA Instalable
              </span>
            </div>
            <p className="mt-0.5 text-xs text-neutral-500">
              Fichas botánicas digitales, etiquetas QR en PDF y consultas directas por WhatsApp para viveros.
            </p>
          </div>
        </div>

        <a
          href={getGeneralSupportWhatsAppUrl()}
          target="_blank"
          rel="noopener noreferrer"
          className="inline-flex items-center gap-2 rounded-xl bg-[#25D366] px-4 py-2 text-xs font-bold text-white shadow-sm transition hover:bg-[#20BD5A]"
        >
          <MessageCircle className="h-4 w-4" />
          Soporte por WhatsApp
        </a>
      </div>

      {/* Cómo funciona en 3 pasos */}
      <div className="mt-5">
        <h3 className="flex items-center gap-1.5 text-xs font-bold uppercase tracking-wider text-neutral-500">
          <Info className="h-3.5 w-3.5 text-[#2E7D32]" />
          Cómo funciona en 3 pasos
        </h3>
        <div className="mt-3 grid gap-3 md:grid-cols-3">
          <div className="rounded-2xl border border-neutral-200/80 bg-neutral-50/70 p-4">
            <span className="inline-flex h-6 w-6 items-center justify-center rounded-full bg-[#2E7D32] text-xs font-bold text-white">
              1
            </span>
            <h4 className="mt-2 text-sm font-bold text-neutral-900">Cargá tu catálogo</h4>
            <p className="mt-1 text-xs leading-relaxed text-neutral-600">
              Creá tus especies manualmente o importalas en 1 clic desde la biblioteca botánica.
            </p>
          </div>
          <div className="rounded-2xl border border-neutral-200/80 bg-neutral-50/70 p-4">
            <span className="inline-flex h-6 w-6 items-center justify-center rounded-full bg-[#2E7D32] text-xs font-bold text-white">
              2
            </span>
            <h4 className="mt-2 text-sm font-bold text-neutral-900">Imprimí planchas QR</h4>
            <p className="mt-1 text-xs leading-relaxed text-neutral-600">
              Seleccioná plantas y descargá PDFs listos para hoja A4 (3×4 / 4×6) o impresora térmica 60×40 mm.
            </p>
          </div>
          <div className="rounded-2xl border border-neutral-200/80 bg-neutral-50/70 p-4">
            <span className="inline-flex h-6 w-6 items-center justify-center rounded-full bg-[#2E7D32] text-xs font-bold text-white">
              3
            </span>
            <h4 className="mt-2 text-sm font-bold text-neutral-900">Conectá con clientes</h4>
            <p className="mt-1 text-xs leading-relaxed text-neutral-600">
              Al escanear el QR, tus clientes ven la ficha de cuidados y te escriben directo a tu WhatsApp.
            </p>
          </div>
        </div>
      </div>

      {/* Novedades y Ayuda rápida */}
      <div className="mt-6 grid gap-5 md:grid-cols-2">
        <div className="rounded-2xl border border-neutral-200 bg-neutral-50/50 p-4">
          <h3 className="flex items-center gap-1.5 text-sm font-bold text-neutral-900">
            <Sparkles className="h-4 w-4 text-[#2E7D32]" />
            Novedades recientes
          </h3>
          <ul className="mt-3 space-y-2 text-xs text-neutral-600">
            <li className="flex items-start gap-2">
              <Check className="mt-0.5 h-3.5 w-3.5 shrink-0 text-[#2E7D32]" />
              <span>App instalable (PWA) con navegación rápida y dock flotante en móviles.</span>
            </li>
            <li className="flex items-start gap-2">
              <Check className="mt-0.5 h-3.5 w-3.5 shrink-0 text-[#2E7D32]" />
              <span>Control de stock y precio por especie visible en cada ficha.</span>
            </li>
            <li className="flex items-start gap-2">
              <Check className="mt-0.5 h-3.5 w-3.5 shrink-0 text-[#2E7D32]" />
              <span>Módulos de etiquetas QR individuales con nombres propios (Plan PRO).</span>
            </li>
          </ul>
        </div>

        <div className="rounded-2xl border border-neutral-200 bg-neutral-50/50 p-4">
          <h3 className="flex items-center gap-1.5 text-sm font-bold text-neutral-900">
            <HelpCircle className="h-4 w-4 text-[#2E7D32]" />
            Preguntas frecuentes
          </h3>
          <div className="mt-3 space-y-2 text-xs text-neutral-600">
            <details className="group rounded-xl border border-neutral-200/80 bg-white px-3 py-2">
              <summary className="cursor-pointer font-semibold text-neutral-800">
                ¿Qué formato de impresión me conviene?
              </summary>
              <p className="mt-1.5 leading-relaxed text-neutral-600">
                Usá A4 (3×4 o 4×6) para imprimir en papel común o autoadhesivo en oficina, y 60×40 mm si contás con impresora térmica de etiquetas resistentes al agua.
              </p>
            </details>
            <details className="group rounded-xl border border-neutral-200/80 bg-white px-3 py-2">
              <summary className="cursor-pointer font-semibold text-neutral-800">
                ¿Cómo recibo consultas de mis clientes?
              </summary>
              <p className="mt-1.5 leading-relaxed text-neutral-600">
                Cargá tu número en &ldquo;Datos del Vivero&rdquo; con código de país (sin signos). Cada ficha QR abrirá una conversación directa con el nombre de la planta consultada.
              </p>
            </details>
          </div>
        </div>
      </div>

      {/* Legal y Privacidad */}
      <div className="mt-6 border-t border-neutral-100 pt-4">
        <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-center">
          <div className="flex flex-wrap items-center gap-3 text-xs text-neutral-500">
            <details className="group">
              <summary className="inline-flex cursor-pointer items-center gap-1 font-medium text-neutral-600 hover:text-[#2E7D32]">
                <FileText className="h-3.5 w-3.5" />
                Términos y Privacidad
              </summary>
              <p className="mt-2 max-w-2xl rounded-xl border border-neutral-200 bg-neutral-50 p-3 text-[11px] leading-relaxed text-neutral-600">
                GreenCode almacena únicamente los datos del vivero necesarios para mostrar tus fichas públicas, generar códigos QR y registrar métricas agregadas de escaneos y clics a WhatsApp. No compartimos ni vendemos información de contacto a terceros. Podés actualizar o eliminar tus datos en cualquier momento desde esta pantalla o solicitándolo a soporte.
              </p>
            </details>
          </div>
          <p className="text-[11px] text-neutral-400">
            © 2026 GreenCode · Plataforma para viveros
          </p>
        </div>
      </div>
    </section>
  </div>
  );
}
