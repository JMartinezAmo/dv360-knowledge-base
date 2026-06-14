---
id: kb-07-sdf-format-standard-vs-qa-migration
area: 07-api-sdf-automatizacion
title: "SDF format: Standard vs QA, partial uploads, version-specific resources, CSV formatting rules, v9→v10 migration"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/structured-data-file/format
    type: oficial
  - url: https://developers.google.com/display-video/api/structured-data-file/v10/LineItem
    type: oficial
related: [kb-07-sdf-v10-estado, kb-07-sdf-partial-uploads, kb-07-cuotas-api-errores, kb-07-api-v4-estado]
tags: [sdf, standard_format, qa_format, partial_uploads, v9, v9_1, v9_2, v10, csv, column_group, list_type, list_of_lists, display_name, numeric_id]
---

# SDF format: Standard vs QA, partial uploads, version-specific resources, CSV formatting rules, v9→v10 migration

**TL;DR** — DV360 SDF (Structured Data File) es un **CSV format versionado** para bulk retrieval y management de resources. **Standard format** usa numeric IDs; **QA format** usa **display names** (human-readable) y es **read-only** (retrieve existing settings, not update). **Partial uploads** (subset of columns) supported en **all versions para Line Item**; columnas deben ser de un **column group** completo o el upload falla. **v10** (vigente) y v9.x soportan 7 resources standard + 2 QA. **CSV formatting rules**: first row = header, non-missing strings en quotation marks, list types = semicolon-separated con trailing semicolon, list-of-lists = parenthesized.

## Contexto

SDF es la pieza central de bulk operations en DV360. Cualquier pipeline que crea/edita >10 LIs a la vez debería usar SDF en lugar de API calls individuales. La elección entre Standard y QA format depende del caso: Standard para producción, QA para debugging y review humano. v10 es la versión actual con la release del 2026-06-10.

## Detalle

