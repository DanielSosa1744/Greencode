import Image from 'next/image';
import Link from 'next/link';
import { QrCode, Printer, BarChart3, ArrowRight } from 'lucide-react';

export default function HomePage() {
  return (
    <div className="min-h-screen bg-[#F5F5F5] text-[#333333]">
      <header className="sticky top-0 z-30 border-b border-neutral-200 bg-white/90 backdrop-blur">
        <div className="mx-auto flex max-w-7xl items-center justify-between px-4 py-2.5 sm:px-6">
          <div className="flex items-center gap-3">
            <Image
              src="/icons/icon-192.png"
              alt="GreenCode"
              width={72}
              height={72}
              className="h-16 w-16 rounded-2xl object-cover shadow-sm sm:h-[72px] sm:w-[72px]"
            />
            <div>
              <span className="text-lg font-bold tracking-tight">GreenCode</span>
              <span className="block text-[11px] font-medium text-[#2E7D32]">
                Smart Nursery SaaS
              </span>
            </div>
          </div>
          <div className="flex items-center gap-3">
            <Link
              href="/login"
              className="rounded-lg px-4 py-2 text-sm font-semibold text-neutral-700 transition hover:bg-neutral-100"
            >
              Ingresar
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex items-center gap-1.5 rounded-lg bg-[#2E7D32] px-4 py-2 text-sm font-semibold text-white shadow-sm transition hover:bg-[#256628]"
            >
              Ir al Panel
              <ArrowRight className="h-4 w-4" />
            </Link>
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-7xl px-4 py-16 sm:px-6 sm:py-24">
        <div className="mx-auto max-w-3xl text-center">
          <span className="inline-flex items-center gap-1.5 rounded-full bg-[#E8F5E9] px-3.5 py-1 text-xs font-semibold text-[#2E7D32]">
            Plataforma SaaS para Viveros
          </span>
          <h1 className="mt-5 text-4xl font-extrabold tracking-tight text-neutral-900 sm:text-5xl">
            Fichas digitales con QR para cada planta de tu vivero
          </h1>
          <p className="mt-5 text-base leading-relaxed text-neutral-600 sm:text-lg">
            Creá códigos QR inmutables, imprimí planchas A4 de etiquetas para
            macetas en segundos y ofrecé a tus clientes guías de cuidado
            accesibles al instante con botón directo a tu WhatsApp.
          </p>
          <div className="mt-8 flex flex-wrap items-center justify-center gap-3">
            <Link
              href="/login?mode=register"
              className="inline-flex items-center gap-2 rounded-xl bg-[#2E7D32] px-6 py-3.5 text-sm font-semibold text-white shadow-md transition hover:bg-[#256628]"
            >
              Comenzar gratis
              <ArrowRight className="h-4 w-4" />
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex items-center gap-2 rounded-xl border border-neutral-200 bg-white px-6 py-3.5 text-sm font-semibold text-neutral-800 shadow-sm transition hover:bg-neutral-50"
            >
              Ver Panel del Vivero
            </Link>
          </div>
        </div>

        <div className="mt-16 grid gap-5 sm:grid-cols-3">
          <div className="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm">
            <div className="mb-4 grid h-11 w-11 place-items-center rounded-xl bg-[#E8F5E9] text-[#2E7D32]">
              <QrCode className="h-5 w-5" />
            </div>
            <h2 className="text-base font-bold">QR Cortos e Inmutables</h2>
            <p className="mt-2 text-sm text-neutral-600">
              Editá fotos, riego o descripciones cuando quieras sin volver a
              imprimir la etiqueta de la maceta.
            </p>
          </div>

          <div className="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm">
            <div className="mb-4 grid h-11 w-11 place-items-center rounded-xl bg-[#E8F5E9] text-[#2E7D32]">
              <Printer className="h-5 w-5" />
            </div>
            <h2 className="text-base font-bold">Etiquetas PDF en Lote</h2>
            <p className="mt-2 text-sm text-neutral-600">
              Seleccioná múltiples especies y descargá planchas A4 listas para
              imprimir y recortar.
            </p>
          </div>

          <div className="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm">
            <div className="mb-4 grid h-11 w-11 place-items-center rounded-xl bg-[#E8F5E9] text-[#2E7D32]">
              <BarChart3 className="h-5 w-5" />
            </div>
            <h2 className="text-base font-bold">Analítica de Conversión</h2>
            <p className="mt-2 text-sm text-neutral-600">
              Medí qué especies escanean más tus clientes y cuántos consultan por
              WhatsApp.
            </p>
          </div>
        </div>
      </main>
    </div>
  );
}
