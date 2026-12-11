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
  Phone,
  Save,
  ShieldCheck,
  Sparkles,
  Upload,
  X,
} from 'lucide-react';
import { createClient } from '@/lib/supabase/client';
import {
  buildSupportRenewWhatsAppUrl,
  formatPlanDate,
  getEffectivePlan,
  getPlanDaysRemaining,
  isPlanExpired,
} from '@/lib/plan';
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
  const [legalModal, setLegalModal] = useState<'terms' | 'privacy' | null>(null);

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
              style={{
                backgroundColor: isPlanExpired(nursery) ? '#DC2626' : brandColor,
              }}
            >
              {isPlanExpired(nursery)
                ? `${nursery.plan.toUpperCase()} (VENCIDO)`
                : nursery.plan.toUpperCase()}
            </span>
          </div>
          {nursery.plan !== 'free' && nursery.plan_expires_at && (
            <div className="mt-2 flex items-center justify-between text-xs text-neutral-500">
              <span>{isPlanExpired(nursery) ? 'Venció el' : 'Vence el'}</span>
              <span
                className={`font-semibold ${
                  isPlanExpired(nursery)
                    ? 'text-red-600'
                    : (getPlanDaysRemaining(nursery.plan_expires_at) ?? 99) <= 5
                    ? 'text-amber-600'
                    : 'text-neutral-800'
                }`}
              >
                {formatPlanDate(nursery.plan_expires_at)}
              </span>
            </div>
          )}
          <div className="mt-2 flex items-center justify-between text-xs text-neutral-500">
            <span>Especies cargadas</span>
            <span className="font-semibold text-neutral-800">
              {getEffectivePlan(nursery) === 'free'
                ? `${plantCount} / 10`
                : `${plantCount} (Ilimitadas)`}
            </span>
          </div>
          {nursery.plan !== 'free' &&
            (isPlanExpired(nursery) ||
              ((getPlanDaysRemaining(nursery.plan_expires_at) ?? 99) <= 5)) && (
              <a
                href={buildSupportRenewWhatsAppUrl({
                  nurseryId: nursery.id,
                  nurseryName: nursery.name,
                  plan: nursery.plan,
                  email: userEmail,
                })}
                target="_blank"
                rel="noopener noreferrer"
                className="mt-3 flex w-full items-center justify-center gap-1.5 rounded-xl bg-[#25D366] py-2 text-xs font-bold text-white transition hover:bg-[#20BD5A]"
              >
                <MessageCircle className="h-3.5 w-3.5" />
                Renovar Plan por WhatsApp
              </a>
            )}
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

        <div className="flex flex-wrap items-center gap-2.5">
          <a
            href="tel:+5492235269826"
            className="inline-flex items-center gap-1.5 rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-xs font-semibold text-neutral-700 transition hover:border-[#2E7D32]/40 hover:bg-[#E8F5E9]/60 hover:text-[#2E7D32]"
          >
            <Phone className="h-3.5 w-3.5 text-[#2E7D32]" />
            <span>+549-223-526-9826</span>
          </a>
          <a
            href="mailto:danielsosa15@hotmail.com"
            className="inline-flex items-center gap-1.5 rounded-xl border border-neutral-200 bg-neutral-50 px-3 py-2 text-xs font-semibold text-neutral-700 transition hover:border-[#2E7D32]/40 hover:bg-[#E8F5E9]/60 hover:text-[#2E7D32]"
          >
            <Mail className="h-3.5 w-3.5 text-[#2E7D32]" />
            <span>danielsosa15@hotmail.com</span>
          </a>
        </div>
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
          <div className="flex flex-wrap items-center gap-4 text-xs text-neutral-500">
            <button
              type="button"
              onClick={() => setLegalModal('terms')}
              className="inline-flex cursor-pointer items-center gap-1.5 font-medium text-neutral-600 transition hover:text-[#2E7D32]"
            >
              <FileText className="h-3.5 w-3.5" />
              Términos y Condiciones
            </button>
            <button
              type="button"
              onClick={() => setLegalModal('privacy')}
              className="inline-flex cursor-pointer items-center gap-1.5 font-medium text-neutral-600 transition hover:text-[#2E7D32]"
            >
              <ShieldCheck className="h-3.5 w-3.5" />
              Política de Privacidad y Datos
            </button>
          </div>
          <p className="text-[11px] text-neutral-400">
            © 2026 GreenCode · Plataforma para viveros
          </p>
        </div>
      </div>
    </section>

    {/* Modal Legal: Términos y Política de Privacidad */}
    {legalModal && (
      <div
        className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4 backdrop-blur-xs"
        onClick={() => setLegalModal(null)}
      >
        <div
          role="dialog"
          aria-modal="true"
          aria-label={
            legalModal === 'terms'
              ? 'Términos y Condiciones de Uso'
              : 'Política de Privacidad y Tratamiento de Datos'
          }
          className="flex max-h-[85vh] w-full max-w-2xl flex-col overflow-hidden rounded-3xl border border-neutral-200 bg-white shadow-2xl"
          onClick={(e) => e.stopPropagation()}
        >
          <div className="flex items-center justify-between gap-3 border-b border-neutral-100 px-6 py-4">
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={() => setLegalModal('terms')}
                className={`rounded-xl px-3 py-1.5 text-xs font-semibold transition ${
                  legalModal === 'terms'
                    ? 'bg-[#2E7D32] text-white'
                    : 'bg-neutral-100 text-neutral-600 hover:bg-neutral-200'
                }`}
              >
                Términos de Uso
              </button>
              <button
                type="button"
                onClick={() => setLegalModal('privacy')}
                className={`rounded-xl px-3 py-1.5 text-xs font-semibold transition ${
                  legalModal === 'privacy'
                    ? 'bg-[#2E7D32] text-white'
                    : 'bg-neutral-100 text-neutral-600 hover:bg-neutral-200'
                }`}
              >
                Privacidad y Datos
              </button>
            </div>
            <button
              type="button"
              onClick={() => setLegalModal(null)}
              aria-label="Cerrar"
              className="rounded-xl p-1.5 text-neutral-400 transition hover:bg-neutral-100 hover:text-neutral-700"
            >
              <X className="h-5 w-5" />
            </button>
          </div>

          <div className="overflow-y-auto px-6 py-5 text-xs leading-relaxed text-neutral-600 space-y-4">
            {legalModal === 'terms' ? (
              <>
                <div>
                  <h3 className="text-base font-bold text-neutral-900">
                    Términos y Condiciones de Uso de GreenCode
                  </h3>
                  <p className="mt-0.5 text-[11px] text-neutral-400">
                    Última actualización: diciembre de 2026
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">1. Objeto y Aceptación</h4>
                  <p>
                    El acceso y uso de la plataforma GreenCode (incluyendo su aplicación web y versión PWA instalable) implica la aceptación plena de los presentes Términos y Condiciones. GreenCode provee herramientas digitales para la gestión de catálogos botánicos, generación de fichas públicas, impresión de etiquetas con códigos QR y visualización de estadísticas de interacción para viveros y comercios afines.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">2. Cuenta y Responsabilidad del Titular</h4>
                  <p>
                    El usuario es responsable de mantener la confidencialidad de sus credenciales de acceso y de toda actividad realizada bajo su cuenta. El vivero garantiza que la información cargada —incluyendo nombres comerciales, precios, stock, fotografías, descripciones y número de WhatsApp— es veraz, lícita y no infringe derechos de propiedad intelectual o de imagen de terceros.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">3. Planes, Límites y Disponibilidad</h4>
                  <p>
                    GreenCode ofrece modalidades gratuitas (Plan FREE, con límites operativos de especies activas) y planes pagos (Plan PRO y Enterprise) sujetos a las condiciones vigentes al momento de su contratación. GreenCode realiza esfuerzos razonables para mantener la disponibilidad continua del servicio, pudiendo efectuar mantenimientos programados o actualizaciones de mejora sin previo aviso cuando sea necesario por razones técnicas o de seguridad.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">4. Propiedad Intelectual</h4>
                  <p>
                    El software, diseño de interfaz, marca GreenCode, estructura de datos y el catálogo botánico maestro base pertenecen a sus respectivos titulares y están protegidos por la normativa de propiedad intelectual vigente. Las fotografías, logotipos y textos propios incorporados por cada vivero continúan siendo de su exclusiva titularidad, otorgando a GreenCode una licencia limitada únicamente para alojarlos y exhibirlos en las fichas públicas asociadas a sus códigos QR.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">5. Limitación de Responsabilidad</h4>
                  <p>
                    La información botánica provista en la biblioteca tiene carácter orientativo y educativo; GreenCode no garantiza resultados agronómicos ni asume responsabilidad por el estado fitosanitario de las plantas comercializadas, por transacciones celebradas entre el vivero y sus clientes a través de WhatsApp o fuera de la plataforma, ni por interrupciones atribuibles a proveedores externos de conectividad, mensajería o impresión.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">6. Modificaciones y Baja</h4>
                  <p>
                    GreenCode podrá actualizar estos términos para reflejar cambios funcionales o normativos, comunicando las modificaciones relevantes dentro de la plataforma. El usuario puede solicitar la suspensión o baja definitiva de su cuenta en cualquier momento a través de los canales de soporte habilitados.
                  </p>
                </div>
              </>
            ) : (
              <>
                <div>
                  <h3 className="text-base font-bold text-neutral-900">
                    Política de Privacidad y Tratamiento de Datos
                  </h3>
                  <p className="mt-0.5 text-[11px] text-neutral-400">
                    Última actualización: diciembre de 2026
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">1. Datos que Recopilamos</h4>
                  <p>
                    Para operar el servicio de forma segura y funcional, GreenCode recopila y trata únicamente las siguientes categorías de información:
                  </p>
                  <ul className="list-disc space-y-1 pl-5">
                    <li>
                      <strong>Datos de cuenta y autenticación:</strong> dirección de correo electrónico e identificadores de sesión necesarios para validar el acceso del titular.
                    </li>
                    <li>
                      <strong>Datos comerciales del vivero:</strong> nombre del establecimiento, logotipo, color de marca, número de WhatsApp de contacto, catálogo de especies, imágenes, precios y stock cargados voluntariamente.
                    </li>
                    <li>
                      <strong>Métricas de interacción (visitantes de QR):</strong> registros técnicos agregados de escaneos de códigos QR y clics hacia el botón de WhatsApp asociados a cada ficha, sin requerir registro ni recopilar datos personales identificatorios (como nombre, teléfono o ubicación GPS) de los clientes finales que escanean una etiqueta.
                    </li>
                  </ul>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">2. Finalidad del Tratamiento</h4>
                  <p>
                    Los datos se utilizan exclusivamente para: (a) autenticar y administrar la cuenta del vivero; (b) generar y mostrar las fichas públicas accesibles mediante códigos QR; (c) emitir planchas de etiquetas en formato PDF; (d) elaborar estadísticas de escaneos y conversión para el propio vivero; y (e) brindar soporte técnico, gestionar solicitudes de plan y mejorar la estabilidad de la plataforma.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">3. Visibilidad Pública y Terceros</h4>
                  <p>
                    La información configurada en las fichas de plantas (nombre del vivero, logotipo, número de WhatsApp y catálogo activo) es visible públicamente para cualquier persona que escanee el código QR correspondiente, con el fin de facilitar consultas comerciales. GreenCode <strong>no vende, alquila ni cede</strong> bases de datos ni información de contacto a terceros con fines publicitarios. Solo se utilizan proveedores de infraestructura en la nube, almacenamiento y autenticación estrictamente necesarios para la prestación técnica del servicio.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">4. Almacenamiento, Seguridad y Cookies Técnicas</h4>
                  <p>
                    La información se aloja en infraestructura en la nube con cifrado en tránsito (HTTPS/TLS) y políticas de control de acceso aisladas por cuenta de vivero. La plataforma utiliza almacenamiento local y cookies estrictamente técnicas para mantener la sesión iniciada y habilitar las funciones de aplicación web progresiva (PWA), sin emplear cookies de rastreo publicitario de terceros.
                  </p>
                </div>

                <div className="space-y-1">
                  <h4 className="font-bold text-neutral-800">5. Conservación y Derechos del Titular</h4>
                  <p>
                    Los datos se conservan mientras la cuenta permanezca activa o resulten necesarios para cumplir obligaciones legales y operativas. Como titular de los datos, podés ejercer en todo momento tus derechos de acceso, rectificación, actualización y supresión editando la información directamente desde este panel de Configuración o solicitando la eliminación integral de tu cuenta mediante nuestro canal de soporte por WhatsApp.
                  </p>
                </div>
              </>
            )}
          </div>

          <div className="flex items-center justify-end border-t border-neutral-100 bg-neutral-50 px-6 py-3">
            <button
              type="button"
              onClick={() => setLegalModal(null)}
              className="rounded-xl bg-[#2E7D32] px-4 py-2 text-xs font-semibold text-white transition hover:bg-[#256628]"
            >
              Entendido
            </button>
          </div>
        </div>
      </div>
    )}
  </div>
  );
}
