---
id: kb-07-cuotas-api-errores
area: 07-api-sdf-automatizacion
title: "Cuotas y errores de quota en DV360 API: 1500/700 project, 300/150 advertiser, write-intensive x5, exponential backoff"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/limits
    type: oficial
  - url: https://developers.google.com/display-video/api/guides/concepts/optimization/quota
    type: oficial
related: [kb-07-oauth-service-account-setup, kb-07-api-v4-estado, kb-07-releases-recientes-12m]
tags: [quota, rate_limit, throttling, resource_exhausted, write_intensive, page_size, filter, orderby, bulk, cache_ids, exponential_backoff, sdf_download]
---

# Cuotas y errores de quota en DV360 API: 1500/700 project, 300/150 advertiser, write-intensive x5, exponential backoff

**TL;DR** — DV360 API tiene **2 niveles de quota**: **(1) Project-wide** = 1500 total requests/min + 700 write requests/min; **(2) Per advertiser per project** = 300 total + 150 write per minute. **Write-intensive methods consumen 5× más write quota** (customBiddingAlgorithms.scripts.create, media.upload, firstPartyAndPartnerAudiences.create/editCustomerMatchMembers). **Cannot be increased** — Google no concede quota bumps. Best practices: parallelize across advertisers, usar `pageSize`/`filter`/`orderBy`, bulk endpoints, cache IDs localmente, exponential backoff para long-running tasks.

## Contexto

Cualquier integración con DV360 API que escale más allá de un handful de requests/segundo choca con las cuotas. La distinción project vs per-advertiser permite optimización inteligente (parallelize). Write-intensive methods consumen más quota, lo que puede sorprender. La regla "no quota bumps" obliga a diseñar integraciones eficientes.

## Detalle

