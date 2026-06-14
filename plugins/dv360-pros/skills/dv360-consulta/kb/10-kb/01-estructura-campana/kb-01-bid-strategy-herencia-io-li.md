---
id: kb-01-bid-strategy-herencia-io-li
area: 01-estructura-campana
title: "Bid strategy: cómo se hereda del IO al LI, automated vs manual, y compatibilidad con optimized targeting"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/2997422
    type: oficial
  - url: https://support.google.com/displayvideo/answer/2696705
    type: oficial
  - url: https://support.google.com/displayvideo/answer/2696705
    type: oficial
related: [kb-01-jerarquia-partner-advertiser-campaign-io-li, kb-05-optimized-targeting-bug-fix]
tags: [bid_strategy, automated_bidding, maximize_performance, maximize_brand, target_cpa, target_roas, fixed_bid, optimized_targeting]
---

# Bid strategy: cómo se hereda del IO al LI, automated vs manual, y compatibilidad con optimized targeting

**TL;DR** — En DV360, la **bid strategy se configura a nivel de Line Item**, pero el **IO determina qué bid strategies son válidas** según su objective (Brand awareness, Clicks, Conversion, Custom, IO without objective). Hay dos familias: **automated bid strategies** (DV360 calcula el bid óptimo por impresión basado en prediction signals) y **fixed bidding manual**. Automated strategies son incompatibles con optimized targeting si no son las que el sistema considera compatibles — bug fix Feb 17 2026 corrige un caso donde se aceptaba la combinación inválida.

## Contexto

La bid strategy es el "cerebro" del LI: define cuánto se puja por cada impresión y bajo qué lógica. Entender la herencia IO→LI y las compatibilidades es crítico porque la bid strategy mal configurada genera underspend, overspend, o directamente rechazo del LI al activarlo.

## Detalle

**Bid strategy se configura en el LI** ([Create a LI](https://support.google.com/displayvideo/answer/2891312)). Pero el **IO's objective limita las opciones** ([Create an IO](https://support.google.com/displayvideo/answer/2696705)):

| IO Objective | Bid strategies permitidas | LI types permitidos |
|--------------|----------------------------|---------------------|
| **Brand awareness** | Maximize completed in-view and audible; Maximize custom value/cost; Maximize viewable for at least 10s; Maximize viewable impressions; Maximum CPV; Target CPM; Target CPV; Target custom value/cost; Target viewable impressions; Maximize reach while spending full budget | Display, Video, Mobile app install, Ads in mobile apps, YouTube & partners video, YouTube & partners audio |
| **Clicks** | Maximize clicks; Maximize custom value/cost; Target CPC; Target custom value/cost | Display, Video, Mobile app install, Ads in mobile apps |
| **Conversions** | Maximize conversion value; Maximize conversions; Maximize custom value/cost; Target CPA; Target ROAS | Display, Video, Audio, Mobile app install, Ads in mobile apps, Demand Gen |
| **Custom** | Maximize custom value/cost; Target custom value/cost | Display, Video, Audio, Mobile app install, Ads in mobile apps |
| **IO without objective** | Any | Display, Video, Audio, Mobile app install, Ads in mobile apps, YouTube & partners video, YouTube & partners audio |

**Familias de bid strategies** ([Automated bid strategies](https://support.google.com/displayvideo/answer/2997422)):

**Automated (DV360 calcula bid por impresión)**:
- **Maximize performance** (familia principal):
  - Maximize conversions, Maximize conversion value, Maximize clicks.
  - Opcionalmente con **max CPM cap** (límite superior de CPM promedio).
  - Opcionalmente **prioritizing deals over open auction inventory** (eleva bids al floor del deal targeted; útil para asegurar fill en PMP).
- **Maximize brand** (subfamilia para awareness):
  - Maximize Brand, while prioritizing spending my full budget (eleva bid hasta garantizar gasto total).
  - Maximize viewable for at least 10 seconds.
  - Target viewable CPM.
- **Maximize reach while spending full budget** (alcance).

**Manual (fija el bidder, sin automation)**:
- Fixed bidding (deprecated para bid multipliers, ver [kb-07-api-v4-deprecaciones-activas](../07-api-sdf-automatizacion/kb-07-api-v4-deprecaciones-activas)).
- Target CPM / Target CPV / Target CPC / Target CPA / Target ROAS / Target custom value/cost (con目标和上限 definidos).

**Variables que automated bid strategies usa** ([2997422](https://support.google.com/displayvideo/answer/2997422)):
- Inventory signals.
- Audience lists.
- Creative effectiveness.
- Line item strategies (objetivo declarado en el LI).

**Optimized targeting + bid strategy compatibility** ([bug fix Feb 17 2026](../05-bidding-optimizacion/kb-05-optimized-targeting-bug-fix)):
- `targetingExpansion.enableOptimizedTargeting = true` requiere una bid strategy **compatible**.
- Pre-Feb 2026, el sistema aceptaba la combinación incompatible (bug).
- Post-fix: API rechaza la combinación; cambios de bid strategy del IO auto-setean `enableOptimizedTargeting = false` en LIs hijos.
- **Fixed bidding es explícitamente incompatible con optimized targeting** (per práctica y comunidad, aunque el release notes no enumere las compatibilidades explícitamente — verificar en [optimized targeting docs](https://support.google.com/displayvideo/answer/9146778)).

**Troubleshooting bid strategy** ([2997422](https://support.google.com/displayvideo/answer/2997422) "Advanced troubleshooting"):
- Si el volume/conversion rate cambia de repente, **no siempre es bid-related**. Revisar:
  - Suggestions del sistema.
  - Troubleshooting deals y LIs.
  - Creative approval.
  - Inventory Availability report.
  - Targeting.
  - Publishers.

## Gotchas

- **El bid del LI no es el CPM final**: con automated bidding, el bid es interno y el CPM efectivo resulta del auction win price. El advertiser no controla el bid exacto por impresión.
- **Maximize brand con budget priority** es agresivo: si el LI no está gastando, el sistema sube el bid automáticamente. Riesgo: si el budget es muy bajo, el CPM efectivo puede dispararse. **Monitorear** durante las primeras 48h.
- **Prioritizing deals over open auction** tiene un trade-off: el bid se eleva al floor del deal, así que se gana más inventory del deal, pero el sistema **no comprará el 100%** — solo lo hará si el calculated bid del strategy supera el floor.
- **Cambiar de objective en el IO post-creación** puede invalidar la bid strategy del LI. Migrar entre objectives es delicado.
- **Targeting + bid strategy en LI level** son interdependientes: si reduce targeting (LI muy narrow), el automated bidding tiene menos signals → más variabilidad en delivery. Trade-off: targeting ancho = más escala, menos relevancia; targeting narrow = más relevancia, menos escala.
- **"Maximize conversions" sin conversion tracking configurado** en el advertiser = LI no optimiza hacia nada. Verificar que las Floodlight activities están activas.

## Para ampliar

- [Automated bid strategies](https://support.google.com/displayvideo/answer/2997422) — fuente canónica.
- [Create an IO](https://support.google.com/displayvideo/answer/2696705) — matriz objective × KPI × bid strategy × LI type.
- [Optimized targeting docs](https://support.google.com/displayvideo/answer/9146778) — compatibilidad con bid strategies.
- [Custom bidding](https://support.google.com/displayvideo/topic/6103769) — extensión a medida (no cubierto en esta nota).
