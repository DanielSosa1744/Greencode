'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import Link from 'next/link';
import {
  CheckCircle2,
  Crown,
  FileText,
  MessageCircle,
  Printer,
  Search,
  ShieldCheck,
  XCircle,
  ArrowLeft,
} from 'lucide-react';
import { formatPlanDate, getPlanDaysRemaining } from '@/lib/plan';

export interface AdminNurseryRow {
  id: string;
  name: string;
  slug: string;
  plan: 'free' | 'pro' | 'enterprise';
  plan_expires_at?: string | null;
  whatsapp_phone: string | null;
  proper_names_enabled: boolean;
  created_at: string;
  owner_email: string | null;
  plant_count: number;
  scan_count: number;
  whatsapp_count: number;
}

export interface AdminPlanRequestRow {
  id: string;
  nursery_id: string;
  nursery_name: string;
  current_plan: 'free' | 'pro' | 'enterprise';
  requested_plan: 'pro' | 'enterprise';
  contact_email: string | null;
  status: 'pending' | 'approved' | 'rejected';
  created_at: string;
}

export interface AdminPrintRequestRow {
  id: string;
  nursery_id: string;
  nursery_name: string;
  proper_names_enabled: boolean;
  layout: '3x4' | '4x6' | '30x40' | 'thermal_60x40';
  mode: 'once' | 'fill_page' | 'copies';
  copies_per_plant: number;
  plant_count: number;
  total_labels: number;
  note: string | null;
  status: 'pending' | 'printed' | 'rejected';
  created_at: string;
  processed_at: string | null;
}

export interface AdminOverviewData {
  nurseries: AdminNurseryRow[];
  plan_requests: AdminPlanRequestRow[];
  print_requests?: AdminPrintRequestRow[];
  totals: {
    total_nurseries: number;
    pro_nurseries: number;
    enterprise_nurseries: number;
    total_plants: number;
    total_scans: number;
    total_whatsapp_clicks: number;
    pending_requests: number;
    pending_print_requests?: number;
  };
}

interface AdminClientProps {
  initialData: AdminOverviewData;
  adminEmail: string;
}

