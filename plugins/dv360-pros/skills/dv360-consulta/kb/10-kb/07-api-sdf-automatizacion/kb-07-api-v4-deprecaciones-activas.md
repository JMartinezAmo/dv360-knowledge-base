---
id: kb-07-api-v4-deprecaciones-activas
area: 07-api-sdf-automatizacion
title: "Deprecaciones activas y métodos removidos en la API DV360 v4 (jun 2025 – jun 2026)"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16923375
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15874746
    type: oficial
related: [kb-07-api-v4-estado, kb-07-sdf-v10-estado, kb-01-io-targeting-consolidacion-2026]
tags: [api_v4, deprecaciones, metodos_removidos, sdf_v6, generateDefault, sunstones]
---

# Deprecaciones activas y métodos removidos en la API DV360 v4 (jun 2025 – jun 2026)

**TL;DR** — A fecha 2026-06-12, los siguientes elementos están **oficialmente removidos o deprecados** en la API v4: (1) métodos de targeting en Campaign/IO `listAssignedTargetingOptions` y `targetingTypes.assignedTargetingOptions.{get,list,create,delete}`; (2) `advertisers.lineItems.generateDefault`; (3) **SDF v6** (sunset 2025-04-30, soporte retirado 2025-07-31). Además, **features de producto** deprecadas con impacto en API/SDF: **bid multiplier for fixed bidding** (May 2025), **lifetime frequency capping** (Feb 28, 2025), **manual PG deal creation** (Mar 2026).

## Contexto

La DV360 API v4 está sometida a deprecaciones continuas como parte de la estrategia de Google de consolidar superficies. La práctica recomendada es consultar la sección "Deprecations page" referenciada desde cada release (no siempre detallada en la página principal) y, sobre todo, **leer cada release notes** antes de upgrades de versión, porque las remociones se anuncian ahí con efecto inmediato.

## Detalle

**Métodos removidos (efectivos desde release 2026-04-14)** — [release notes](https://developers.google.com/display-video/api/release-notes):

| Servicio.Método | Estado | Razón |
|-----------------|--------|-------|
| `advertisers.campaigns.listAssignedTargetingOptions` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.campaigns.targetingTypes.assignedTargetingOptions.get` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.campaigns.targetingTypes.assignedTargetingOptions.list` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.insertionOrders.listAssignedTargetingOptions` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.insertionOrders.targetingTypes.assignedTargetingOptions.create` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.insertionOrders.targetingTypes.assignedTargetingOptions.delete` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.insertionOrders.targetingTypes.assignedTargetingOptions.get` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.insertionOrders.targetingTypes.assignedTargetingOptions.list` | Removed | Targeting consolidation Q1 2026 |
| `advertisers.lineItems.generateDefault` | Removed | Sustituir por construcción manual o SDF |

**Versiones/formato deprecados**:
- **SDF v6**: sunset 2025-04-30; soporte retirado explícitamente en release del [2025-07-31](https://developers.google.com/display-video/api/release-notes).
- v7 y v8 sin anuncio de deprecation localizado, pero la estrategia de Google es mantener las 2-3 últimas. Validar en la [SDF format docs](https://developers.google.com/display-video/api/structured-data-file/format) si la versión usada sigue soportada.

**Features de producto deprecadas con impacto en API/SDF** (no son métodos removidos, pero cambian el modelo de uso):

- **Bid multiplier for fixed bidding** — Deprecated May 2025. Sustituir por [custom bidding](https://support.google.com/displayvideo/answer/15874746).
- **Lifetime frequency capping** — Deprecated Feb 28, 2025. Máximo 30 días en todas las inventory types. DV360 auto-reduce affected caps si no se ajustan manualmente.
- **Manual non-PG deal creation** — Deprecated (estimado Q2 2026). Deal Sync API es el método exclusivo.
- **Manual PG deal creation** — Deprecated Mar 2026. Deal Sync API exclusivo; existing manual PG deals unaffected.
- **Cross Campaign Optimization (CCO/CAO)** — Deprecated Sep 1, 2025. PG deals ya no pueden añadirse a multiple LIs.
- **Bid multiplier for fixed bidding** y **lifetime frequency cap** son los dos grandes cambios de Q1 2025; ambos requieren migración de advertisers.
- **YouTube Trueview Inventory Availability Report** — Deprecated Mar 1, 2025. Usar planning & forecasting + view spend over time.

## Gotchas

- **Las deprecaciones se anuncian dos veces**: en announcement del Help Center (timing) y en release notes (efecto técnico). Si solo lees una fuente, te pierdes la otra.
- **"Removed" en release notes no siempre significa que la API devuelve 404** — en muchos casos Google desactiva el path pero devuelve un error de servidor genérico. **Test antes de migrar**, no asumas.
- **Las features deprecadas no se borran retroactivamente**: si un advertiser tiene un LI con lifetime frequency cap, sigue funcionando hasta que DV360 lo auto-reduzca (post Feb 28, 2025). Esto significa que monitorización de advertisers en producción es necesaria.
- **CCO deprecation** es silenciosa: PG deals que estaban en multiple LIs siguen siendo visibles en UI, pero los non-default LIs simplemente "stop serving" sin error claro.

## Para ampliar

- [DV360 API Deprecations page](https://developers.google.com/display-video/api/deprecations) (referenciada en cada release).
- [Announcement Q1 2025 reporting](https://support.google.com/displayvideo/answer/15874746) y [Q1 2026 updates](https://support.google.com/displayvideo/answer/16923375) — contexto de producto.
- [SDF Format Documentation](https://developers.google.com/display-video/api/structured-data-file/format) — schema por versión.
