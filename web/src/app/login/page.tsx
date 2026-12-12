'use client';

import { Suspense, useState } from 'react';
import { useSearchParams } from 'next/navigation';
import Image from 'next/image';
import Link from 'next/link';
import { createClient } from '@/lib/supabase/client';
import { slugify } from '@/lib/short-code';

function LoginForm() {
  const searchParams = useSearchParams();
  const initialRegister = searchParams.get('mode') === 'register';

  const [isRegister, setIsRegister] = useState(initialRegister);
  const [isForgot, setIsForgot] = useState(false);
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [nurseryName, setNurseryName] = useState('');
  const [whatsapp, setWhatsapp] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [infoMsg, setInfoMsg] = useState<string | null>(null);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setInfoMsg(null);
    setLoading(true);

    try {
      const supabase = createClient();

      if (isForgot) {
        const { error: resetErr } = await supabase.auth.resetPasswordForEmail(
          email.trim(),
          { redirectTo: `${window.location.origin}/settings` }
        );
        if (resetErr) throw resetErr;
        setInfoMsg(
          `Si existe una cuenta para ${email.trim()}, te enviamos un enlace de recuperación a tu correo.`
        );
        setLoading(false);
        return;
      }

      if (isRegister) {
        const { data: authData, error: signUpErr } = await supabase.auth.signUp({
          email: email.trim(),
          password,
        });
        if (signUpErr) throw signUpErr;

        if (authData.user && authData.session) {
          const baseSlug = slugify(nurseryName) || 'mi-vivero';
          const uniqueSlug = `${baseSlug}-${Math.floor(100 + Math.random() * 900)}`;
          const { error: nurseryErr } = await supabase.from('nurseries').insert({
            owner_id: authData.user.id,
            name: nurseryName.trim() || 'Mi Vivero',
            slug: uniqueSlug,
            whatsapp_phone: whatsapp.trim() || null,
          });
          if (nurseryErr) throw nurseryErr;
        } else if (authData.user && !authData.session) {
          throw new Error(
            'Cuenta creada, pero Supabase requiere confirmar el email antes de ingresar.'
          );
        }
      } else {
        const { error: signInErr } = await supabase.auth.signInWithPassword({
          email: email.trim(),
          password,
        });
        if (signInErr) {
          if (signInErr.message.toLowerCase().includes('invalid login')) {
            throw new Error(
              'Email o contraseña incorrectos. Si es tu primera vez, tocá "Registrate gratis" abajo.'
            );
          }
          throw signInErr;
        }
      }

      window.location.assign('/dashboard');
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'No se pudo iniciar sesión'
      );
      setLoading(false);
    }
  };

  return (
    <div className="w-full max-w-md rounded-3xl border border-neutral-200 bg-white p-8 shadow-md">
      <Link href="/" className="mb-6 flex items-center gap-2.5">
        <Image
          src="/icons/icon-192.png"
          alt="GreenCode"
          width={36}
          height={36}
          className="h-9 w-9 rounded-xl object-cover shadow-sm"
        />
        <span className="text-lg font-bold tracking-tight text-neutral-900">
          GreenCode
        </span>
      </Link>

      <h1 className="text-xl font-bold text-neutral-900">
        {isForgot
          ? 'Recuperar contraseña'
          : isRegister
          ? 'Crear cuenta de Vivero'
          : 'Ingresar al Panel'}
      </h1>
      <p className="mt-1 text-sm text-neutral-500">
        {isForgot
          ? 'Ingresá tu email y te enviaremos un enlace para restablecer tu clave.'
          : isRegister
          ? 'Configurá tu vivero en menos de un minuto.'
          : 'Gestioná tus especies, códigos QR y estadísticas.'}
      </p>

      {error && (
        <div className="mt-4 rounded-xl border border-red-200 bg-red-50 px-3.5 py-2.5 text-xs font-medium text-red-700">
          {error}
        </div>
      )}

      {infoMsg && (
        <div className="mt-4 rounded-xl border border-green-200 bg-[#E8F5E9] px-3.5 py-2.5 text-xs font-semibold text-[#2E7D32]">
          {infoMsg}
        </div>
      )}

      <form onSubmit={handleSubmit} className="mt-5 space-y-4">
        {isRegister && !isForgot && (
          <>
            <div>
              <label className="mb-1 block text-xs font-semibold text-neutral-700">
                Nombre del vivero
              </label>
              <input
                type="text"
                required
                value={nurseryName}
                onChange={(e) => setNurseryName(e.target.value)}
                placeholder="Ej. Vivero Los Robles"
                className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
              />
            </div>
            <div>
              <label className="mb-1 block text-xs font-semibold text-neutral-700">
                WhatsApp (opcional)
              </label>
              <input
                type="text"
                value={whatsapp}
                onChange={(e) => setWhatsapp(e.target.value)}
                placeholder="Ej. 5491155551234"
                className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
              />
            </div>
          </>
        )}

        <div>
          <label className="mb-1 block text-xs font-semibold text-neutral-700">
            Email
          </label>
          <input
            type="email"
            required
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="hola@tuvivero.com"
            className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
          />
        </div>

        {!isForgot && (
          <div>
            <div className="mb-1 flex items-center justify-between">
              <label className="block text-xs font-semibold text-neutral-700">
                Contraseña
              </label>
              {!isRegister && (
                <button
                  type="button"
                  onClick={() => {
                    setError(null);
                    setInfoMsg(null);
                    setIsForgot(true);
                  }}
                  className="text-xs font-semibold text-[#2E7D32] hover:underline"
                >
                  ¿Olvidaste tu contraseña?
                </button>
              )}
            </div>
            <input
              type="password"
              required
              minLength={6}
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="Mínimo 6 caracteres"
              className="w-full rounded-xl border border-neutral-200 bg-neutral-50 px-3.5 py-2.5 text-sm outline-none focus:border-[#2E7D32] focus:bg-white"
            />
          </div>
        )}

        <button
          type="submit"
          disabled={loading}
          className="w-full rounded-xl bg-[#2E7D32] py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-[#256628] disabled:opacity-60"
        >
          {loading
            ? 'Procesando...'
            : isForgot
            ? 'Enviar enlace de recuperación'
            : isRegister
            ? 'Crear mi Vivero'
            : 'Iniciar sesión'}
        </button>
      </form>

      <div className="mt-5 text-center text-xs text-neutral-500">
        {isForgot ? (
          <button
            type="button"
            onClick={() => {
              setError(null);
              setInfoMsg(null);
              setIsForgot(false);
            }}
            className="font-semibold text-[#2E7D32] hover:underline"
          >
            Volver al inicio de sesión
          </button>
        ) : (
          <>
            {isRegister ? '¿Ya tenés cuenta?' : '¿Todavía no tenés cuenta?'}{' '}
            <button
              type="button"
              onClick={() => {
                setError(null);
                setInfoMsg(null);
                setIsRegister(!isRegister);
              }}
              className="font-semibold text-[#2E7D32] hover:underline"
            >
              {isRegister ? 'Ingresar' : 'Registrate gratis'}
            </button>
          </>
        )}
      </div>
    </div>
  );
}

export default function LoginPage() {
  return (
    <main className="flex min-h-screen items-center justify-center bg-[#F5F5F5] px-4 py-12">
      <Suspense fallback={<div className="text-sm text-neutral-500">Cargando...</div>}>
        <LoginForm />
      </Suspense>
    </main>
  );
}
