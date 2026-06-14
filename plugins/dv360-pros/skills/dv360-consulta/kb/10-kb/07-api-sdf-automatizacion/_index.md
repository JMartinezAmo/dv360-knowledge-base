# Índice — 07 Automatización, API, SDF y Reporting
## Notas

| id | Título | Resumen | Status | last_verified |
|----|--------|---------|--------|---------------|
| kb-07-sdf-v10-estado | Estado del formato SDF en DV360 | v10 vigente desde 2026-06-10 (SDF_VERSION_10). v6 sunset 2025-04-30. Activas: v8.1, v9, v9.1, v9.2, v10. | verified | 2026-06-12 |
| kb-07-api-v4-estado | Estado de la API DV360 v4 | v4 GA desde 2025-03-27. Targeting re-added Jul 2025, removido definitivamente Feb 23 2026. Demand Gen GA en v4 desde 2026-06-10 (full rollout 2026-06-24). | verified | 2026-06-12 |
| kb-07-api-v4-deprecaciones-activas | Deprecaciones activas y métodos removidos | Lista de métodos removidos en v4 (targeting IO/Campaign, generateDefault), SDF v6 sunset, features deprecadas con impacto API/SDF. | verified | 2026-06-12 |
| kb-07-demand-gen-ga | Demand Gen en DV360 API: timeline | Oct 2025 adAssets → Apr 2026 beta (allowlist) → Jun 2026 GA. Recursos: LineItem LINE_ITEM_TYPE_DEMAND_GEN, AdGroup AD_GROUP_FORMAT_DEMAND_GEN, AdGroupAd demandGen*. | verified | 2026-06-12 |
| kb-07-sdf-partial-uploads | SDF partial uploads | Estimated May 2026 (Expected early May). Advertisers podrán subir SDFs de LIs con subset de columnas, no el fichero completo. Reduce processing times en bulk edits. | verified | 2026-06-12 |
| kb-07-releases-recientes-12m | Resumen 6 releases últimos 12 meses | Índice cronológico jul 2025 – jun 2026 con los 5 hitos principales y cambios estructurales (SDF versions, Demand Gen, v4 targeting, EU political ads, exchanges, vendors, geo regions, audio content types). | verified | 2026-06-12 |
| kb-07-oauth-service-account-setup | OAuth 2.0 y Service Accounts setup | OAuth installed app (recomendado) vs Service Account. DV360 user vs domain-wide delegation. Scopes: display-video, display-video-user-management. | verified | 2026-06-12 |
| kb-07-cuotas-api-errores | Cuotas y errores de API | 1500/700 project, 300/150 advertiser. Write-intensive ×5. Cannot increase. Best practices: parallelize, pageSize/filter/orderBy, bulk, cache IDs, exponential backoff. | verified | 2026-06-12 |
| kb-07-sdf-format-standard-vs-qa-migration | SDF format: Standard vs QA, partial uploads, v9→v10 migration | Standard usa numeric IDs (R+W). QA usa display names (R only). Partial uploads con column groups. v10 = 7 Standard + 2 QA resources. v9→v10 migration guide. | verified | 2026-06-12 |