export function AdminClient({ initialData, adminEmail }: AdminClientProps) {
  const router = useRouter();
  const [data, setData] = useState<AdminOverviewData>(initialData);
  const [query, setQuery] = useState('');
  const [busyId, setBusyId] = useState<string | null>(null);
  const [feedback, setFeedback] = useState<string | null>(null);

  const filteredNurseries = data.nurseries.filter((n) => {
    const q = query.trim().toLowerCase();
    if (!q) return true;
    return (
      n.name.toLowerCase().includes(q) ||
      (n.owner_email || '').toLowerCase().includes(q) ||
      n.id.toLowerCase().includes(q)
    );
  });

  const handlePlanAction = async (params: {
    nurseryId: string;
    plan: 'free' | 'pro' | 'enterprise';
    requestId?: string;
    requestStatus?: 'approved' | 'rejected';
    extendDays?: number;
  }) => {
    setBusyId(params.requestId || params.nurseryId);
    setFeedback(null);
    try {
      const res = await fetch('/api/admin/plan', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(params),
      });
      const json = await res.json();
      if (!res.ok) throw new Error(json?.error || 'Error actualizando plan');

      setData((prev) => {
        const nextNurseries =
          params.requestStatus === 'rejected'
            ? prev.nurseries
            : prev.nurseries.map((n) =>
                n.id === params.nurseryId
                  ? {
                      ...n,
                      plan: params.plan,
                      plan_expires_at:
                        json?.plan_expires_at !== undefined
                          ? json.plan_expires_at
                          : n.plan_expires_at,
                    }
                  : n
              );

        const nextRequests = prev.plan_requests.map((r) => {
          if (params.requestId && r.id === params.requestId) {
            return { ...r, status: params.requestStatus || 'approved' };
          }
          if (
            !params.requestId &&
            r.nursery_id === params.nurseryId &&
            r.status === 'pending' &&
            params.requestStatus !== 'rejected'
          ) {
            return { ...r, status: 'approved' as const };
          }
          return r;
        });

        return {
          ...prev,
          nurseries: nextNurseries,
          plan_requests: nextRequests,
          totals: {
            ...prev.totals,
            pro_nurseries: nextNurseries.filter((n) => n.plan === 'pro').length,
            enterprise_nurseries: nextNurseries.filter(
              (n) => n.plan === 'enterprise'
            ).length,
            pending_requests: nextRequests.filter((r) => r.status === 'pending')
              .length,
          },
        };
      });

      setFeedback(
        params.requestStatus === 'rejected'
          ? 'Solicitud rechazada.'
          : `Plan actualizado a ${params.plan.toUpperCase()} correctamente.`
      );
      router.refresh();
    } catch (err) {
      alert(err instanceof Error ? err.message : 'Error actualizando plan');
    } finally {
      setBusyId(null);
    }
  };

  const handlePrintRequestAction = async (
    reqItem: AdminPrintRequestRow,
    action: 'print' | 'reject'
  ) => {
    setBusyId(reqItem.id);
    setFeedback(null);
    try {
      const res = await fetch('/api/admin/print-requests', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ requestId: reqItem.id, action }),
      });

      if (!res.ok) {
        const errJson = await res.json().catch(() => null);
        throw new Error(errJson?.error || 'Error procesando solicitud de impresión');
      }

      if (action === 'print') {
        const blob = await res.blob();
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = `greencode-${reqItem.nursery_name.toLowerCase().replace(/[^a-z0-9]+/g, '-')}-${reqItem.layout}.pdf`;
        a.click();
        URL.revokeObjectURL(url);
      }

      setData((prev) => ({
        ...prev,
        print_requests: (prev.print_requests || []).map((r) =>
          r.id === reqItem.id
            ? {
                ...r,
                status: action === 'print' ? 'printed' : 'rejected',
                processed_at: new Date().toISOString(),
              }
            : r
        ),
        totals: {
          ...prev.totals,
          pending_print_requests: Math.max(
            0,
            (prev.totals.pending_print_requests || 0) -
              (reqItem.status === 'pending' ? 1 : 0)
          ),
        },
      }));

      setFeedback(
        action === 'print'
          ? `PDF generado para ${reqItem.nursery_name} (${reqItem.total_labels} etiquetas, respetando su vivero).`
          : `Solicitud de impresión de ${reqItem.nursery_name} rechazada.`
      );
      router.refresh();
    } catch (err) {
      setFeedback(err instanceof Error ? err.message : 'Error inesperado');
    } finally {
      setBusyId(null);
    }
  };

  return (
    <div className="min-h-screen w-full overflow-x-hidden bg-[#F5F5F5] text-[#333333]">
      <header className="sticky top-0 z-30 w-full border-b border-neutral-200 bg-white/95 backdrop-blur">
        <div className="flex w-full flex-wrap items-center justify-between gap-3 px-4 py-3 sm:px-6 lg:px-8">
          <div className="flex items-center gap-3">
            <div className="grid h-9 w-9 place-items-center rounded-xl bg-neutral-900 text-white">
              <Crown className="h-5 w-5" />
            </div>
            <div>
              <div className="text-base font-bold text-neutral-900">
                GreenCode Manager
              </div>
              <div className="text-[11px] font-medium text-neutral-500">
                Sesión: {adminEmail}
              </div>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <Link
              href="/admin/folleto"
              className="inline-flex items-center gap-1.5 rounded-xl border border-[#2E7D32]/30 bg-[#E8F5E9] px-3.5 py-2 text-xs font-semibold text-[#2E7D32] transition hover:bg-[#d8eedb]"
            >
              <FileText className="h-4 w-4" />
              Folleto A5
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex items-center gap-1.5 rounded-xl border border-neutral-200 bg-white px-3.5 py-2 text-xs font-semibold text-neutral-700 transition hover:bg-neutral-50"
            >
              <ArrowLeft className="h-4 w-4" />
              Volver al Panel
            </Link>
          </div>
        </div>
      </header>

      <main className="w-full px-4 py-6 sm:px-6 lg:px-8">
        {feedback && (
          <div className="mb-5 flex items-center gap-2 rounded-2xl border border-green-200 bg-[#E8F5E9] px-4 py-3 text-xs font-semibold text-[#2E7D32]">
            <ShieldCheck className="h-4 w-4" />
            {feedback}
          </div>
        )}

        {/* KPIs Globales */}
        <div className="mb-6 grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-6">
          <div className="rounded-2xl border border-neutral-200 bg-white p-4 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">Viveros</div>
            <div className="mt-1 text-2xl font-bold text-neutral-900">
              {data.totals.total_nurseries}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-4 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Abonados PRO / ENT
            </div>
            <div className="mt-1 text-2xl font-bold text-[#2E7D32]">
              {data.totals.pro_nurseries + data.totals.enterprise_nurseries}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-4 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Solicitudes Pend.
            </div>
            <div className="mt-1 text-2xl font-bold text-amber-600">
              {data.totals.pending_requests}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-4 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Especies Totales
            </div>
            <div className="mt-1 text-2xl font-bold text-neutral-900">
              {data.totals.total_plants}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-4 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Escaneos Globales
            </div>
            <div className="mt-1 text-2xl font-bold text-[#2E7D32]">
              {data.totals.total_scans}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-4 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Clics WhatsApp
            </div>
            <div className="mt-1 text-2xl font-bold text-[#2E7D32]">
              {data.totals.total_whatsapp_clicks}
            </div>
          </div>
        </div>

        {/* Solicitudes de Impresión de Etiquetas */}
        <section className="mb-6 rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div>
              <h2 className="text-lg font-bold text-neutral-900">
                Solicitudes de Impresión
              </h2>
              <p className="mt-1 text-xs text-neutral-500">
                Generá el PDF usando las plantas, WhatsApp y nombres propios del vivero solicitante.
              </p>
            </div>
            {(data.totals.pending_print_requests ?? 0) > 0 && (
              <span className="rounded-full bg-amber-100 px-3 py-1 text-xs font-bold text-amber-800">
                {data.totals.pending_print_requests} pendiente(s)
              </span>
            )}
          </div>

          {(data.print_requests || []).length === 0 ? (
            <div className="mt-4 rounded-2xl border border-dashed border-neutral-200 p-6 text-center text-xs text-neutral-500">
              Todavía no hay solicitudes de impresión de viveros.
            </div>
          ) : (
            <div className="mt-4 space-y-2.5">
              {(data.print_requests || []).map((reqItem) => {
                const layoutLabel =
                  reqItem.layout === '30x40'
                    ? 'A4 (30×40 mm)'
                    : reqItem.layout === '4x6'
                    ? 'A4 (4×6)'
                    : reqItem.layout === 'thermal_60x40'
                    ? 'Térmica 60×40 mm'
                    : 'A4 (3×4)';

                return (
                  <div
                    key={reqItem.id}
                    className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-neutral-200 p-4"
                  >
                    <div>
                      <div className="flex flex-wrap items-center gap-2">
                        <span className="text-sm font-bold text-neutral-900">
                          {reqItem.nursery_name}
                        </span>
                        <span className="rounded-full bg-[#E8F5E9] px-2.5 py-0.5 text-[11px] font-bold text-[#2E7D32]">
                          {layoutLabel} · {reqItem.total_labels} etiqueta(s)
                        </span>
                        <span
                          className={`rounded-full px-2.5 py-0.5 text-[11px] font-semibold ${
                            reqItem.status === 'printed'
                              ? 'bg-emerald-100 text-emerald-800'
                              : reqItem.status === 'rejected'
                              ? 'bg-red-100 text-red-700'
                              : 'bg-amber-100 text-amber-800'
                          }`}
                        >
                          {reqItem.status === 'printed'
                            ? 'Impresa'
                            : reqItem.status === 'rejected'
                            ? 'Rechazada'
                            : 'Pendiente'}
                        </span>
                      </div>
                      <div className="mt-1 text-xs text-neutral-500">
                        {reqItem.plant_count} especie(s) ·{' '}
                        {reqItem.proper_names_enabled
                          ? 'Con nombres propios del vivero'
                          : 'QR estándar'}
                        {reqItem.note ? ` · Nota: "${reqItem.note}"` : ''}
                      </div>
                    </div>

                    {reqItem.status === 'pending' && (
                      <div className="flex items-center gap-2">
                        <button
                          type="button"
                          disabled={busyId === reqItem.id}
                          onClick={() => handlePrintRequestAction(reqItem, 'print')}
                          className="inline-flex items-center gap-1.5 rounded-xl bg-[#2E7D32] px-3.5 py-2 text-xs font-semibold text-white transition hover:bg-[#256628] disabled:opacity-50"
                        >
                          <Printer className="h-3.5 w-3.5" />
                          {busyId === reqItem.id
                            ? 'Generando...'
                            : 'Generar y descargar PDF'}
                        </button>
                        <button
                          type="button"
                          disabled={busyId === reqItem.id}
                          onClick={() => handlePrintRequestAction(reqItem, 'reject')}
                          className="inline-flex items-center gap-1.5 rounded-xl border border-red-200 bg-white px-3 py-2 text-xs font-semibold text-red-600 transition hover:bg-red-50 disabled:opacity-50"
                        >
                          <XCircle className="h-3.5 w-3.5" />
                          Rechazar
                        </button>
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          )}
        </section>

        {/* Solicitudes de Cambio de Plan */}
        <section className="mb-6 rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm">
          <h2 className="text-lg font-bold text-neutral-900">
            Solicitudes de Cambio de Plan
          </h2>
          <p className="mt-1 text-xs text-neutral-500">
            Aprobá en 1 clic cuando confirmes el pago del vivero.
          </p>

          {data.plan_requests.length === 0 ? (
            <div className="mt-4 rounded-2xl border border-dashed border-neutral-200 p-6 text-center text-xs text-neutral-500">
              Todavía no hay solicitudes de cambio de plan.
            </div>
          ) : (
            <div className="mt-4 space-y-2.5">
              {data.plan_requests.map((req) => (
                <div
                  key={req.id}
                  className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-neutral-200 p-4"
                >
                  <div>
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="text-sm font-bold text-neutral-900">
                        {req.nursery_name}
                      </span>
                      <span className="rounded-full bg-[#E8F5E9] px-2.5 py-0.5 text-[11px] font-bold text-[#2E7D32]">
                        Pide {req.requested_plan.toUpperCase()}
                      </span>
                      <span
                        className={`rounded-full px-2.5 py-0.5 text-[11px] font-semibold ${
                          req.status === 'approved'
                            ? 'bg-emerald-100 text-emerald-800'
                            : req.status === 'rejected'
                            ? 'bg-red-100 text-red-700'
                            : 'bg-amber-100 text-amber-800'
                        }`}
                      >
                        {req.status === 'approved'
                          ? 'Aprobada'
                          : req.status === 'rejected'
                          ? 'Rechazada'
                          : 'Pendiente'}
                      </span>
                    </div>
                    <div className="mt-1 text-xs text-neutral-500">
                      {req.contact_email || 'Sin email'} · Plan actual:{' '}
                      <strong>{req.current_plan.toUpperCase()}</strong>
                    </div>
                  </div>

                  {req.status === 'pending' && (
                    <div className="flex items-center gap-2">
                      <button
                        type="button"
                        disabled={busyId === req.id}
                        onClick={() =>
                          handlePlanAction({
                            nurseryId: req.nursery_id,
                            plan: req.requested_plan,
                            requestId: req.id,
                            requestStatus: 'approved',
                            extendDays: 30,
                          })
                        }
                        className="inline-flex items-center gap-1.5 rounded-xl bg-[#2E7D32] px-3.5 py-2 text-xs font-semibold text-white transition hover:bg-[#256628] disabled:opacity-50"
                      >
                        <CheckCircle2 className="h-3.5 w-3.5" />
                        Aprobar {req.requested_plan.toUpperCase()}
                      </button>
                      <button
                        type="button"
                        disabled={busyId === req.id}
                        onClick={() =>
                          handlePlanAction({
                            nurseryId: req.nursery_id,
                            plan: req.current_plan,
                            requestId: req.id,
                            requestStatus: 'rejected',
                          })
                        }
                        className="inline-flex items-center gap-1.5 rounded-xl border border-red-200 bg-white px-3 py-2 text-xs font-semibold text-red-600 transition hover:bg-red-50 disabled:opacity-50"
                      >
                        <XCircle className="h-3.5 w-3.5" />
                        Rechazar
                      </button>
                    </div>
                  )}
                </div>
              ))}
            </div>
          )}
        </section>

        {/* Listado de Viveros Abonados */}
        <section className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm">
          <div className="mb-4 flex flex-col justify-between gap-3 sm:flex-row sm:items-center">
            <div>
              <h2 className="text-lg font-bold text-neutral-900">
                Viveros Registrados ({filteredNurseries.length})
              </h2>
              <p className="text-xs text-neutral-500">
                Podés cambiar el plan de cualquier vivero directamente desde aquí.
              </p>
            </div>
            <div className="relative w-full sm:max-w-xs">
              <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-neutral-400" />
              <input
                type="text"
                value={query}
                onChange={(e) => setQuery(e.target.value)}
                placeholder="Buscar por vivero, email o ID..."
                className="w-full rounded-xl border border-neutral-200 bg-neutral-50 py-2 pl-9 pr-3 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
              />
            </div>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full min-w-[720px] text-left text-sm">
              <thead>
                <tr className="border-b border-neutral-200 text-xs font-semibold uppercase tracking-wider text-neutral-400">
                  <th className="py-3 pr-4">Vivero</th>
                  <th className="py-3 pr-4">Email</th>
                  <th className="py-3 pr-4">Especies</th>
                  <th className="py-3 pr-4">Escaneos</th>
                  <th className="py-3 pr-4">WhatsApp</th>
                  <th className="py-3 pr-4">Plan</th>
                  <th className="py-3 pr-4">Vencimiento</th>
                  <th className="py-3">Renovación / Cobro</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-neutral-100">
                {filteredNurseries.map((n) => {
                  const daysLeft = getPlanDaysRemaining(n.plan_expires_at);
                  const isExpired = n.plan !== 'free' && daysLeft !== null && daysLeft < 0;
                  const isExpiringSoon = n.plan !== 'free' && daysLeft !== null && daysLeft >= 0 && daysLeft <= 5;
                  const cleanPhone = (n.whatsapp_phone || '').replace(/\D/g, '');
                  const renewMsg = encodeURIComponent(
                    `Hola ${n.name}! Te escribimos de GreenCode para recordarte la renovación de tu Plan ${n.plan.toUpperCase()}${
                      n.plan_expires_at ? ` (vencimiento: ${formatPlanDate(n.plan_expires_at)})` : ''
                    }. Avisanos cuando realices el pago así te extendemos el servicio.`
                  );
                  const renewUrl = cleanPhone
                    ? `https://wa.me/${cleanPhone}?text=${renewMsg}`
                    : `https://wa.me/?text=${renewMsg}`;

                  return (
                  <tr key={n.id} className="hover:bg-neutral-50/70">
                    <td className="py-3 pr-4">
                      <div className="font-bold text-neutral-900">{n.name}</div>
                      <div className="text-[11px] text-neutral-400">
                        {n.id}
                      </div>
                    </td>
                    <td className="py-3 pr-4 text-xs text-neutral-600">
                      {n.owner_email || '—'}
                    </td>
                    <td className="py-3 pr-4 font-semibold">{n.plant_count}</td>
                    <td className="py-3 pr-4 font-semibold text-[#2E7D32]">
                      {n.scan_count}
                    </td>
                    <td className="py-3 pr-4 font-semibold text-[#2E7D32]">
                      {n.whatsapp_count}
                    </td>
                    <td className="py-3 pr-4">
                      <select
                        value={n.plan}
                        disabled={busyId === n.id}
                        onChange={(e) =>
                          handlePlanAction({
                            nurseryId: n.id,
                            plan: e.target.value as 'free' | 'pro' | 'enterprise',
                          })
                        }
                        className="rounded-xl border border-neutral-200 bg-white px-3 py-1.5 text-xs font-semibold text-neutral-800 outline-none focus:border-[#2E7D32]"
                      >
                        <option value="free">FREE</option>
                        <option value="pro">PRO</option>
                        <option value="enterprise">ENTERPRISE</option>
                      </select>
                    </td>
                    <td className="py-3 pr-4 text-xs">
                      {n.plan === 'free' ? (
                        <span className="text-neutral-400">—</span>
                      ) : !n.plan_expires_at ? (
                        <span className="rounded-full bg-neutral-100 px-2.5 py-0.5 text-[11px] font-medium text-neutral-600">
                          Sin vencimiento
                        </span>
                      ) : isExpired ? (
                        <span className="rounded-full bg-red-100 px-2.5 py-0.5 text-[11px] font-bold text-red-700">
                          Vencido ({formatPlanDate(n.plan_expires_at)})
                        </span>
                      ) : isExpiringSoon ? (
                        <span className="rounded-full bg-amber-100 px-2.5 py-0.5 text-[11px] font-bold text-amber-800">
                          Vence en {daysLeft}d ({formatPlanDate(n.plan_expires_at)})
                        </span>
                      ) : (
                        <span className="rounded-full bg-emerald-100 px-2.5 py-0.5 text-[11px] font-semibold text-emerald-800">
                          {formatPlanDate(n.plan_expires_at)} ({daysLeft}d)
                        </span>
                      )}
                    </td>
                    <td className="py-3">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <button
                          type="button"
                          disabled={busyId === n.id}
                          onClick={() =>
                            handlePlanAction({
                              nurseryId: n.id,
                              plan: n.plan === 'free' ? 'pro' : n.plan,
                              extendDays: 30,
                            })
                          }
                          title="Extender 30 días"
                          className="rounded-lg border border-neutral-200 bg-white px-2 py-1 text-[11px] font-semibold text-neutral-700 transition hover:bg-neutral-50 disabled:opacity-50"
                        >
                          +30d
                        </button>
                        <button
                          type="button"
                          disabled={busyId === n.id}
                          onClick={() =>
                            handlePlanAction({
                              nurseryId: n.id,
                              plan: n.plan === 'free' ? 'pro' : n.plan,
                              extendDays: 365,
                            })
                          }
                          title="Extender 1 año"
                          className="rounded-lg border border-neutral-200 bg-white px-2 py-1 text-[11px] font-semibold text-neutral-700 transition hover:bg-neutral-50 disabled:opacity-50"
                        >
                          +1a
                        </button>
                        <a
                          href={renewUrl}
                          target="_blank"
                          rel="noopener noreferrer"
                          title="Enviar recordatorio de cobro por WhatsApp"
                          className="inline-flex items-center gap-1 rounded-lg bg-[#25D366] px-2.5 py-1 text-[11px] font-bold text-white transition hover:bg-[#20BD5A]"
                        >
                          <MessageCircle className="h-3 w-3" />
                          Cobrar
                        </a>
                      </div>
                    </td>
                  </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        </section>
      </main>
    </div>
  );
}
