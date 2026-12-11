import type { Nursery } from '@/types/database';

const MS_PER_DAY = 1000 * 60 * 60 * 24;

export function isPlanExpired(
  nursery: Pick<Nursery, 'plan' | 'plan_expires_at'>
): boolean {
  if (nursery.plan === 'free' || !nursery.plan_expires_at) {
    return false;
  }
  const expiresAt = new Date(nursery.plan_expires_at).getTime();
  if (Number.isNaN(expiresAt)) return false;
  return expiresAt < Date.now();
}

export function getEffectivePlan(
  nursery: Pick<Nursery, 'plan' | 'plan_expires_at'>
): 'free' | 'pro' | 'enterprise' {
  return isPlanExpired(nursery) ? 'free' : nursery.plan;
}

export function getPlanDaysRemaining(
  planExpiresAt?: string | null
): number | null {
  if (!planExpiresAt) return null;
  const expiresAt = new Date(planExpiresAt).getTime();
  if (Number.isNaN(expiresAt)) return null;
  return Math.ceil((expiresAt - Date.now()) / MS_PER_DAY);
}

export function formatPlanDate(dateIso?: string | null): string {
  if (!dateIso) return '—';
  const d = new Date(dateIso);
  if (Number.isNaN(d.getTime())) return '—';
  return d.toLocaleDateString('es-AR', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
  });
}

export function buildSupportRenewWhatsAppUrl(params: {
  nurseryId: string;
  nurseryName: string;
  plan: string;
  email?: string;
}): string {
  const supportPhone = (
    process.env.NEXT_PUBLIC_SUPPORT_WHATSAPP || ''
  ).replace(/\D/g, '');
  const msg = encodeURIComponent(
    `Hola! Quiero renovar el Plan ${params.plan.toUpperCase()} para mi vivero "${params.nurseryName}" (Email: ${params.email || 'N/A'}, ID: ${params.nurseryId}).`
  );
  return supportPhone
    ? `https://wa.me/${supportPhone}?text=${msg}`
    : `https://wa.me/?text=${msg}`;
}
