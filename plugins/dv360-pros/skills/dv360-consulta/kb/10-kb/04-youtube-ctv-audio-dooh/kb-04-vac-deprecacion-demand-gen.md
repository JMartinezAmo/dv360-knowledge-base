---
id: kb-04-vac-deprecacion-demand-gen
area: 04-youtube-ctv-audio-dooh
title: "YouTube video action line items deprecados: pause+archive el 2026-02-28, upgrade a Demand Gen"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16062960
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16923375
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15598924
    type: oficial
related: [kb-04-demand-gen-vs-vac-diferencias, kb-07-demand-gen-ga, kb-01-io-targeting-consolidacion-2026]
tags: [video_action, vac, demand_gen, youtube, deprecation, archive, line_items, feb_2026]
---

# YouTube video action line items deprecados: pause+archive el 2026-02-28, upgrade a Demand Gen

**TL;DR** — A fecha 2026-02-28, **todos los YouTube video action campaign (VAC) line items** en DV360 — activos, pausados o completados — fueron **pausados y archivados automáticamente** por Google. La opción de crear nuevos VAC LIs se había retirado en abril 2025. La alternativa es **Demand Gen**, que ofrece inventario y formatos ampliados. A fecha 2026-06-12, la migración masiva está completada en la UI pero quedan advertisers con LIs archivados que conviene auditar.

## Contexto

YouTube video action line items eran el formato de LI estándar para campañas de YouTube orientadas a acción (tráfico, conversiones) con targeting y puja en la superficie YouTube + Google Video Partners. Demand Gen, introducido en DV360 en 2024, es la **evolución** que añade inventarios y formatos publicitarios. La migración es total, no opcional.

## Detalle

**Timeline** ([announcement 16062960](https://support.google.com/displayvideo/answer/16062960)):

| Fecha | Acción |
|-------|--------|
| 2024 (Demand Gen launch en DV360) | Demand Gen disponible como LI type alternativo. |
| 2025-04 | Option to create new video action campaigns **REMOVED** from DV360. |
| 2025-03 / 2025-04 | Inventory source controls de Demand Gen pasan a ad group level. |
| 2026-02-28 | **ALL VAC LIs paused and archived** (incluyendo active, paused, completed). |
| 2026-04 (Q1 2026 updates, [answer 16923375](https://support.google.com/displayvideo/answer/16923375)) | Confirmación: "VAC line items will be paused to complete Demand Gen upgrade" (Estimated Feb 28, 2026). |

**Lo que se pierde con la migración** (funcionalidades VAC no disponibles en Demand Gen, [announcement 16062960](https://support.google.com/displayvideo/answer/16062960)):

- **Line item-level frequency caps** — Demand Gen solo tiene IO/campaign-level y ad-group-level.
- **Lead form ads (beta)** — extensión solo VAC.
- **Affiliate location assets (beta)** — extensión solo VAC.

**Lo que se gana con Demand Gen**:

- **Inventario ampliado**: Discover, Gmail (VAC no tenía), Shorts, YouTube, GDN (image+video).
- **Formatos ampliados**: in-feed image, Shorts image, carousel ads, product-only ads (VAC solo video).
- **Audiencia**: Lookalike audiences (nuevo en Demand Gen).
- **Bidding**: Maximize clicks (nuevo en Demand Gen).
- **Reporting**: Ad format reporting (segmentación por In-Feed, Skippable in-stream, Shorts).

**Recomendaciones de migración** ([announcement 16062960](https://support.google.com/displayvideo/answer/16062960)):

- *Setup*: same conversion goals y settings; consolidate LI structure; combine audience themes.
- *Audience*: replicate de VAC comparables; test Lookalikes.
- *Budget*: conversion-based: daily budget > 20x expected CPA. Value-based: > 20x (expected avg conversion value / tROAS).
- *Bidding*: try similar bid levels, set conversion-based + value-based appropriately.

**Estrategias de transición**:

1. **Shift budgets** de VAC LIs a Demand Gen LIs (preservar la mayor parte del spend).
2. **Create new Demand Gen LIs** mirroring strategy y organization de existing VAC LIs (recomendado para casos complejos).

## Gotchas

- **LIs completados también se archivan**: aunque no estén sirviendo, el archive elimina la visibilidad histórica. Si necesitas reporting retrospectivo de VAC, **exporta antes de Feb 28, 2026** o extrae datos de BigQuery via Data Transfer.
- **Frecuencia caps son el punto de fricción principal**: si una campaña VAC dependía de LI-level frequency cap (no soportado en Demand Gen), hay que rediseñar la estrategia de cap. La opción es ad-group level o campaign/IO level, pero ambas son más amplias.
- **Audience expansion a Lookalike (Jun 15, 2026)**: la migración a lookalike no es automática en el upgrade. Hay que aplicar Lookalike manualmente a las campañas migradas.
- **Demand Gen no es "rename" de VAC**: el inventory mix cambia (incluye Discover, Gmail, GDN image), lo que afecta a la demografía efectiva y al contexto de marca. Migrar 1:1 sin revisar el plan de medios puede dar resultados distintos.
- **Bidding goal alignment (Q2 2026, Aug 12, 2026)**: la deprecación de creative rotation settings de Display/Video LIs aplica también a Demand Gen. Los migrated LIs se ajustan automáticamente a "aligned rotation" para que creative selection match el bidding goal.

## Para ampliar

- [Anuncio YouTube video action → Demand Gen](https://support.google.com/displayvideo/answer/16062960) — fuente canónica con tabla comparativa inventario/formatos/audiencia/bidding.
- [Announcement Q1 2026](https://support.google.com/displayvideo/answer/16923375) — confirmación del pause+archive.
- [Learn more about Demand Gen](https://support.google.com/displayvideo/answer/15598924) — overview enlazado desde el announcement.
