---
id: kb-07-api-v4-estado
area: 07-api-sdf-automatizacion
title: "Estado de la API DV360 v4: GA, métodos reintroducidos y sunset del targeting en IO/Campaign"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16923375
    type: oficial
related: [kb-01-io-targeting-consolidacion-2026, kb-07-api-v4-deprecaciones-activas, kb-07-demand-gen-ga]
tags: [api_v4, ga, public_beta, removal, deprecation, targeting]
---

# Estado de la API DV360 v4: GA, métodos reintroducidos y sunset del targeting en IO/Campaign

**TL;DR** — A fecha 2026-06-12 la **API v4 está en GA** desde 2025-03-27. El targeting a nivel Campaign e Insertion Order fue **reintroducido** el 2025-07-31 (en v4) y **vuelve a ser removido** el 2026-02-23 (ejecutado en Q1 2026). El release de 2026-04-14 también removió métodos sunset previamente. Demand Gen está en GA en v4 desde 2026-06-10, full rollout a partners el 2026-06-24.

## Contexto

La API DV360 tuvo durante 2024-2025 un periodo de transición v3→v4 turbulento: la v4 beta (2025-02-13) removió targeting de Campaign e IO como preludio a la consolidación. Esa decisión se revertió parcialmente en julio 2025 para mantener parity con v3, y luego se ejecutó definitivamente en febrero 2026 cuando la consolidación se hizo efectiva en producto.

## Detalle

**Cronología de v4** ([release notes](https://developers.google.com/display-video/api/release-notes)):

| Fecha | Estado | Notas |
|-------|--------|-------|
| 2024-12-04 | v3 release (baseline) | — |
| 2025-02-13 | v4 **public beta** | Removal de Campaign/IO targeting methods; rename de `FirstAndThirdPartyAudience` → `FirstPartyAndPartnerAudience`. |
| 2025-03-27 | v4 **GA** | "Moved v4 out of public beta and into general availability." |
| 2025-07-31 | v4 re-adds targeting | Re-added support para Campaign y Insertion Order targeting (functionality identical to v3) + video ad inventory control. **También**: removal de SDF v6 (sunset 2025-04-30). |
| 2026-02-23 | Targeting consolidation en producto | Removal del targeting de Campaign e IO en **UI, API y SDF** ([announcement Q1 2026](https://support.google.com/displayvideo/answer/16923375)). |
| 2026-04-14 | v4 Demand Gen beta (allowlist) | + `adGroupInventoryControl`, `demandGen*Ad` fields, `LineItem.optimizeFixedBidding`, `LineItem.demandGenSettings`. Methods `generateDefault` y los de IO/Campaign targeting `list/get/create/delete` **oficialmente removidos**. |
| 2026-06-10 | v4 Demand Gen **GA** | Full rollout a partners el 2026-06-24. |

**Estado de los targeting methods (2026-04-14)**

Métodos listados como "Removed Methods (Sunset Earlier This Year)" en el release 2026-04-14:
- `advertisers.campaigns.listAssignedTargetingOptions`
- `advertisers.campaigns.targetingTypes.assignedTargetingOptions.get/list`
- `advertisers.insertionOrders.listAssignedTargetingOptions`
- `advertisers.insertionOrders.targetingTypes.assignedTargetingOptions.create/delete/get/list`
- `advertisers.lineItems.generateDefault`

Esto confirma que la remoción anunciada en Q1 2025 reporting y ejecutada en Q1 2026 (Feb 23) **se aplicó también a la API v4**, no solo a UI/SDF.

## Gotchas

- **Migración v3→v4**: la guía oficial de migración sigue vigente. Quien no haya migrado debe hacerlo antes de que v3 se deprecate formalmente (sin fecha confirmada hasta la fecha).
- **Parity v3↔v4 en targeting** solo duró de jul 2025 a feb 2026. Si el código se escribió contra v4 en ese intervalo, **ya no funciona en producción** desde feb 2026. Hay que mover el targeting a nivel Partner/LineItem.
- **Generación de default LI**: `advertisers.lineItems.generateDefault` removido. Si el workflow dependía de auto-generar LI defaults, hay que construir el LI a mano o usar SDF.

## Para ampliar

- [DV360 API v4 docs](https://developers.google.com/display-video/api/reference/rest) — referencia REST por servicio.
- [Announcement Q1 2026](https://support.google.com/displayvideo/answer/16923375) — contexto del producto sobre la consolidación.
- [Blog post 2025-11](https://ads-developers.googleblog.com/2025/11/upcoming-changes-to-targeting-in.html) — guía para developers sobre los cambios de targeting.
