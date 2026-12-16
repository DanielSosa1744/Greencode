-- Reclassify legacy 'Exterior' rows in public.plants to match their reclassified master_species category
-- (fallback 'Árboles y Arbustos' for any custom nursery plant not present in master_species)
UPDATE public.plants p
SET category = COALESCE(
  (
    SELECT ms.category
    FROM public.master_species ms
    WHERE ms.category <> 'Exterior'
      AND (
        lower(ms.name) = lower(p.name)
        OR (
          p.scientific_name IS NOT NULL
          AND p.scientific_name <> ''
          AND lower(ms.scientific_name) = lower(p.scientific_name)
        )
      )
    LIMIT 1
  ),
  'Árboles y Arbustos'
)
WHERE p.category = 'Exterior';
