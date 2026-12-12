'use client';

import { useEffect, useState } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import {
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

  const navItems = [
    {
      key: 'panel',
      label: 'Panel',
      mobileLabel: 'Panel',
      icon: LayoutGrid,
      href: '/dashboard',
      isActive: pathname === '/dashboard',
    },
    {
      key: 'analytics',
      label: 'Estadísticas',
      mobileLabel: 'Estadísticas',
      icon: BarChart3,
      href: '/analytics',
      isActive: pathname === '/analytics',
    },
    {
      key: 'import',
      label: 'Importar Catálogo',
      mobileLabel: 'Importar',
      icon: Sparkles,
      href: '/dashboard?action=import',
      onClick: onImportCatalog,
      isActive: false,
    },
    {
      key: 'new',
      label: 'Nueva Planta',
      mobileLabel: 'Nueva',
      icon: PlusCircle,
      href: '/dashboard?action=new',
      onClick: onNewPlant,
      isActive: false,
    },
    {
      key: 'settings',
      label: 'Configuración',
      mobileLabel: 'Config.',
      icon: Settings,
      href: '/settings',
      isActive: pathname === '/settings',
    },
    ...(isAdmin
      ? [
          {
            key: 'admin',
            label: 'Manager',
            mobileLabel: 'Manager',
            icon: Crown,
            href: '/admin',
            isActive: pathname === '/admin',
          },
        ]
      : []),
  ];

  return (
    <>
      <header className="sticky top-0 z-30 w-full border-b border-neutral-200 bg-white/95 backdrop-blur">
        <div className="flex w-full items-center justify-between gap-3 px-4 py-2 sm:px-6 sm:pb-0 sm:pt-2 lg:px-8">
          <Link href="/dashboard" className="flex items-center gap-2.5 sm:pb-2">
            <Image
              src="/icons/icon-192.png"
              alt="GreenCode"
              width={36}
              height={36}
              className="h-9 w-9 rounded-xl object-cover shadow-sm"
            />
            <div>
              <span className="text-base font-bold tracking-tight text-neutral-900">
                {nurseryName}
              </span>
              <span className="block text-[11px] font-medium text-[#2E7D32]">
                GreenCode · Plan {plan.toUpperCase()}
              </span>
            </div>
          </Link>

          <nav className="hidden items-end justify-center gap-2 sm:flex">
            {navItems.map((item) => {
              const Icon = item.icon;
              const className = `${tabBase} ${item.isActive ? tabActive : tabInactive}`;
              if (item.onClick) {
                return (
                  <button
                    key={item.key}
                    type="button"
                    onClick={item.onClick}
                    className={`${className} cursor-pointer`}
                  >
                    <Icon className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
                    <span>{item.label}</span>
                  </button>
                );
              }
              return (
                <Link key={item.key} href={item.href} className={className}>
                  <Icon className="h-10 w-10 text-slate-700" strokeWidth={1.75} />
                  <span>{item.label}</span>
                </Link>
              );
            })}
          </nav>

          <div className="flex items-center gap-2 sm:mb-2">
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

      {/* Mobile floating dock */}
      <nav
        aria-label="Navegación móvil"
        className="animate-dock-in fixed inset-x-2 bottom-2 z-40 mx-auto flex max-w-md flex-nowrap items-center justify-between gap-0.5 rounded-2xl border border-white/60 bg-white/75 p-1.5 shadow-[0_8px_32px_rgba(15,23,42,0.14)] backdrop-blur-md sm:hidden"
      >
        {navItems.map((item) => {
          const Icon = item.icon;
          const className = `flex min-w-0 flex-1 flex-col items-center justify-center gap-1 rounded-xl px-1 py-1.5 text-[10px] leading-none transition-all duration-200 active:scale-95 ${
            item.isActive
              ? 'bg-[#2E7D32]/15 font-semibold text-[#2E7D32] shadow-xs'
              : 'font-medium text-neutral-700 hover:bg-neutral-900/5 hover:text-neutral-900'
          }`;
          const content = (
            <>
              <Icon
                className={`h-5 w-5 shrink-0 transition-transform duration-200 ${
                  item.isActive ? 'scale-110 text-[#2E7D32]' : 'text-slate-700'
                }`}
                strokeWidth={item.isActive ? 2 : 1.75}
              />
              <span className="w-full truncate text-center tracking-tight">
                {item.mobileLabel}
              </span>
            </>
          );

          if (item.onClick) {
            return (
              <button
                key={item.key}
                type="button"
                onClick={item.onClick}
                className={`${className} cursor-pointer`}
              >
                {content}
              </button>
            );
          }

          return (
            <Link key={item.key} href={item.href} className={className}>
              {content}
            </Link>
          );
        })}
      </nav>
    </>
  );
}
