---
id: kb-01-io-targeting-consolidacion-2026
area: 01-estructura-campana
title: "Consolidación IO/Campaign-level targeting: removal el 2026-02-23, impacta UI, API y SDF"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16923375
    type: oficial
  - url: https://ads-developers.googleblog.com/2025/11/upcoming-changes-to-targeting-in.html
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15874746
    type: oficial
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
related: [kb-07-api-v4-estado, kb-07-api-v4-deprecaciones-activas]
tags: [targeting, io, campaign, partner, line_item, consolidation, sdf, api, removal, q1_2026]
---

# Consolidación IO/Campaign-level targeting: removal el 2026-02-23, impacta UI, API y SDF

**TL;DR** — A fecha 2026-02-23, los **targeting settings** y **inventory source settings** ya no se pueden aplicar a nivel **Campaign** o **Insertion Order** en DV360. Las opciones se consolidan a nivel **Partner** y **Line Item** únicamente. La API v4 y el formato SDF reflejan el cambio: los métodos de targeting en Campaign/IO fueron removidos (release notes 2026-04-14) y la UI/SDF dejaron de permitir el set en esos niveles. Anunciado en Q1 2025 reporting, ejecutado en Q1 2026.

## Contexto

La jerarquía Partner > Advertiser > Campaign > IO > LI históricamente permitía aplicar targeting en cualquier nivel, heredándose hacia abajo. En la práctica, esto generaba ambigüedad sobre qué nivel "ganaba" cuando varios especificaban lo mismo, y complicaba la gestión de campañas multi-format. Google optó por **reducir la matriz de superficies** a dos (Partner y LI), que son los niveles donde el targeting tiene sentido funcional.

## Detalle

**Timeline del cambio** ([announcement Q1 2026](https://support.google.com/displayvideo/answer/16923375), Estimated Feb 23, 2026):

- **Antes (anuncio)**: Targeting settings e inventory source settings aplicables a **partner, campaign, IO, LI** levels.
- **Después (effective 2026-02-23)**: Targeting settings e inventory source settings aplicables **solo a partner y LI** levels. UI elimina los paneles en campaign e IO; API y SDF dejan de aceptar assignment en esos niveles.

**Lo que NO cambia** ([announcement](https://support.google.com/displayvideo/answer/16923375)):

> "Note that no settings will be removed from Display & Video 360. All settings will still be available at the line item level. While there will be no impact to serving at launch, your workflows for setting targeting and inventory sources will be at the partner and/or line item level only."

Es decir: **las settings siguen existiendo**, pero la única forma operativa de aplicarlas es Partner o LI. Migración técnica, no feature removal.

**Impacto en API v4** ([release notes 2026-04-14](https://developers.google.com/display-video/api/release-notes)):

Métodos listados como "Removed Methods (Sunset Earlier This Year)":

- `advertisers.campaigns.listAssignedTargetingOptions`
- `advertisers.campaigns.targetingTypes.assignedTargetingOptions.get/list`
- `advertisers.insertionOrders.listAssignedTargetingOptions`
- `advertisers.insertionOrders.targetingTypes.assignedTargetingOptions.create/delete/get/list`

**Impacto en SDF** ([anuncio Q1 2025 reporting](https://support.google.com/displayvideo/answer/15874746)):

> "Removing targeting and inventory source settings at **partner, campaign, and insertion order** levels in DV360, API, and SDF."

La remoción en SDF v9 y v8.1 aplica a las columnas de assignment en esos niveles. Las columnas en LI level permanecen.

**Por qué Partner y LI** (interpretación desde el anuncio):

- **Partner level**: defaults globales del partner, optimizados para consistencia entre todos sus advertisers.
- **LI level**: granularidad real de la entrega. Cada LI ejecuta su propio set de targeting/inventory source.

**Workflow de migración** (por el momento, hasta nuevo aviso):

1. Identificar LIs que heredaban targeting desde IO/Campaign.
2. Replicar el targeting en el LI directamente, o mover el default al Partner level si aplica a todos los LIs del partner.
3. Actualizar SDFs: las columnas de IO/Campaign targeting pasan a ser opcionales/vacías.
4. Validar con un test de un LI antes de aplicar al resto.

## Gotchas

- **El set histórico sigue funcionando en serving** post-Feb 23 — Google no rompe campañas activas, pero **los workflows de edición en esos niveles quedan deshabilitados**. Esto significa que una campaña mal migrada seguirá entregando con su targeting heredado, pero no se puede editar vía UI/API/SDF en esos niveles.
- **Partner-level defaults** se aplican a todos los advertisers del partner. Cargar defaults en partner es una decisión con efecto global, no local.
- **Las herramientas de gestión masiva (bulk edit, scripts) que iteran sobre IOs o Campaigns fallarán** con errores como "Field not writable" o "Method not found" — el error genérico oculta el motivo real.
- **No confundir con SDF v6 deprecation**: el cambio de consolidation es **funcional** (qué targeting es posible aplicar y dónde), el de v6 es de **formato**. Ambos están en la misma release window pero son independientes.
- **El blog post 2025-11** ([ads-developers.googleblog.com](https://ads-developers.googleblog.com/2025/11/upcoming-changes-to-targeting-in.html)) proporciona la guía para developers específica. Está enlazado desde el announcement Q1 2026.

## Para ampliar

- [Announcement Q1 2026](https://support.google.com/displayvideo/answer/16923375) — fuente canónica con timing y rationale.
- [Anuncio Q1 2025 reporting](https://support.google.com/displayvideo/answer/15874746) — el "aviso temprano" de la consolidación.
- [Blog post developers 2025-11](https://ads-developers.googleblog.com/2025/11/upcoming-changes-to-targeting-in.html) — guía de migración.
- [API Release Notes 2026-04-14](https://developers.google.com/display-video/api/release-notes) — confirmación de remociones en v4.
