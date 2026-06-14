---
id: kb-06-iar-instant-reporting
area: 06-measurement-brand-safety
title: "Inventory Availability Reports (IAR): migración a Instant Reporting, phased rollout desde June 2026"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/17014737
    type: oficial
  - url: https://support.google.com/displayvideo/answer/17006423
    type: oficial
related: [kb-06-impression-counting-begin-to-render, kb-06-unique-reach-overlap-2026]
tags: [iar, instant_reporting, inventory_availability, migration, phased_rollout, jun_2026]
---

# Inventory Availability Reports (IAR): migración a Instant Reporting, phased rollout desde June 2026

**TL;DR** — A fecha 2026-04 (instant access a IAR en DV360 Instant Reporting interface, [answer 17014737](https://support.google.com/displayvideo/answer/17014737)) y **phased rollout desde June 2026** ([Q2 2026](https://support.google.com/displayvideo/answer/17006423)), los **Inventory Availability Reports (IAR)** migran de legacy offline reporting a **instant reporting**. El rollout es **phased**, empezando por el 10% de usuarios en June 2026. Elimina el wait time asociado a offline report generation.

## Contexto

Los IAR son reports críticos para planning: muestran inventario disponible por dimension (geo, exchange, formato, etc.). Hasta abril 2026, los reports se generaban offline y tardaban horas/días. El shift a instant reporting permite análisis en tiempo casi real, con el trade-off de que la base de datos puede tener latencia de minutos (vs horas) pero el "delta" respecto a la realidad es similar.

## Detalle

**Timeline**:

- **Estimated April 2026** ([17014737](https://support.google.com/displayvideo/answer/17014737)): IAR integrado en DV360 Instant Reporting interface. Faster analysis y visualization de inventory trends, potential reach. Elimina wait time de offline report generation.
- **Phased rollout begins June 2026**, initially affecting 10% of users ([17006423](https://support.google.com/displayvideo/answer/17006423)). No action required, pero encouraged to use instant reporting.

**Cambios en la experiencia de usuario**:

- **Antes (offline)**: usuario configura report, lo enqueue, espera hours/days para download.
- **Después (instant)**: report available en segundos en la misma interface que otros instant reports (Reach, Standard, Floodlight).

**Cambios en dimensions y naming (Q1 2026 update, [16923375](https://support.google.com/displayvideo/answer/16923375))**:

- **Gender dimension values** en Inventory Availability reports: "M"/"F" → "Male"/"Female".
- Varias dimension renames (Placement, Placement ID, YouTube Ad Video, etc.) para consistency entre UI y file names.

## Gotchas

- **El phased rollout del 10% en June 2026** significa que no todos los usuarios ven el cambio a la vez. Si tu equipo reporta "yo lo veo y tú no", es por el rollout, no por configuración.
- **Reports descargados (CSV/Excel)**: la integración es a la interface. Si tu pipeline descarga IARs vía API, **verifica que el endpoint sigue siendo el mismo** y que el formato del file name coincide con los renames (Placement, Placement ID, etc.).
- **Cache effect**: instant reports pueden tener resultados ligeramente distintos entre dos ejecuciones separadas por minutos, porque la underlying data está más fresca. Si necesitas snapshots deterministas, **exporta el resultado a BigQuery / Data Transfer** en lugar de confiar en la vista instant.
- **El phased rollout NO significa que el legacy offline reporting desaparezca** en June 2026 para todos. La fase 10% es solo el inicio. Esperar a anuncio de sunset para confirmar.
- **Cross-reference con [Q1 2026 updates](https://support.google.com/displayvideo/answer/16923375)**: hay cambios de dimensions y metrics en IAR que aplican en March 2026, antes del phased rollout de instant access. Auditar dependencies antes del cutover.

## Para ampliar

- [Unique reach and inventory availability updates April 2026](https://support.google.com/displayvideo/answer/17014737) — fuente canónica del instant access.
- [Q2 2026 updates](https://support.google.com/displayvideo/answer/17006423) — phased rollout June 2026.
- [Q1 2026 updates](https://support.google.com/displayvideo/answer/16923375) — dimension renames en IAR.
