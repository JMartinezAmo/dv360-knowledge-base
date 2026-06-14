# MASTER INDEX — KB DV360

> Punto de entrada para cualquier LLM. El protocolo de consulta está horneado en la skill `dv360-consulta` (`SKILL.md`).
> Última actualización: 2026-06-13 · Notas totales: 48 (todas `verified`)

## Áreas

| Área | Carpeta | Notas | Cobertura |
|------|---------|-------|-----------|
| 01 Estructura de Campaña y Operativa Core | `10-kb/01-estructura-campana/` | 6 | 🟢 Jerarquía + bid strategy + pacing + frequency caps + IO targeting + EU political |
| 02 Inventory: Open Auction, PMP, PG, Preferred Deals | `10-kb/02-inventory-deals/` | 3 | 🟡 4 deal types + troubleshooter + YouTube Instant Deals |
| 03 Audiencias y Targeting | `10-kb/03-audiencias-targeting/` | 5 | 🟢 Customer Match + Optimized Targeting + BlueKai removal + Custom Lists + Lookalike |
| 04 YouTube, CTV, Audio, DOOH | `10-kb/04-youtube-ctv-audio-dooh/` | 7 | 🟢 VAC + DG + efficient reach + CTV IO + YT TV + Pause Ads + inventory 2025-26 |
| 05 Bidding, Pacing, Optimización | `10-kb/05-bidding-optimizacion/` | 4 | 🟡 Bug fix + bid multiplier deprecation + lifetime cap deprecation + custom bidding overview |
| 06 Measurement, Brand Safety, Attribution | `10-kb/06-measurement-brand-safety/` | 6 | 🟢 Begin-to-render + IAR instant + unique reach + brand suitability Q2 2026 + viewability + creative rotation deprecation |
| 07 Automatización, API, SDF y Reporting | `10-kb/07-api-sdf-automatizacion/` | 9 | 🟢 SDF v10 + API v4 estado + deprecaciones + Demand Gen GA + partial uploads + releases + OAuth + quotas + format |
| 08 Integraciones GMP y Ecosistema | `10-kb/08-integraciones-gmp/` | 4 | 🟢 Floodlight shared + CM360 link + GA4 + SA360 tres-way |
| 09 Tier 2 Practitioner (Adswerve, Napkyn, Choreograph, Programaticaly) | `10-kb/09-tier2-practitioner/` | 4 | 🟡 Adswerve + Napkyn + Choreograph + Programaticaly (paywall ref) cerradas |

Cada carpeta tiene `_index.md` con la tabla de notas.

## Notas críticas por área

### 01 — Estructura de Campaña
1. `kb-01-jerarquia-partner-advertiser-campaign-io-li` — Jerarquía 5 niveles + herencia settings
2. `kb-01-bid-strategy-herencia-io-li` — Bid strategy IO→LI + automated vs manual
3. `kb-01-pacing-asap-even-flight` — 6 pacing types + IO budget cap + most restrictive flight
4. `kb-01-frecuencia-caps-jerarquia` — Caps jerárquicos + behavior por inventory type
5. `kb-01-io-targeting-consolidacion-2026` — IO/Campaign targeting removed 2026-02-23
6. `kb-01-eu-political-ads-declaracion` — EU political ads declaration mandatory desde Sep 8, 2025

### 02 — Inventory: Deals
1. `kb-02-pmp-vs-pg-vs-preferred-deals` — 4 deal types (Open Auction, Preferred, PMP, PG) con trade-offs
2. `kb-02-deals-troubleshooting-no-delivery` — Troubleshooter: 4-stage funnel de diagnosis
3. `kb-02-youtube-instant-deals-pg-vs-nonguaranteed` — YouTube PG/PNG instant deals, pricing, targeting, lead times

### 03 — Audiencias y Targeting
1. `kb-03-customer-match-setup-limites` — First-party audiences, SHA256, 540-day membership, EEA consent
2. `kb-03-optimized-targeting-cuando-activarlo` — Audience signals (respected vs soft), automated bidding requirement, bulk enable SDF
3. `kb-03-combined-audiences-bluekai-removal` — Q1 2026 hard cutover, product team pausará LIs en March 2026
4. `kb-03-custom-lists-affinity-intent` — Custom Affinity (intereses) vs Custom Intent (purchase), no forecasting
5. `kb-03-audience-expansion-lookalike-jun-2026` — Audience expansion replaced by Lookalike Jun 15 2026

### 04 — YouTube, CTV, Audio, DOOH
1. `kb-04-vac-deprecacion-demand-gen` — VAC paused+archived 2026-02-28
2. `kb-04-demand-gen-vs-vac-diferencias` — Tabla comparativa inventario/formatos
3. `kb-04-ctv-insertion-order-setup` — CTV IO con pre-selected targeting + 2 LI types
4. `kb-04-youtube-tv-instant-reserve-vs-rtb` — 3 vías YouTube TV + 30/60-sec non-skip + CTV QR
5. `kb-04-youtube-pause-ads-instant-deals` — Static image 10s post-pause
6. `kb-04-inventory-2025-2026-netflix-tubi-household` — Netflix pre-reg, Tubi, CTV household IP
7. `kb-04-yt-efficient-reach-upgrade-mar-2025` — Efficient reach default change

### 05 — Bidding, Pacing, Optimización
1. `kb-05-optimized-targeting-bug-fix` — Bug fix Feb 17, 2026: optimized targeting + incompatible bid strategy
2. `kb-05-bid-multiplier-fixed-bidding-deprecation` — May 2025 deprecation, migrate to Custom Bidding
3. `kb-05-lifetime-frequency-cap-deprecation-feb-2025` — Max 30 días, DV360 auto-reduce
4. `kb-05-custom-bidding-rules-scripts-overview` — Goals (rules) vs Scripts (DSL), 5 status states, 21-day suspension

