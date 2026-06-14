---
id: kb-07-sdf-v10-estado
area: 07-api-sdf-automatizacion
title: "Estado del formato SDF en DV360: v10 actual, v6 deprecada"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
  - url: https://support.google.com/displayvideo/answer/17006423
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15874746
    type: oficial
related: [kb-07-sdf-partial-uploads, kb-01-io-targeting-consolidacion-2026]
tags: [sdf, sdf_v10, sdf_v6, sdf_v8_1, sdf_v9, sdf_v9_1, sdf_v9_2, api_v4, enum_sdf_version]
---

# Estado del formato SDF en DV360: v10 actual, v6 deprecada

**TL;DR** — A fecha 2026-06-12, la versión **vigente** del formato Structured Data File es **v10** (`SDF_VERSION_10` en el enum `SdfVersion` de la API v4), publicada el 2026-06-10. **v6 fue deprecada** (sunset 2025-04-30, retirada de soporte en release del 2025-07-31). Las versiones vivas además de v10 son **v8.1, v9, v9.1 y v9.2**.

## Contexto

SDF (Structured Data File) es el formato bulk de DV360 para crear/editar line items, insertion orders, campaigns y ad groups a escala vía CSV/XLSX. Cada versión añade columnas, depreca otras y cambia schemas. La versión actual se consulta con el enum `SdfVersion` en la API v4. A fecha de esta nota (2026-06-12) la API soporta simultáneamente **v8.1, v9, v9.1, v9.2 y v10** como versiones activas.

## Detalle

**Versión actual — v10 (2026-06-10)**
Añadida en el release del [10 de junio de 2026](https://developers.google.com/display-video/api/release-notes), con el enum `SDF_VERSION_10`. No hay notas oficiales sobre qué columnas añade, pero el release va acompañado de la general availability de Demand Gen en la API v4 (release: "Added support for SDF version v10"). **Acción**: en integraciones que leen la versión soportada dinámicamente desde el enum, no hay que cambiar nada. En integraciones hardcoded, sustituir `SDF_VERSION_9_2` (o el que esté pineado) por `SDF_VERSION_10` después de validar compatibilidades.

**Versiones activas (jun 2026)**

| Versión | Introducida | Notas |
|---------|-------------|-------|
| v8.1 | 2025-04-28 | Primera versión con inventory source controls para Demand Gen a ad group level ([release notes](https://developers.google.com/display-video/api/release-notes)). |
| v9 | 2025-08-21 | Enum `SDF_VERSION_9`. Acompañó a la EU political ads declaration. |
| v9.1 | 2025-10-27 | Soporte para nuevos ad assets y youtubeAssetAssociations. |
| v9.2 | 2025-10-27 | Mismo release, suele ser ajuste incremental de schema. |
| v10 | 2026-06-10 | Vigente. Acompaña a Demand Gen GA en API. |

**Versiones deprecadas**

- **v6 — sunset 2025-04-30** (per [release notes 2025-07-31](https://developers.google.com/display-video/api/release-notes): "Removed support for SDF v6 given its sunset on April 30, 2025"). El sunset fue anunciado originalmente en anuncios de Q1 2025 ([reporting Q1 2025](https://support.google.com/displayvideo/answer/15874746)) y ejecutado a finales de abril. **Acción inmediata**: si alguna integración todavía usa v6, los uploads fallarán desde 2025-05-01.

- **v7 y v8** — sin anuncio deprecation formal localizado hasta la fecha, pero la estrategia de Google es mantener vivas solo las 2-3 últimas. Si una integración está en v7, conviene validar con la documentación oficial ([SDF format docs](https://developers.google.com/display-video/api/structured-data-file/format)).

## Gotchas

- **Migración no es trivial**: cambiar de v9 a v10 sin mapear columnas puede romper line items en producción. Estrategia: usar el `SdfVersion` enum dinámicamente, no pinear la versión en el código.
- **El enum refleja lo que la API puede LEER**, no necesariamente lo que la UI de DV360 exporta. Si la UI exporta todavía v9, los uploads a v10 pueden no tener todas las columnas que la UI está enviando.
- **Q1 2025 reporting** ([answer 15874746](https://support.google.com/displayvideo/answer/15874746)) también anunció el roadmap de deprecación de **bid multiplier for fixed bidding** (May 2025) — distinto del SDF, pero parte del mismo paquete de "limpieza de features de bajo uso".

## Para ampliar

- Fuente viva: [API Release Notes](https://developers.google.com/display-video/api/release-notes) — mensual, vía `registry.yaml` source `api-release-notes`.
- [SDF Format Documentation](https://developers.google.com/display-video/api/structured-data-file/format) — schemas concretos por versión. Necesario para mapeo de columnas en migraciones.
