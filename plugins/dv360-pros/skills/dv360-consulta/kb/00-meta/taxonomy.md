# Taxonomía — 8 Áreas de Conocimiento

Cada área = carpeta en `10-kb/`.

## 01 — Estructura de Campaña y Operativa Core

Jerarquía Partner > Advertiser > Campaign > IO > LI · objetivos de IO · pacing types · budget management · flight dates · herencia de settings entre niveles.
**Fuentes ideales**: Help Center, Adswerve, r/adops.
**Atención**: cambio IO-level targeting Q1-2026.

## 02 — Inventory: Open Auction, PMP, PG, Preferred Deals

Negociación y activación de deals · PMP vs PG vs Preferred · troubleshooting de deals sin delivery · inventory packages · brand safety por tipo de compra · exchanges disponibles.
**Fuentes**: Help Center (Inventory), Adswerve (CTV PMP/PG), Napkyn, DWAO, API Release Notes (exchange enums).

## 03 — Audiencias y Targeting

First party (Customer Match, Floodlight) · Google audiences · lookalikes · combined audiences · custom bidding con señales de audiencia · exclusiones · optimized targeting.
**Fuentes**: Help Center (Audiences), Adswerve (GA4+DV360), Adobe AEP docs, Bloomreach docs.

## 04 — YouTube, CTV, Audio, DOOH

YouTube & Partners LIs vs Demand Gen · YouTube TV Instant Reserve · YouTube Select · CTV biddable vs Instant Reserve · audio programmatic · DOOH.
**Fuentes**: Help Center (YouTube), Napkyn, Adswerve, GMP Blog, Announcements.
**Atención**: deprecación Video Action feb-2026; Demand Gen GA; inventory Netflix/NBCU.

## 05 — Bidding, Pacing, Optimización

Fixed bid vs target CPM/CPA/ROAS · custom bidding (rules vs scripts) · bid multipliers · optimized targeting · pacing diario vs flight · IO optimization objective.
**Fuentes**: Help Center (Bidding/Custom Bidding), API Release Notes, Adswerve, análisis LinkedIn (gap CPA DV360 vs Google Ads).

## 06 — Measurement, Brand Safety, Attribution

Floodlight · enhanced attribution · Active View · verificación third-party (IAS, DV, MOAT) · brand suitability · reach reporting · Data Transfer files.
**Fuentes**: Help Center, Announcements, CM360 updates, Transparency Center.
**Atención**: cambio metodología impression counting (on-download → begin-to-render, sept-2025).

## 07 — Automatización, API, SDF y Reporting

API v4 endpoints · SDF v9/v10 schemas · OAuth · bulk tools · reporting BigQuery (ARGON) · Apps Script samples.
**Fuentes**: API Release Notes, SDF Format Docs, Bulk Tools Docs, GitHub google-marketing-solutions.
**Atención**: SDF v10 (jun-2026), v6 deprecada (abr-2025), Discord API channels (mar-2026).

## 08 — Integraciones GMP y Ecosistema

DV360+CM360 (ad serving, Floodlight, attribution) · DV360+SA360 · DV360+GA4 · CDPs (Bloomreach, Adobe AEP) · Privacy Sandbox.
**Fuentes**: Help Center (GMP integrations), Choreograph, Cardinal Path, docs de CDPs.

---

## §huecos — Conocimiento NO disponible públicamente

Documentado para que la KB no alucine. Si una consulta cae aquí, la respuesta correcta es declarar el hueco (ver el protocolo de consulta de la skill).

| Hueco | Dónde vive realmente |
|-------|---------------------|
| Lógica interna del algoritmo de puja (orden de señales, umbrales de pacing) | Google internamente; experiencia estadística de traders a escala |
| Comportamiento diferencial de deals por exchange (fill rate, latencias de sync, anomalías) | Experiencia tácita de traders multi-exchange |
| Diagnóstico profundo de subentrega / win rate sin causa aparente | Soporte de Google (logs internos); debugging acumulado |
| Custom Bidding avanzado: scripts en producción, debug, limitaciones no documentadas | Práctica; casos límite no cubiertos por docs |
| Comportamiento real post-cookie en producción | Google + agencias con acceso alpha/beta |
| Features beta, ajustes partner-level, discrepancias DV360/CM360 complejas | Solo soporte directo (TAM/AM) |

Canales hacia lo tácito: TAM/AM de Google (requiere volumen), Beeler Tech Slack, AdTech God Slack, Programmatic I/O.
