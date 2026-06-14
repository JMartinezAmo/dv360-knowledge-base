---
id: kb-07-demand-gen-ga
area: 07-api-sdf-automatizacion
title: "Demand Gen en DV360 API: timeline desde beta hasta GA (2025-10 a 2026-06)"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16062960
    type: oficial
  - url: https://developers.google.com/display-video/api/guides/tasks/serve-demand-gen-ad/overview
    type: oficial
related: [kb-04-vac-deprecacion-demand-gen, kb-07-api-v4-estado, kb-07-sdf-v10-estado]
tags: [demand_gen, api_v4, ga, beta, allowlist, ad_group, line_item, adGroupAd, demandGenVideoAd, demandGenImageAd]
---

# Demand Gen en DV360 API: timeline desde beta hasta GA (2025-10 a 2026-06)

**TL;DR** — A fecha 2026-06-12, **Demand Gen está en GA en la API v4** desde el 2026-06-10 (rollout a todos los partners completo el 2026-06-24). La beta arrancó en abril 2026 (allowlist) y los assets llegaron en octubre 2025. Recursos manejables: `LineItem` con `LineItemType = LINE_ITEM_TYPE_DEMAND_GEN`, `AdGroup` con `AdGroupFormat = AD_GROUP_FORMAT_DEMAND_GEN`, y `AdGroupAd` con `demandGenVideoAd`, `demandGenImageAd`, `demandGenCarouselAd`, `demandGenProductAd`.

## Contexto

Demand Gen sustituye a YouTube & partners video action line items. La transición tiene dos dimensiones: producto (los LIs en sí, con sus formatos y audiencias) y API (cómo se gestionan masivamente). Esta nota cubre solo la dimensión API.

## Detalle

**Cronología API** ([release notes](https://developers.google.com/display-video/api/release-notes)):

| Fecha | Hito API |
|-------|----------|
| 2025-10-27 | `advertisers.adAssets` service añadido (upload/create/bulkCreate/get/list para YouTube + Demand Gen Ad assets). Soporte para retrieving **Demand Gen Ads** via `advertisers.adGroupAds`. |
| 2026-04-14 | **Demand Gen beta** (allowlist only). Creación/eliminación/update de LIs, ad groups, ads y targeting. Campos nuevos: `AdGroup.adGroupInventoryControl`, `AdGroupAd.dcmTrackingInfo`, `LineItem.optimizeFixedBidding`, `LineItem.demandGenSettings`, `BiddingStrategy.demandGenBid`, `TargetingExpansionConfig.excludeDemographicExpansion`. Enums: `AD_GROUP_FORMAT_DEMAND_GEN`, `LINE_ITEM_TYPE_DEMAND_GEN`. |
| 2026-06-10 | **Demand Gen GA**. Full rollout a todos los partners el 2026-06-24. Recursos en `list` responses y fully manageable. Guía oficial publicada: [serve Demand Gen ads](https://developers.google.com/display-video/api/guides/tasks/serve-demand-gen-ad/overview). |
| 2026-06-10 | v4 fields añadidos: `AssignedTargetingOption.youtubeChannelPackDetails`, `VideoAdInventoryControl.allowNonSkippableInStream`. Enum: `TARGETING_TYPE_YOUTUBE_CHANNEL_PACK`, `AudioContentType.*` (4 nuevos), `Exchange.EXCHANGE_EXTE`, `GeoRegionType.GEO_REGION_TYPE_WARD`. |

**Recursos y campos clave para Demand Gen**

- `LineItem.lineItemType = LINE_ITEM_TYPE_DEMAND_GEN`
- `LineItem.demandGenSettings` (beta field, ahora GA)
- `AdGroup.adGroupFormat = AD_GROUP_FORMAT_DEMAND_GEN`
- `AdGroup.adGroupInventoryControl` (beta field)
- `AdGroupAd` tipos: `demandGenVideoAd`, `demandGenImageAd`, `demandGenCarouselAd`, `demandGenProductAd` (los cuatro son campos del mismo objeto, no recursos separados)
- `BiddingStrategy.demandGenBid` (campo añadido en beta)
- `advertisers.adAssets` service para gestionar assets reutilizables

**Limitaciones pre-GA que se resolvieron en 2026-06-10**: durante la beta, los Demand Gen LIs/AdGroups no eran recuperables con `get/list` para partners fuera del allowlist, y no se podían crear/eliminar/actualizar con `create/delete/patch`. Desde GA, todos los partners pueden operar.

## Gotchas

- **El `AdGroup` parent de un `AdGroupAd` Demand Gen no es recuperable vía API** (sigue siendo así tras GA, per release 2025-10-27). Esto rompe la suposición típica de "parent → child lookup".
- **Un `AdGroupAd` se identifica como Demand Gen por la ausencia de `ad_details` fields set**, no por tener un campo `adType`. Si tu código asume tipos por presencia de campos, falla.
- **Las Demand Gen ads son recuperables** via `advertisers.adGroupAds.get` desde oct 2025, pero LIs/AdGroups siguen sin ser recuperables (salvo en GA pleno, donde ya sí). El acceso es desigual entre los tres recursos.
- **`youtubeAssetAssociations`** tiene create/delete solo para subset de customers (informed subset) — no es público.

## Para ampliar

- [Serve Demand Gen ads guide](https://developers.google.com/display-video/api/guides/tasks/serve-demand-gen-ad/overview) — guía canónica post-GA.
- [Anuncio Q1 2026](https://support.google.com/displayvideo/answer/16923375) — contexto de la migración VAC → Demand Gen a nivel producto.
- [Announcement YouTube video action → Demand Gen](https://support.google.com/displayvideo/answer/16062960) — diferencias de inventario/formatos.
