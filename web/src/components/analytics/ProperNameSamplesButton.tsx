'use client';

import { useState } from 'react';
import Link from 'next/link';
import { ExternalLink, QrCode, X } from 'lucide-react';
import { createClient } from '@/lib/supabase/client';
import { getPublicPlantUrl } from '@/lib/short-code';
import { QrSvg } from '@/components/qr/QrSvg';
import type { PlantInstance } from '@/types/database';

interface SimplePlant {
  id: string;
  name: string;
  scientific_name: string;
  short_code: string;
}

interface ProperNameSamplesButtonProps {
  nurseryId: string;
  nurseryName: string;
  initialInstances: PlantInstance[];
  plants: SimplePlant[];
}

export function ProperNameSamplesButton({
  nurseryId,
  nurseryName,
  initialInstances,
  plants,
}: ProperNameSamplesButtonProps) {
  const [instances, setInstances] = useState<PlantInstance[]>(initialInstances);
  const [open, setOpen] = useState(false);
  const [refreshing, setRefreshing] = useState(false);
  const [qrTarget, setQrTarget] = useState<{
    plant: SimplePlant;
    token: string;
  } | null>(null);

  const refreshInstances = async () => {
    setRefreshing(true);
    try {
      const supabase = createClient();
      const { data } = await supabase
        .from('plant_instances')
        .select(
          'id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)'
        )
        .eq('nursery_id', nurseryId)
        .neq('status', 'void')
        .order('created_at', { ascending: false });
      if (data) {
        setInstances(data as unknown as PlantInstance[]);
      }
    } finally {
      setRefreshing(false);
    }
  };

  return (
    <>
      <button
        type="button"
        onClick={() => {
          refreshInstances();
          setOpen(true);
        }}
        className="inline-flex items-center gap-2 rounded-xl border border-[#2E7D32]/30 bg-[#E8F5E9] px-4 py-2.5 text-sm font-semibold text-[#2E7D32] shadow-sm transition hover:bg-[#d8eedb]"
      >
        <QrCode className="h-4 w-4" />
        Muestras con nombre ({instances.length})
      </button>

      {open && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-sm">
          <div className="flex max-h-[85vh] w-full max-w-2xl flex-col rounded-3xl bg-white p-6 shadow-xl">
            <div className="mb-3 flex items-center justify-between">
              <div>
                <h2 className="text-lg font-bold text-neutral-900">
                  Muestras QR con Nombre Propio ({instances.length})
                </h2>
                <p className="text-xs text-neutral-500">
                  Cada muestra asigna un nombre irrepetible en el primer escaneo.
                </p>
              </div>
              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={refreshInstances}
                  disabled={refreshing}
                  className="rounded-lg border border-neutral-200 px-2.5 py-1 text-xs font-semibold text-neutral-700 hover:bg-neutral-50 disabled:opacity-50"
                >
                  {refreshing ? 'Actualizando...' : 'Actualizar'}
                </button>
                <button
                  type="button"
                  onClick={() => setOpen(false)}
                  className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
                >
                  <X className="h-5 w-5" />
                </button>
              </div>
            </div>

            <div className="flex-1 space-y-2 overflow-y-auto pr-1">
              {instances.length === 0 ? (
                <div className="py-8 text-center text-xs text-neutral-500">
                  No hay muestras creadas todavía. Imprimí etiquetas PDF con la
                  opción de nombres propios activada para generarlas.
                </div>
              ) : (
                instances.map((inst) => {
                  const plant = plants.find((p) => p.id === inst.plant_id);
                  if (!plant) return null;
                  const assignedName = inst.display_name || inst.plant_names?.name || null;
                  return (
                    <div
                      key={inst.id}
                      className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-neutral-200 p-3"
                    >
                      <div className="min-w-0 flex-1">
                        <div className="flex items-center gap-2">
                          <span className="truncate text-sm font-bold text-neutral-900">
                            {plant.name}
                          </span>
                          <span
                            className={`rounded-full px-2 py-0.5 text-[11px] font-semibold ${
                              assignedName
                                ? 'bg-[#E8F5E9] text-[#2E7D32]'
                                : 'bg-amber-50 text-amber-700'
                            }`}
                          >
                            {assignedName
                              ? `Activada: ${assignedName}`
                              : 'Pendiente (1er escaneo)'}
                          </span>
                        </div>
                        <div className="mt-0.5 text-[11px] text-neutral-500">
                          Token: <code className="font-mono">{inst.qr_token}</code>
                        </div>
                      </div>
                      <div className="flex items-center gap-1.5">
                        <button
                          type="button"
                          onClick={() =>
                            setQrTarget({ plant, token: inst.qr_token })
                          }
                          className="inline-flex items-center gap-1 rounded-lg border border-neutral-200 bg-white px-2.5 py-1.5 text-xs font-semibold text-neutral-700 hover:bg-neutral-50"
                        >
                          <QrCode className="h-3.5 w-3.5" />
                          Ver QR
                        </button>
                        <Link
                          href={`/q/${plant.short_code}?i=${inst.qr_token}`}
                          target="_blank"
                          className="inline-flex items-center gap-1 rounded-lg bg-[#2E7D32] px-3 py-1.5 text-xs font-semibold text-white hover:bg-[#256628]"
                        >
                          <ExternalLink className="h-3.5 w-3.5" />
                          Probar
                        </Link>
                      </div>
                    </div>
                  );
                })
              )}
            </div>
          </div>
        </div>
      )}

      {qrTarget && (
        <div
          className="fixed inset-0 z-[60] flex items-center justify-center bg-black/45 p-4 backdrop-blur-sm"
          onClick={() => setQrTarget(null)}
        >
          <div
            className="w-full max-w-sm rounded-3xl bg-white p-6 text-center shadow-xl"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="mb-3 flex items-center justify-between">
              <span className="text-xs font-bold tracking-widest text-[#2E7D32]">
                {nurseryName.toUpperCase()}
              </span>
              <button
                type="button"
                onClick={() => setQrTarget(null)}
                className="rounded-lg p-1 text-neutral-400 hover:bg-neutral-100"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <div className="mx-auto mb-4 flex w-full max-w-[216px] items-center justify-center rounded-2xl border border-neutral-200 bg-white p-3">
              <QrSvg
                value={getPublicPlantUrl(qrTarget.plant.short_code, qrTarget.token)}
                size={190}
              />
            </div>
            <h3 className="text-lg font-bold text-neutral-900">
              {qrTarget.plant.name}
            </h3>
            <p className="text-xs italic text-neutral-500">
              {qrTarget.plant.scientific_name}
            </p>
            <p className="mt-3 break-all rounded-lg bg-neutral-100 px-3 py-1.5 text-xs text-neutral-600">
              {getPublicPlantUrl(qrTarget.plant.short_code, qrTarget.token)}
            </p>
          </div>
        </div>
      )}
    </>
  );
}
