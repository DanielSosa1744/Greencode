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
    <div className="min-h-screen overflow-x-hidden bg-gradient-to-b from-[#F1F8F1] via-[#F8FBF8] to-[#F5F5F5] text-[#222922]">
      <header className="sticky top-0 z-30 border-b border-emerald-950/10 bg-white/90 backdrop-blur">
        <div className="mx-auto flex max-w-7xl items-center justify-between gap-2 px-4 py-2 sm:px-6 lg:px-8">
          <Link href="/" className="flex min-w-0 items-center gap-2.5 sm:gap-3">
            <Image
              src="/icons/icon-192.png"
              alt="GreenCode"
              width={56}
              height={56}
              className="h-11 w-11 shrink-0 rounded-xl object-cover shadow-sm sm:h-14 sm:w-14 sm:rounded-2xl"
            />
            <div className="min-w-0">
              <span className="block truncate text-lg font-extrabold tracking-tight text-neutral-900 sm:text-xl">
                GreenCode
              </span>
              <span className="block truncate text-[10px] font-semibold uppercase tracking-wider text-[#2E7D32] sm:text-[11px]">
                Plataforma SaaS para Viveros
              </span>
            </div>
          </Link>

          <div className="flex shrink-0 items-center gap-2 sm:gap-3">
            <Link
              href="/login"
              className="rounded-full px-3 py-2 text-xs font-semibold text-neutral-700 transition hover:bg-neutral-100 sm:px-4 sm:text-sm"
            >
              Ingresar
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex items-center gap-1.5 rounded-full bg-[#2E7D32] px-4 py-2 text-xs font-semibold text-white shadow-sm transition hover:bg-[#256628] sm:px-5 sm:py-2.5 sm:text-sm"
            >
              Ir al Panel
              <ArrowRight className="h-3.5 w-3.5 sm:h-4 sm:w-4" />
            </Link>
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-7xl px-4 pb-12 pt-6 sm:px-6 lg:px-8 lg:pt-10">
        {/* Hero + Mockup */}
        <section className="grid items-center gap-8 lg:grid-cols-12 lg:gap-10">
          <div className="text-center lg:col-span-5 lg:text-left">
            <h1 className="text-3xl font-extrabold tracking-tight text-neutral-900 sm:text-4xl xl:text-[46px] xl:leading-[1.08]">
              La plataforma inteligente para{' '}
              <span className="relative inline-block">
                viveros
                <span
                  aria-hidden="true"
                  className="absolute -bottom-1 left-0 h-2 w-full -rotate-1 rounded-full bg-[#81C784]/55"
                />
              </span>
            </h1>

            <p className="mx-auto mt-4 max-w-xl text-sm font-medium leading-relaxed text-neutral-600 sm:text-base lg:mx-0">
              Cataloga, organiza y controla tu stock con códigos QR. Ofrecé
              fichas digitales al instante con botón directo a tu WhatsApp.
            </p>

            <div className="mt-6 flex justify-center lg:justify-start">
              <Link
                href="/login?mode=register"
                className="inline-flex items-center gap-2 rounded-full bg-[#2E7D32] px-7 py-3 text-sm font-bold text-white shadow-md shadow-[#2E7D32]/20 transition hover:-translate-y-0.5 hover:bg-[#256628]"
              >
                Comenzar gratis
                <ArrowRight className="h-4 w-4" />
              </Link>
            </div>
          </div>

          <div className="relative lg:col-span-7">
            <div className="relative flex flex-col items-center sm:block sm:pr-14 lg:pr-16">
              {/* Laptop */}
              <div className="w-full">
                <div className="mx-2 rounded-t-2xl border-[5px] border-neutral-800 bg-neutral-900 p-1 shadow-xl sm:mx-3 sm:rounded-t-3xl sm:border-[8px] sm:p-1.5">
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
                <div className="h-3 w-full rounded-b-2xl bg-gradient-to-b from-neutral-300 to-neutral-400 shadow-md" />
                <div className="mx-auto h-1 w-24 rounded-b-lg bg-neutral-500/70" />
              </div>

              {/* Mobile */}
              <div className="mt-6 w-52 sm:absolute sm:-bottom-3 sm:right-0 sm:mt-0 sm:w-44 md:w-48 xl:w-52">
                <div className="rounded-[2rem] border-[6px] border-neutral-900 bg-neutral-900 p-1 shadow-2xl">
                  <div className="mx-auto mb-1 h-3 w-16 rounded-full bg-neutral-800" />
                  <div className="overflow-hidden rounded-[1.5rem] bg-white">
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
          </div>
        </section>

        {/* 6 Features Grid */}
        <section className="mt-10 sm:mt-14">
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
      </main>
    </div>
  );
}
