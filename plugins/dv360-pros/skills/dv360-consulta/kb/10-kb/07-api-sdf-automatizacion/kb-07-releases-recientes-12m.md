---
id: kb-07-releases-recientes-12m
area: 07-api-sdf-automatizacion
title: "DV360 API release notes resumen jul 2025 – jun 2026: 6 releases, 5 hitos (SDF v10, Demand Gen GA, EU political, IO targeting removal, v4 GA previa)"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
related: [kb-07-sdf-v10-estado, kb-07-api-v4-estado, kb-07-demand-gen-ga, kb-07-api-v4-deprecaciones-activas, kb-01-eu-political-ads-declaracion, kb-01-io-targeting-consolidacion-2026, kb-05-optimized-targeting-bug-fix]
tags: [api_releases, resumen, sdf_versions, exchange_enums, third_party_vendors, geo_regions, targeting_types]
---

# DV360 API release notes resumen jul 2025 – jun 2026: 6 releases, 5 hitos

**TL;DR** — Entre julio 2025 y junio 2026 hubo **6 releases** de la DV360 API v4. Los 5 hitos que toda integración debe conocer: **(1) 2025-07-31** IO/Campaign targeting re-added + SDF v6 sunset; **(2) 2025-08-21** EU political ads `containsEuPoliticalAds` + SDF v9; **(3) 2025-10-27** adAssets service + SDF v9.1/v9.2; **(4) 2026-04-14** Demand Gen beta (allowlist) + removal definitivo de métodos IO/Campaign targeting; **(5) 2026-06-10** Demand Gen GA + SDF v10.

## Contexto

El changelog técnico de la API v4 (https://developers.google.com/display-video/api/release-notes) es la fuente canónica de cambios. Esta nota es un **índice cronológico** para que un LLM sepa en qué release buscar un cambio concreto. Cada release individual es de unas 1000-3000 chars; agregados dan contexto útil.

## Detalle

**Tabla cronológica** (orden cronológico de releases):

| Fecha | Tipo | Hito principal |
|-------|------|----------------|
| 2025-07-31 | Feature + Removal | Re-add Campaign/IO targeting in v4; SDF v6 sunset (2025-04-30). |
| 2025-08-21 | Feature + Warning | EU political ads declaration; SDF v9; `containsEuPoliticalAds` field; bulk update support. |
| 2025-10-27 | Feature | adAssets service (upload/create/get/list); SDF v9.1 + v9.2; youtubeAssetAssociations; adPolicy field. |
| 2026-02-17 | Bug fix | Optimized targeting con bid strategies incompatibles. |
| 2026-04-14 | Feature + Removal | Demand Gen beta (allowlist); removal de IO/Campaign targeting methods + `lineItems.generateDefault`; SDF v10 no, eso es June. |
| 2026-06-10 | Feature + GA | Demand Gen GA; SDF v10; `youtubeChannelPackDetails`; `allowNonSkippableInStream`; nuevos enums. |

**Cambios estructurales en 12 meses (resumen)**:

- **SDF versions**: v6 sunset (jul 2025) → v8.1 (apr 2025) → v9 (ago 2025) → v9.1/v9.2 (oct 2025) → v10 (jun 2026).
- **Demand Gen**: invisible (Q4 2025) → adAssets + retrieval (oct 2025) → beta (apr 2026) → GA (jun 2026).
- **v4 targeting methods**: removidos (feb 2025 beta) → re-added (jul 2025) → removidos definitivamente (apr 2026).
- **EU political ads**: introducido campo (ago 2025) → mandatory declaration (sep 2025) → enforcement (sep 2025+).
- **Exchanges añadidos**: EXCHANGE_COMMERCE_GRID, EXCHANGE_SPOTIFY (abr 2025); EXCHANGE_CADENT (abr 2026); EXCHANGE_EXTE (jun 2026).
- **Third party vendors añadidos**: THIRD_PARTY_VENDOR_TRANSUNION (jul 2025); 9 vendors nuevos (abr 2026).
- **Geo regions**: GEO_REGION_TYPE_POST_TOWN (abr 2026); GEO_REGION_TYPE_WARD (jun 2026).
- **Targeting types**: TARGETING_TYPE_CONTENT_THEME (abr 2025); TARGETING_TYPE_YOUTUBE_CHANNEL_PACK (jun 2026).
- **Audio content types**: 4 nuevos (jun 2026) — CATCH_UP_RADIO, TEXT_TO_SPEECH, VIDEO_GAME, WEB_RADIO.

## Gotchas

- **Los enums se añaden, no se re-numeran**: si tu código tiene un switch sobre `SdfVersion` o `Exchange`, los nuevos valores se añaden al final. Un `default` branch catch-all es buena práctica.
- **El "removal" en release 2026-04-14 se refiere a métodos ya sunset en febrero**: el cutover real fue en Q1 2026, el release notes solo certifica la remoción. Quien tenía código apuntando a esos métodos, dejó de funcionar 2 meses antes.
- **Las release notes no siempre documentan deprecaciones con la misma profundidad**: el link a "deprecations page" (https://developers.google.com/display-video/api/deprecations) es donde Google centraliza el histórico, pero conviene revisarlo aparte.
- **El gap entre feb 2025 (v4 beta) y mar 2025 (v4 GA) es muy corto**: cualquier integración que empezó en beta tuvo menos de 2 meses para migrar antes de GA.
- **El cross-over v3/v4 sigue activo**: features siguen apareciendo en ambas versiones en algunos releases. La estrategia de Google es empujar a v4, pero no hay sunset formal de v3 anunciado hasta la fecha.

## Para ampliar

- [API Release Notes](https://developers.google.com/display-video/api/release-notes) — fuente primaria.
- [DV360 API Deprecations page](https://developers.google.com/display-video/api/deprecations) — histórico de deprecaciones (link mencionado en cada release).