**Cuotas actuales** ([API limits](https://developers.google.com/display-video/api/limits), last updated 2026-03-23):

**Project-wide quota** (shared por todos los resources y methods del API):

| Limit Type | Value |
| --- | --- |
| **Total requests per minute per project** | `1500` |
| **Write requests per minute per project** | `700` |

**Per-advertiser quota** (additional para requests con advertiser ID en URL):

| Limit Type | Value |
| --- | --- |
| **Total requests per minute per advertiser per project** | `300` |
| **Write requests per minute per advertiser per project** | `150` |

**Aplica a**: methods con advertiser ID en URL path, e.g., `advertisers.lineItems`, `advertisers.creatives`, `advertisers.channels`, etc.

**Write-intensive methods** (×5 quota consumption):

> Requests made to write-intensive methods are counted as **5 write queries** when computing write request quota consumption.

Lista de write-intensive methods (a 2026-03-23):

- `customBiddingAlgorithms.scripts.create`
- `customBiddingAlgorithms.uploadScript`
- `firstPartyAndPartnerAudiences.create`
- `firstPartyAndPartnerAudiences.editCustomerMatchMembers`
- `media.upload`

**Cálculo ejemplo**:
> 100 standard write requests + 21 write-intensive requests (sin advertiser) en 1 min = **205 write queries** (`100 + (21 × 5) = 205`), exceeds the 200/min default.

**Exceeding limits**:

- API returns HTTP status `429` con RPC `RESOURCE_EXHAUSTED`.
- Message: "Resource has been exhausted (e.g., check quota)."
- **Recommended action**: Examine usage en [Google API Console](https://console.developers.google.com/project/_/apiui/apiview/displayvideo.googleapis.com/metrics) y modify workflow para better parallelize o slow down requests.

**Restricción crítica**:

> ⚠️ **Increases cannot be requested for Display & Video 360 API quota limits.**

**Best practices para quota efficiency** ([Quota guide](https://developers.google.com/display-video/api/guides/concepts/optimization/quota)):

**1. Make Requests Across Advertisers Simultaneously**:
- Quota es enforced a dos niveles: project + advertiser.
- **Para fully utilize project quota**, distribute requests across advertisers concurrently.
- Si solo trabajas con un advertiser, estás limitado a 300/min (per-advertiser cap).

**2. Use `list` Query Parameters**:

| Parameter | Purpose | Recommendation |
|-----------|---------|----------------|
| `pageSize` | Sets number of resources returned per request | Set to **highest value** para list more per request |
| `filter` | Limits resources by criteria | Use to retrieve only **subset** (ver [Filter list requests](https://developers.google.com/display-video/api/guides/concepts/optimization/filter-lists)) |
| `orderBy` | Orders resources by property | Use to retrieve **ceiling or floor** of the list con fewer requests |

**3. Use Bulk and Resource-Wide Functions**:
- Bulk endpoints perform complex tasks en **single request**, replacing multiple calls.
- Ver [Bulk Requests](https://developers.google.com/display-video/api/guides/concepts/optimization/bulk-requests).
- Ejemplo: `advertisers.lineItems.bulkUpdate` para update multiple LIs a la vez.

**4. Cache IDs**:

- Many API actions requieren IDs retrieved via API:
  - [Targeting option IDs](https://developers.google.com/display-video/api/reference/rest/current/targetingTypes.targetingOptions#TargetingOption.FIELDS.targeting_option_id).
  - [Google audience IDs](https://developers.google.com/display-video/api/reference/rest/current/googleAudiences#GoogleAudience.FIELDS.google_audience_id).
- **Store IDs locally** para evitar repeated retrieval.
- ⚠️ **Retrieve cached IDs weekly** para confirmar validity (deprecated o deleted resources return error).

**5. Use Exponential Backoff** (para long-running tasks como SDF download):

- Error-handling strategy que retries requests over **increasing intervals**.
- Pattern: 5s → 10s → 20s → 40s → 80s (each plus random seconds).
- **Use case típico**: polling SDF download task status.
- Official examples: [SDF download code examples](https://developers.google.com/display-video/api/guides/tasks/download-sdf/poll-task).

```
1. Retrieve the Operation object with the get request.
   - If done is not true, the task is still running.
   - Wait 5 seconds + random seconds, then retry.

2. Retrieve the operation.
   - If done is not true, wait 10 seconds + random seconds, then retry.

3. Retrieve the operation.
   - If done is not true, wait 20 seconds + random seconds, then retry.

4. Continue 5s → 10s → 20s → 40s → 80s pattern until done OR max time.
```

**Quick checklist**:

- ✅ Parallelize requests across multiple advertisers.
- ✅ Use `pageSize`, `filter`, `orderBy` en `list` methods.
- ✅ Use bulk/resource-wide endpoints para complex operations.
- ✅ Cache frequently used IDs locally; refresh weekly.
- ✅ Implement exponential backoff (5→10→20→40→80s) para long-running tasks.

**Historical context**:

- **May 30, 2023**: existing usage limits reemplazados con hybrid quota structure.
- Eliminates "requests per day per project" quota (legacy).
- Two-level system: project + advertiser.

**Announced deprecations**: ver [Announced Deprecations](https://developers.google.com/display-video/api/deprecations).

## Gotchas

- **"Increases cannot be requested"** es el foot-gun principal. Si tu integration requiere más de 1500/min, **no hay escalación posible**. Tienes que reducir la frecuencia o parallelize across advertisers.
- **Write-intensive x5 multiplier** es no intuitivo: 21 calls a `media.upload` = 105 write quota. Si no planificas, **alcanzas el 700/min con solo ~140 operations**.
- **Per-advertiser cap (300/min)** es el verdadero cuello de botella para single-advertiser integrations. **Parallelize across advertisers** es la única forma de superarlo.
- **Exponential backoff sin random jitter** no es exponential backoff. El random seconds **previene thundering herd** si muchos clients poll simultaneously.
- **Cached IDs stale**: si usas targeting option IDs cached de hace 3 meses, pueden estar deprecated. **Refresh weekly** no es opcional.
- **`pageSize` default** puede ser 50 o 100 (varía por método). **Setear explícitamente** al max documentado.
- **Bulk operations write quota**: cada LI en un bulk update cuenta como 1 write request, NO 5× (no es write-intensive). Pero si tu bulk update incluye `media.upload` para cada LI, multiplica.
- **`orderBy` requiere index support**: no todos los fields son orderables. Si especificas un field no orderable, obtienes error.
- **`filter` syntax** es AIP-160 (similar a Google Ads API). Field-specific. No es SQL.
- **Long-running tasks sin polling = silent fail**: si creas un SDF download task y no polls, el task se ejecuta pero no recibes el resultado. **Polling es obligatorio**.
- **429 + retries sin backoff = amplifies the problem**: si todos los clients retry inmediatamente, congestion worse. **Respetar backoff**.
- **`media.upload` con file muy grande** puede time out antes de completar. **Chunked upload** o resumable upload es más robusto.

## Para ampliar

- [API limits and quotas](https://developers.google.com/display-video/api/limits) — fuente canónica de los límites.
- [Quota best practices](https://developers.google.com/display-video/api/guides/concepts/optimization/quota) — guía operativa.
- [Filter list requests](https://developers.google.com/display-video/api/guides/concepts/optimization/filter-lists) — `filter` syntax.
- [Bulk Requests](https://developers.google.com/display-video/api/guides/concepts/optimization/bulk-requests) — endpoints bulk.
- [SDF Download Task Polling](https://developers.google.com/display-video/api/guides/tasks/download-sdf/poll-task) — exponential backoff examples.
- [OAuth + Service Account setup](kb-07-oauth-service-account-setup) — prerequisite.
- [Archived deprecations](https://developers.google.com/display-video/api/deprecations-archive) — historical context.
