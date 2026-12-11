'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import {
  Leaf,
  LayoutGrid,
  BarChart3,
  Settings,
  LogOut,
  Sparkles,
  PlusCircle,
  Crown,
  Download,
} from 'lucide-react';
import { createClient } from '@/lib/supabase/client';

interface BeforeInstallPromptEvent extends Event {
  prompt: () => Promise<void>;
  userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>;
}

interface DashboardNavProps {
  nurseryName: string;
  plan: string;
  isAdmin?: boolean;
  onImportCatalog?: () => void;
  onNewPlant?: () => void;
}

export function DashboardNav({
  nurseryName,
  plan,
  isAdmin = false,
  onImportCatalog,
  onNewPlant,
}: DashboardNavProps) {
  const pathname = usePathname();
  const router = useRouter();
  const [installPrompt, setInstallPrompt] = useState<BeforeInstallPromptEvent | null>(null);

  useEffect(() => {
    const handler = (e: Event) => {
      e.preventDefault();
      setInstallPrompt(e as BeforeInstallPromptEvent);
    };
    window.addEventListener('beforeinstallprompt', handler);
    return () => window.removeEventListener('beforeinstallprompt', handler);
  }, []);

  const handleInstallApp = async () => {
    if (!installPrompt) return;
    await installPrompt.prompt();
    const { outcome } = await installPrompt.userChoice;
    if (outcome === 'accepted') {
      setInstallPrompt(null);
    }
  };

  const handleSignOut = async () => {
    const supabase = createClient();
    await supabase.auth.signOut();
    router.push('/login');
    router.refresh();
  };

  const tabBase =
    'flex flex-col items-center justify-center gap-1 rounded-t-xl px-4 py-2 text-xs font-medium transition min-w-[88px]';
  const tabActive =
    'bg-slate-50 border-b-2 border-[#2E7D32] text-neutral-900 font-semibold';
  const tabInactive =
    'border-b-2 border-transparent text-neutral-600 hover:bg-neutral-50 hover:text-neutral-900';

  return (
    <header className="sticky top-0 z-30 w-full border-b border-neutral-200 bg-white/95 backdrop-blur">
      <div className="flex w-full flex-wrap items-center justify-between gap-3 px-4 pt-2 sm:px-6 lg:px-8">
        <Link href="/dashboard" className="flex items-center gap-2.5 pb-2">
          <div className="grid h-9 w-9 place-items-center rounded-xl bg-[#2E7D32] text-white shadow-sm">
            <Leaf className="h-5 w-5" />
          </div>
          <div>
            <span className="text-base font-bold tracking-tight text-neutral-900">
              {nurseryName}
            </span>
            <span className="block text-[11px] font-medium text-[#2E7D32]">
              GreenCode · Plan {plan.toUpperCase()}
            </span>
          </div>
        </Link>

        <nav className="order-3 flex w-full flex-wrap items-end justify-center gap-1 sm:order-2 sm:w-auto sm:gap-2">
          <Link
            href="/dashboard"
            className={`${tabBase} ${pathname === '/dashboard' ? tabActive : tabInactive}`}
          >
            <LayoutGrid className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
            <span>Panel</span>
          </Link>

          <Link
            href="/analytics"
            className={`${tabBase} ${pathname === '/analytics' ? tabActive : tabInactive}`}
          >
            <BarChart3 className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
            <span>Estadísticas</span>
          </Link>

          {onImportCatalog ? (
            <button
              type="button"
              onClick={onImportCatalog}
              className={`${tabBase} ${tabInactive} cursor-pointer`}
            >
              <Sparkles className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
              <span>Importar Catálogo</span>
            </button>
          ) : (
            <Link
              href="/dashboard?action=import"
              className={`${tabBase} ${tabInactive}`}
            >
              <Sparkles className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
              <span>Importar Catálogo</span>
            </Link>
          )}

          {onNewPlant ? (
            <button
              type="button"
              onClick={onNewPlant}
              className={`${tabBase} ${tabInactive} cursor-pointer`}
            >
              <PlusCircle className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
              <span>Nueva Planta</span>
            </button>
          ) : (
            <Link
              href="/dashboard?action=new"
              className={`${tabBase} ${tabInactive}`}
            >
              <PlusCircle className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
              <span>Nueva Planta</span>
            </Link>
          )}

          <Link
            href="/settings"
            className={`${tabBase} ${pathname === '/settings' ? tabActive : tabInactive}`}
          >
            <Settings className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
            <span>Configuración</span>
          </Link>

          {isAdmin && (
            <Link
              href="/admin"
              className={`${tabBase} ${pathname === '/admin' ? tabActive : tabInactive}`}
            >
              <Crown className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
              <span>Manager</span>
            </Link>
          )}
        </nav>

        <div className="order-2 mb-2 flex items-center gap-2 sm:order-3">
          {installPrompt && (
            <button
              type="button"
              onClick={handleInstallApp}
              className="inline-flex items-center gap-1.5 rounded-lg bg-[#E8F5E9] px-3 py-1.5 text-xs font-semibold text-[#2E7D32] transition hover:bg-[#d8eedb]"
              title="Instalar GreenCode en tu dispositivo"
            >
              <Download className="h-3.5 w-3.5" />
              Instalar App
            </button>
          )}
          <button
            onClick={handleSignOut}
            className="inline-flex items-center gap-1.5 rounded-lg border border-neutral-200 bg-white px-3 py-1.5 text-xs font-semibold text-neutral-700 transition hover:bg-neutral-50"
          >
            <LogOut className="h-3.5 w-3.5" />
            Salir
          </button>
        </div>
      </div>
    </header>
  );
}
