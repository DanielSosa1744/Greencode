import Image from 'next/image';
import Link from 'next/link';
import {
  Leaf,
  Package,
  QrCode,
  MonitorSmartphone,
  CloudUpload,
  BarChart3,
  ArrowRight,
} from 'lucide-react';

const features = [
  {
    icon: Leaf,
    title: 'Catálogo digital de plantas',
    description: 'Fichas claras con fotos, nombre científico y guía de cuidados.',
  },
  {
    icon: Package,
    title: 'Gestión de stock',
    description: 'Actualizá cantidades y precios al instante desde cualquier lugar.',
  },
  {
    icon: QrCode,
    title: 'Códigos QR por especie',
    description: 'Etiquetas A4 listas para imprimir sin tener que reimprimir al editar.',
  },
  {
    icon: MonitorSmartphone,
    title: 'Compatible con móvil y ordenador',
    description: 'Usalo en el mostrador desde tu PC o caminando el vivero con el celular.',
  },
  {
    icon: CloudUpload,
    title: 'Importación masiva de catálogos',
    description: 'Cargá decenas de especies rápido y ordenalas por categoría.',
  },
  {
    icon: BarChart3,
    title: 'Estadísticas del vivero',
    description: 'Medí qué plantas escanean más tus clientes y cuántos consultan.',
  },
];

