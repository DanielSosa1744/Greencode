# Arquitectura de Producción — GreenCode SaaS

Estructura recomendada para construir **GreenCode** desde cero con **Next.js (App Router)** + **Supabase** + **Vercel**.

## Estructura de Carpetas

```text
greencode/
├── src/
│   ├── app/
│   │   ├── (marketing)/
│   │   │   └── page.tsx                 # Landing comercial para captar viveros
│   │   ├── (auth)/
│   │   │   ├── login/page.tsx           # Acceso del vivero
│   │   │   └── register/page.tsx        # Onboarding + creación automática de nursery
│   │   ├── (dashboard)/
│   │   │   ├── layout.tsx               # Shell admin (sidebar, header, plan badge)
│   │   │   ├── dashboard/page.tsx       # KPIs, buscador y listado de plantas
│   │   │   ├── catalog/page.tsx         # Importador en 1 clic desde master_species
│   │   │   ├── labels/page.tsx          # Generador PDF en lote (A4 / térmica)
│   │   │   ├── analytics/page.tsx       # Ranking de escaneos y clics WhatsApp
│   │   │   └── settings/page.tsx        # Logo, color de marca y WhatsApp del vivero
│   │   ├── q/
│   │   │   └── [code]/
│   │   │       └── page.tsx             # Ficha pública ultra rápida (SSR + ISR)
│   │   └── api/
│   │       ├── events/route.ts          # Endpoint Edge para registrar scan / whatsapp_click
│   │       └── labels/pdf/route.ts      # Generación de plancha A4 PDF con QR vectoriales
│   ├── components/
│   │   ├── ui/                          # Botones, modales, badges, inputs
│   │   ├── plants/
│   │   │   ├── PlantFormModal.tsx       # Alta/edición + subida de imagen a Storage
│   │   │   ├── PotLabelPreview.tsx      # Vista previa etiqueta de maceta
│   │   │   └── PublicPlantSheet.tsx     # Experiencia mobile-first del cliente final
│   │   └── qr/
│   │       └── QrSvg.tsx                # Renderizado vectorial SVG
│   ├── lib/
│   │   ├── supabase/
│   │   │   ├── client.ts                # Cliente browser
│   │   │   ├── server.ts                # Cliente Server Components
│   │   │   └── middleware.ts            # Protección de rutas /(dashboard)
│   │   ├── short-code.ts                # Generador de códigos cortos (nanoid 6 chars)
│   │   └── pdf-labels.ts                # Maquetación de etiquetas A4 con pdf-lib
│   └── types/
│       └── database.ts                  # Tipos TypeScript generados desde Supabase
├── supabase/
│   └── schema.sql                       # Esquema SQL completo + políticas RLS
└── package.json
```

## Flujos Críticos

1. **Ruta pública `/q/[code]` (Edge / ISR):**
   - Consulta `plants` + `nurseries` por `short_code` (índice único).
   - Renderiza HTML limpio en servidor con `revalidate = 300` (o invalidación bajo demanda al editar la planta).
   - Dispara un `POST /api/events` no bloqueante (`navigator.sendBeacon` o `fetch` con `keepalive: true`) para registrar `scan` sin frenar la carga.
2. **Impresión en lote `/api/labels/pdf`:**
   - Recibe un array de `plant_ids`.
   - Dibuja una grilla A4 (ej. 3×4 o 3×5 etiquetas por hoja) con marca del vivero, QR SVG/vectorial, nombre común, nombre científico y línea de corte.
3. **Importación en 1 clic (`/catalog`):**
   - Muestra `master_species` filtrable; al confirmar, inserta copias en `plants` asignando `nursery_id` y generando un `short_code` único por cada una.