### 06 — Measurement, Brand Safety, Attribution
1. `kb-06-impression-counting-begin-to-render` — on-download → begin-to-render
2. `kb-06-iar-instant-reporting` — IAR migrando a instant reporting
3. `kb-06-unique-reach-overlap-2026` — New dimensions overlap reports
4. `kb-06-brand-suitability-controls-q2-2026` — Brand safety vs suitability, Q2 2026 deprecation
5. `kb-06-viewability-targeting-active-view` — Active View predicted viewability, CTV default exclusion
6. `kb-06-creative-rotation-deprecation-aug-2026` — Aligned rotation post Aug 12, 2026

### 07 — Automatización, API, SDF y Reporting
1. `kb-07-sdf-v10-estado` — SDF v10 vigente, v6 sunset
2. `kb-07-demand-gen-ga` — Demand Gen GA en API Jun 2026
3. `kb-07-api-v4-estado` — Estado API v4 (GA + targeting removal)
4. `kb-07-api-v4-deprecaciones-activas` — Métodos removidos y features deprecated
5. `kb-07-releases-recientes-12m` — Índice cronológico 6 releases
6. `kb-07-sdf-partial-uploads` — Partial SDF uploads (Estimated May 2026)
7. `kb-07-oauth-service-account-setup` — OAuth 2.0 + Service Account
8. `kb-07-cuotas-api-errores` — Quotas, write-intensive ×5, exponential backoff
9. `kb-07-sdf-format-standard-vs-qa-migration` — Standard/QA format, v9→v10 migration

### 08 — Integraciones GMP y Ecosistema
1. `kb-08-floodlight-shared-data-layer` — Floodlight: CM360 parent + DV360/SA360 consumers
2. `kb-08-cm360-link-dv360-advertiser` — Linking CM360→DV360 vía Floodlight share
3. `kb-08-ga4-audience-linking` — GA4 direct link vs Floodlight integration
4. `kb-08-sa360-integration-dv360` — SA360 tres-way integration via CM360

### 09 — Tier 2 Practitioner
1. `kb-09-adswerve-ctv-youtube-perspective` — Adswerve: CTV, YouTube TV, 3P IFA, Custom Bidding Python, PAIR
2. `kb-09-napkyn-monthly-dv360-gmp-updates` — Napkyn: monthly digests, Tag Guaranteed sunset, non-skippable YT TV, attribution corrections
3. `kb-09-choreograph-gmp-media-unification-perspective` — Choreograph: 7 key benefits, CTV Q1 2025, 2026 roadmap (Marketplace revamp, Adelaide AU, household data)
4. `kb-09-programaticaly-es-news-aggregator` — Programaticaly: ES news aggregator con paywall (síntesis + referencia per conventions)

## Cambios de producto críticos vigentes (contexto temporal)

| Cambio | Fecha | Estado a 2026-06-12 | Nota |
|--------|-------|---------------------|------|
| SDF v10 disponible | 2026-06-10 | Activo | kb-07-sdf-v10-estado |
| Demand Gen GA en API v4 | 2026-06-10 (rollout 2026-06-24) | Activo — rollout en curso | kb-07-demand-gen-ga |
| Audience Expansion → Lookalike | 2026-06-15 | Próximo — manual migration required | kb-03-audience-expansion-lookalike-jun-2026 |
| Floodlight/IAR instant reporting | 2026-06 (10% phased) | Activo — phased rollout | kb-06-iar-instant-reporting |
| Partial SDF uploads | 2026-05 (estimated) | Lanzado — confirmar rollout | kb-07-sdf-partial-uploads |
| Q2 2026: creative rotation deprecation | 2026-08-12 | Próximo | (sin nota específica — capturado para Q2 2026) |
| Impression counting on-download → begin-to-render | 2026-08 (estimated) | Próximo | kb-06-impression-counting-begin-to-render |
| VAC line items pause+archive | 2026-02-28 | Ejecutada | kb-04-vac-deprecacion-demand-gen |
| IO/Campaign targeting removal (UI/API/SDF) | 2026-02-23 | Ejecutada | kb-01-io-targeting-consolidacion-2026 |
| Manual PG deal creation deprecation | 2026-03 (estimated) | Ejecutada | kb-07-api-v4-deprecaciones-activas |
| BlueKai removal in Combined Audiences | 2026-03 (estimated) | Ejecutada | (en kb-01 io-targeting consolidate + Q1 2026) |
| SDF v6 sunset | 2025-04-30 | Ejecutada | kb-07-sdf-v10-estado |
| EU political ads declaration mandatory | 2025-09-08 | Ejecutada — enforcement Sep 22, 2025 | kb-01-eu-political-ads-declaracion |
| CCO/CAO deprecation | 2025-09-01 | Ejecutada | (en kb-07-api-v4-deprecaciones-activas) |
| Lifetime frequency cap deprecation (max 30 days) | 2025-02-28 | Ejecutada | (en kb-07-api-v4-deprecaciones-activas) |

## Lo que esta KB NO sabe (huecos estructurales)

Ver `00-meta/taxonomy.md` §huecos. Resumen: lógica interna del algoritmo de puja, comportamiento real de deals por exchange, diagnóstico profundo de win rate, custom bidding avanzado en producción, comportamiento post-cookie real. Ante consultas en estas zonas: declarar el hueco y señalar el canal (soporte Google, comunidades buy-side).