export default function HomePage() {
  return (
    <div className="min-h-screen bg-gradient-to-b from-[#F1F8F1] via-[#F8FBF8] to-[#F5F5F5] text-[#222922]">
      <header className="sticky top-0 z-30 border-b border-emerald-950/10 bg-white/90 backdrop-blur">
        <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-2.5 sm:px-6">
          <Link href="/" className="flex items-center gap-3">
            <Image
              src="/icons/icon-192.png"
              alt="GreenCode"
              width={72}
              height={72}
              className="h-14 w-14 rounded-2xl object-cover shadow-sm sm:h-[68px] sm:w-[68px]"
            />
            <div>
              <span className="text-xl font-extrabold tracking-tight text-neutral-900">
                GreenCode
              </span>
              <span className="block text-[11px] font-semibold uppercase tracking-wider text-[#2E7D32]">
                Plataforma SaaS para Viveros
              </span>
            </div>
          </Link>

          <div className="flex items-center gap-2.5 sm:gap-3">
            <Link
              href="/login"
              className="rounded-full px-4 py-2 text-sm font-semibold text-neutral-700 transition hover:bg-neutral-100"
            >
              Ingresar
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex items-center gap-1.5 rounded-full bg-[#2E7D32] px-5 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-[#256628]"
            >
              Ir al Panel
              <ArrowRight className="h-4 w-4" />
            </Link>
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-6xl px-4 pb-20 pt-10 sm:px-6 sm:pt-14">
        {/* Hero */}
        <section className="mx-auto max-w-3xl text-center">
          <span className="inline-flex items-center gap-1.5 rounded-full border border-[#2E7D32]/20 bg-[#E8F5E9] px-3.5 py-1 text-xs font-bold uppercase tracking-wider text-[#2E7D32]">
            Plataforma SaaS para Viveros
          </span>

          <h1 className="mt-4 text-4xl font-extrabold tracking-tight text-neutral-900 sm:text-5xl lg:text-[54px] lg:leading-[1.08]">
            La plataforma inteligente para{' '}
            <span className="relative inline-block">
              viveros
              <span
                aria-hidden="true"
                className="absolute -bottom-1 left-0 h-2.5 w-full -rotate-1 rounded-full bg-[#81C784]/55"
              />
            </span>
          </h1>

          <p className="mx-auto mt-5 max-w-xl text-base font-medium leading-relaxed text-neutral-600 sm:text-lg">
            Cataloga, organiza y controla tu stock con códigos QR. Ofrecé fichas
            digitales al instante con botón directo a tu WhatsApp.
          </p>

          <div className="mt-7 flex flex-wrap items-center justify-center gap-3">
            <Link
              href="/login?mode=register"
              className="inline-flex items-center gap-2 rounded-full bg-[#2E7D32] px-7 py-3.5 text-sm font-bold text-white shadow-md shadow-[#2E7D32]/20 transition hover:-translate-y-0.5 hover:bg-[#256628]"
            >
              Comenzar gratis
              <ArrowRight className="h-4 w-4" />
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex items-center gap-2 rounded-full border border-neutral-200 bg-white px-6 py-3.5 text-sm font-semibold text-neutral-800 shadow-sm transition hover:bg-neutral-50"
            >
              Ver Panel del Vivero
            </Link>
          </div>
        </section>

        {/* Mockup Laptop + Mobile */}
        <section className="relative mx-auto mt-12 max-w-5xl">
          <div className="relative flex flex-col items-center lg:block lg:pr-24">
            {/* Laptop */}
            <div className="w-full max-w-4xl">
              <div className="rounded-t-2xl border-[6px] border-neutral-800 bg-neutral-900 p-1.5 shadow-2xl sm:rounded-t-3xl sm:border-[10px]">
                <div className="overflow-hidden rounded-lg bg-white sm:rounded-xl">
                  <Image
                    src="/images/flyer-pc.jpg"
                    alt="Panel de GreenCode en computadora"
                    width={1024}
                    height={491}
                    priority
                    className="h-auto w-full object-cover"
                  />
                </div>
              </div>
              <div className="mx-auto h-3.5 w-[104%] -translate-x-[2%] rounded-b-2xl bg-gradient-to-b from-neutral-300 to-neutral-400 shadow-md" />
              <div className="mx-auto h-1.5 w-28 rounded-b-lg bg-neutral-500/70" />
            </div>

            {/* Mobile */}
            <div className="mt-8 w-64 sm:w-72 lg:absolute lg:-bottom-4 lg:right-2 lg:mt-0 lg:w-64 xl:w-72">
              <div className="rounded-[2.2rem] border-[7px] border-neutral-900 bg-neutral-900 p-1.5 shadow-2xl">
                <div className="mx-auto mb-1.5 h-3.5 w-20 rounded-full bg-neutral-800" />
                <div className="overflow-hidden rounded-[1.6rem] bg-white">
                  <Image
                    src="/images/flyer-mobile.jpg"
                    alt="Panel de GreenCode en celular"
                    width={450}
                    height={975}
                    className="h-auto w-full object-cover"
                  />
                </div>
              </div>
            </div>
          </div>
        </section>

        {/* 6 Features Grid */}
        <section className="mx-auto mt-16 max-w-4xl sm:mt-20">
          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {features.map((item) => {
              const Icon = item.icon;
              return (
                <div
                  key={item.title}
                  className="flex items-start gap-3.5 rounded-2xl border border-emerald-950/10 bg-white/90 p-4 shadow-xs transition hover:border-[#2E7D32]/30 hover:shadow-sm"
                >
                  <div className="grid h-12 w-12 shrink-0 place-items-center rounded-full bg-[#E8F5E9] text-[#2E7D32]">
                    <Icon className="h-5 w-5" />
                  </div>
                  <div>
                    <h2 className="text-sm font-bold leading-snug text-neutral-900">
                      {item.title}
                    </h2>
                    <p className="mt-1 text-xs leading-relaxed text-neutral-600">
                      {item.description}
                    </p>
                  </div>
                </div>
              );
            })}
          </div>
        </section>

        {/* Bottom CTA */}
        <section className="mt-14 text-center">
          <Link
            href="/login?mode=register"
            className="inline-flex items-center gap-2.5 rounded-full bg-[#2E7D32] px-9 py-4 text-base font-bold text-white shadow-lg shadow-[#2E7D32]/25 transition hover:-translate-y-0.5 hover:bg-[#256628]"
          >
            Comenzar gratis ahora
            <ArrowRight className="h-5 w-5" />
          </Link>
          <p className="mt-3 text-xs text-neutral-500">
            Sin tarjetas ni instalaciones. Configurá tu vivero en minutos.
          </p>
        </section>
      </main>
    </div>
  );
}
