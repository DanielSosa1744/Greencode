# Despliegue a Producción — GreenCode SaaS (Vercel)

Seguí estos 3 pasos para publicar **GreenCode** en Internet y que los códigos QR se puedan escanear desde cualquier celular:

1. **Subí el repositorio a GitHub** (o conectá tu carpeta `GREEN-CODE` con Git).
2. **Importá el proyecto en [vercel.com](https://vercel.com):**
   - **Root Directory:** `web`
   - **Framework Preset:** `Next.js` (se detecta automático)
3. **Agregá las 3 Variables de Entorno en Vercel:**
   ```env
   NEXT_PUBLIC_SUPABASE_URL=https://xvffrhermkrwaigxfmlf.supabase.co
   NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh2ZmZyaGVybWtyd2FpZ3hmbWxmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYwNjkyMzksImV4cCI6MjExMTY0NTIzOX0.uRQ27hRQEwidKKMlue7WLXKt_IN4RoxdR7RQVCnj0R8
   NEXT_PUBLIC_APP_URL=https://tu-proyecto.vercel.app
   ```
4. Tocá **Deploy**. Una vez publicado, los PDF y códigos QR generados desde el panel apuntarán automáticamente a tu dominio real.