**SDF overview** ([SDF format](https://developers.google.com/display-video/api/structured-data-file/format)):

- **Comma-separated values (CSV) files** used by DV360.
- Para **bulk retrieval and management** of resources.
- Downloadable/uploadable via [DV360 UI](https://support.google.com/displayvideo/answer/6301070).
- Can be generated y downloaded via [DV360 API](https://developers.google.com/display-video/api/guides/downloading-sdfs/create).
- **File format is specific a version y resource type**.

**Format types** ([format](https://developers.google.com/display-video/api/structured-data-file/format)):

| Type | Purpose | Read/Write |
|------|---------|-------------|
| **Standard** | Retrieve and update DV360 resources | Read + Write |
| **QA** | Retrieve existing resource settings only; uses **display names** instead of numeric IDs | **Read only** |

> Note: QA files provide the same information as standard format files of the same version, but convey information using display name values. Column titles in QA format are appended with `"Qa"`.

**Operative diferencia**:
- **Standard**: usar para bulk create/update. Requiere conocer numeric IDs (advertiser ID, LI ID, targeting option IDs).
- **QA**: usar para review humano, debugging, y documentation. Display names son human-readable (e.g., "United States" en lugar de `2840`).

**CSV formatting rules**:

- **First row** = always header row con column names.
- **All non-missing string values** enclosed en **quotation marks** (except header row).
- **Missing values** = left blank (empty cells).

**List Type Formatting**:
- Collection of strings, each separated by semicolon.
- **Trailing semicolon** follows the last string.

```
one;two;three;four;
```

**List of Lists Type Formatting**:
- Collection of sublists, each enclosed en parentheses.
- Sublists separated by semicolons.
- **Trailing semicolon** follows the last list.

```
(one;two;three;four;);(apples;bananas;);
```

**Partial Upload** ([format](https://developers.google.com/display-video/api/structured-data-file/format), [partial-sdf-upload guide](https://developers.google.com/display-video/api/guides/concepts/structured-data-files/partial-sdf-upload)):

- SDFs can be uploaded con **subset of supported columns**.
- Benefits: smaller files, more resources per file, faster processing.
- **Supported in all versions para: Line Item**.
- Key requirements:
  - Only some columns son supported en Partial SDFs.
  - All supported columns belong to a **column group**.
  - All columns en un column group **must be included together**, or the upload **fails**.
  - Column groups are identified por el `"Partial Group"` value en reference docs (`"None"` = not supported).
- Conexión con [kb-07-sdf-partial-uploads](../07-api-sdf-automatizacion/kb-07-sdf-partial-uploads) (anuncio Estimated May 2026, ya documentado como integrado en v9+).

**Supported versions** (last updated 2026-06-02):

**v10** (vigente desde 2026-06-10):

**Standard**:
- Campaign
- InsertionOrder
- InventorySource
- LineItem
- MediaProduct
- AdGroup (YouTube)
- AdGroupAd (YouTube)

**QA**:
- LineItemQA
- AdGroupQA

**v9.2** (legacy-compatible):
- Standard: Campaign, InsertionOrder, InventorySource, LineItem, MediaProduct, AdGroup, AdGroupAd
- QA: LineItemQA, AdGroupQA

**v9.1** (legacy-compatible):
- Standard: mismos 7 resources
- QA: LineItemQA, AdGroupQA

**v9** (legacy-compatible):
- Standard: mismos 7 resources
- QA: LineItemQA, AdGroupQA

**v6** (sunset 2025-04-30, [kb-07-sdf-v10-estado](../07-api-sdf-automatizacion/kb-07-sdf-v10-estado)).

**Migración v9 → v10 practical guide**:

1. **Audit existing SDFs**:
   - Listar todas las columnas usadas en tus SDFs actuales.
   - Cross-reference con [v10 LineItem spec](https://developers.google.com/display-video/api/structured-data-file/v10/LineItem).

2. **Identify breaking changes**:
   - Columnas deprecadas/renombradas en v10.
   - Nuevas columnas requeridas (e.g., para Demand Gen LIs).
   - Enum value changes.

3. **Update generation templates**:
   - Cambiar header row a v10 columns.
   - Mantener data rows compatibles donde sea posible.
   - Si usas enums, mapear a v10 enum values (e.g., `LINE_ITEM_TYPE_DEMAND_GEN` añadido en jun 2026).

4. **Test en sandbox**:
   - Upload v10 SDF a un test advertiser.
   - Verificar download de v10 SDF matches expectations.
   - Validar que QA format works (read-only validation).

5. **Roll out gradualmente**:
   - Empezar con 1-2 advertisers.
   - Monitor errors y ajustar.
   - Expand a todos los advertisers una vez validated.

6. **Mantener v9 fallback**:
   - No deprecate v9 hasta que v10 sea estable.
   - Google no ha anunciado v9 sunset (a jun 2026); v9 es legacy-compatible.

**Common operations via SDF**:

- **Bulk line item update**: download SDF v10 → modify specific fields → upload modified SDF.
- **Bulk creative assignment**: SDF para asignar creatives a LIs.
- **Bulk audience targeting**: SDF para aplicar audience lists a LIs.
- **Bulk status changes**: SDF para cambiar status de múltiples LIs (pausar/resumir).
- **Bulk campaign/IO creation**: SDF para setup inicial.

**Operative workflow**:

1. Download SDF via API o UI.
2. Modify en spreadsheet (Excel/Google Sheets) o programmatic (Python/Pandas).
3. Validate antes de upload (column groups completos, enums válidos, etc.).
4. Upload via API o UI.
5. Check upload status — errors pueden ser partial (algunos LIs suben, otros no).

**Connection con bulk operations y quotas** ([kb-07-cuotas-api-errores](../07-api-sdf-automatizacion/kb-07-cuotas-api-errores)):

- SDF upload cuenta como 1 write request (no write-intensive multiplier).
- SDF download es una long-running task (polling con exponential backoff).
- SDF download API: `sdfdownloadtasks.operations.get`.

**Connection con Q2 2026 manual deal creation deprecation** ([kb-07-api-v4-deprecaciones-activas](../07-api-sdf-automatizacion/kb-07-api-v4-deprecaciones-activas)):

- Manual non-PG deal creation deprecated Q2 2026.
- **Deal Sync API is now the exclusive method for new deals**.
- No es SDF — es API directa. Pero es la dirección de automation de DV360.

## Gotchas

- **Quotation marks required** para non-missing strings. "Missing" = empty cell, no `""` (empty string vs missing).
- **Trailing semicolon** en list types: `one;two;three;four;` (4 items, 4 semicolons). Es facil olvidar y generar parse errors.
- **Column groups** en partial uploads: si tu SDF partial incluye 3 columnas de un group de 5, **upload falla**. El sistema no es smart enough para default missing columns.
- **Display names vs IDs en QA format**: cuando un display name cambia (e.g., rebrand de exchange), el QA file refleja el nuevo name pero el Standard file sigue usando el ID. **Versioning de QA files es más sensible** a rebrandings.
- **v10 enum values nuevos**: e.g., `SDF_VERSION_10`, `LINE_ITEM_TYPE_DEMAND_GEN`. Si tu template hardcoded `SDF_VERSION_9_2`, el upload puede fallar. **Usar el enum dinámicamente**.
- **Empty list = trailing semicolon only**: `(;)` = list with 0 elements. Sin trailing semicolon = parse error.
- **Numeric IDs en Standard format son case-sensitive para el formato**: `2840` (US country code) vs `2840 ` (con trailing space) son diferentes.
- **SDF v10 has new columns que v9 no tiene**: si tu integration lee SDF downloaded, **mapea column index/names** correctamente. Adding a column can break parsers que asumen fixed positions.
- **UTF-8 encoding** requerido para non-ASCII characters (e.g., display names con tildes). **Excel puede mangle UTF-8** al guardar como CSV. **Usar programación** (Python con `encoding='utf-8'`) en lugar de Excel para SDFs complejos.
- **Quotation marks dentro de strings**: si un string value contiene `"`, escapar con `""` (doble quote) o usar otros formatos. CSV standard RFC 4180.
- **SDF upload errors son por-LI**: si subes SDF con 100 LIs y 5 fallan, los 95 exitosos suben, los 5 fallan con error message. **Iterative debugging** requerido.
- **SDF download sin advertiser ID filter** returns **todos los advertisers** que el user tiene access. **Filter explícito** para evitar dump masivo.
- **QA format no es roundtrip-safe**: descargar en QA, modificar, re-upload puede perder información porque QA es read-only. **Standard format para roundtrip**.

## Para ampliar

- [SDF format](https://developers.google.com/display-video/api/structured-data-file/format) — fuente canónica.
- [v10 LineItem spec](https://developers.google.com/display-video/api/structured-data-file/v10/LineItem) — schema v10 detallado.
- [v10 Campaign spec](https://developers.google.com/display-video/api/structured-data-file/v10/Campaign) — y otros v10 resources.
- [Partial SDF Upload guide](https://developers.google.com/display-video/api/guides/concepts/structured-data-files/partial-sdf-upload) — partial uploads details.
- [SDF Download API](https://developers.google.com/display-video/api/guides/downloading-sdfs/create) — programmatic download.
- [SDF v10 estado](kb-07-sdf-v10-estado) — versioning overview.
- [SDF partial uploads](kb-07-sdf-partial-uploads) — Estimated May 2026 announcement.
- [Cuotas API](kb-07-cuotas-api-errores) — interaction con rate limits.
- [SDF download code examples](https://developers.google.com/display-video/api/guides/tasks/download-sdf/poll-task) — exponential backoff examples.
