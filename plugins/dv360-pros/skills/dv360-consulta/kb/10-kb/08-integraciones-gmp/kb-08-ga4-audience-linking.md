---
id: kb-08-ga4-audience-linking
area: 08-integraciones-gmp
title: "Google Analytics linking con DV360: direct link vs Floodlight integration, audiencias, custom bidding, attribution models"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/11356656
    type: oficial
  - url: https://support.google.com/displayvideo/answer/13766070
    type: oficial
related: [kb-08-floodlight-shared-data-layer, kb-08-cm360-link-dv360-advertiser, kb-03-customer-match-setup-limites, kb-05-custom-bidding-rules-scripts-overview]
tags: [ga4, google_analytics, linking, audience_export, custom_bidding, attribution_models, enhanced_attribution, cookieless, 23_percent_increase, 10_percent_reduction]
---

# Google Analytics linking con DV360: direct link vs Floodlight integration, audiencias, custom bidding, attribution models

**TL;DR** — DV360 puede linkearse a Google Analytics de **dos formas**: **(1) Direct link** (account-level) — access a Google Analytics audiences + custom bidding; **(2) Floodlight integration (vía CM360)** — access a Google Analytics conversions en DV360 reporting + attribution models. **Recomendación**: usar **ambas** para max features. **GA4 customers linking** ven 23% increase en conversions y 10% reduction en cost per conversion (per Google).

## Contexto

Google Analytics (4 / 360) es la pieza de measurement web más usada del mercado. Linking con DV360 permite usar GA4 audiences para targeting en DV360, y usar GA4 conversion data en custom bidding. Sin linking, estas integraciones no existen. La elección entre direct link y Floodlight integration (o ambos) define qué features de GA4 están disponibles en DV360.

## Detalle

**Las dos linking options** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

| Linking Method | Setup From | Use Case |
|----------------|-----------|----------|
| **Direct link** (Google Analytics ↔ DV360) | DV360 UI | Audience export + custom bidding |
| **Floodlight integration** (Google Analytics ↔ CM360 ↔ DV360) | CM360 UI | Conversions en DV360 reporting + attribution models |

**Recomendación explícita** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

> "We recommend that you use both methods of linking to get access to more features."

**Features comparison** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

| Google Analytics feature | Direct Link to DV360 | Floodlight Integration (via CM360) |
|--------------------------|----------------------|-----------------------------------|
| **Google Analytics conversions** | Access to GA conversions **attributed to DV360** | Read-only access to GA conversion Floodlight activities |
| **Attribution models** | Access a **limited** number of models | Access to **all models** |
| **Audiences** | Access to **all audiences** | No access to audiences |

**Custom bidding activation** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

| Activation Method | Bidding | Attribution | Audience | Reporting |
|-------------------|---------|-------------|----------|-----------|
| **Direct link** (DV360) | NO (automated bidding only via Goals) | YES (Rule Builder + scripts) | YES | NO |
| **Floodlight integration** (CM360) | YES (Script only) | YES (Floodlight + GA) | NO | YES |

**Business case** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

> "Customers who link their Google Ads or Google Marketing Platform accounts to a Google Analytics property are correlated with a **23% increase in conversions and a 10% reduction in cost per conversion**."

**Note**: Esta cifra es para Google Ads + GMP linking, no específicamente DV360. Pero aplica a la integración cross-platform.

**Direct link setup** ([13766070](https://support.google.com/displayvideo/answer/13766070)):

- Crear link desde **DV360 UI** (o desde GA4 admin).
- Auth flow: OAuth consent.
- Link es **account-level** (no per-advertiser).
- Once linked, audiences y conversions disponibles para DV360.

**Floodlight integration setup**:

- Crear link desde **CM360 UI**.
- GA4 se vincula al CM360 Floodlight config.
- CM360 Floodlight se linkea a DV360 ([kb-08-cm360-link-dv360-advertiser](kb-08-cm360-link-dv360-advertiser)).
- Three-way: GA4 → CM360 → DV360.

**Differences in audience export** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

- **Direct link**: GA4 audiences → DV360 **First-party audiences** (similar a Customer Match).
- **Floodlight integration**: audiences NO se exportan — pero GA4 conversion data se hace disponible via Floodlight activities.

**Attribution models** ([11356656](https://support.google.com/displayvideo/answer/11356656)):

- **Direct link**: **limited attribution models** (default last-click).
- **Floodlight integration**: **all attribution models** (Data-Driven Attribution, Position-Based, Time-Decay, etc.).
- **Implicación**: si necesitas Data-Driven Attribution, **Floodlight integration es necesaria**.

**Connection con Custom Bidding** ([kb-05-custom-bidding-rules-scripts-overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview)):

- **Direct link + Custom Bidding scripts**: GA4 conversions como input (e.g., "users que click through > 5 pages").
- **Floodlight integration + Custom Bidding scripts**: GA4 conversion data via Floodlight activity.
- **Both**: maximiza signals para custom bidding algorithms.

**Connection con Customer Match** ([kb-03-customer-match-setup-limites](../03-audiencias-targeting/kb-03-customer-match-setup-limites)):

- **Customer Match** = first-party data (emails, phones, device IDs) subidos a DV360.
- **GA4 audiences** = first-party data (visitantes, converters) de GA4.
- **Different sources, similar mechanic**: ambos se convierten en first-party audiences en DV360.

**Connection con Privacy Sandbox / cookieless**:

- GA4 es **más resistente a cookie restrictions** que cookies de third-party.
- Linking GA4 con DV360 da **measure resilience** en mundo cookieless.
- **Enhanced conversions** ([kb-08-floodlight-shared-data-layer](kb-08-floodlight-shared-data-layer)) complementan con first-party data hashed.
- Combination: GA4 audiences + Enhanced conversions + first-party data = robust cookieless strategy.

**Use cases canónicos**:

- **Audience targeting**: retargeting de GA4 visitors (e.g., "viewed product page 3+ times") en DV360.
- **Lookalike modeling**: GA4 converters como seed para DV360 Lookalike audiences.
- **Custom bidding signals**: GA4 goals (e.g., "engaged session > 60s") como input.
- **Cross-channel attribution**: unified view de user journey (GA4 web + DV360 display).

**Operational considerations**:

- **Direct link permissions**: GA4 admin + DV360 admin both required.
- **Floodlight integration permissions**: CM360 admin + DV360 admin.
- **Latency**: GA4 data typically has 24-48h delay vs real-time.
- **Sampling**: GA4 may apply sampling en high-traffic accounts.

## Gotchas

- **"Both" es la recomendación** — no es "direct link vs Floodlight". Cada uno da features distintas. Usar solo uno deja features out.
- **Attribution models**: si necesitas Data-Driven Attribution, **Floodlight integration es obligatoria**. Direct link solo da limited models.
- **Audience export timing**: GA4 audiences pueden tardar **24-48h** en aparecer en DV360 tras linking. **No planificar campaigns con assumption de sync inmediato**.
- **GA4 vs Universal Analytics**: el doc de [11356656](https://support.google.com/displayvideo/answer/11356656) menciona "Universal Analytics property" explícitamente. **Para GA4, verificar si el flow es el mismo** — Google has been migrating de UA a GA4. Asumir compat pero validar.
- **Direct link audience export** vs **Customer Match**: similar pero distinct. **GA4 audiences incluyen inferred behavior** (predictive signals), **Customer Match es raw customer data**.
- **Custom bidding con GA4 goals** puede tener **sampling bias** si GA4 aplica sampling. Validar inputs.
- **"23% increase / 10% reduction"**: cifra agregada de Google, **no garantiza resultados individuales**. Es un benchmark, no un SLA.
- **Linking a un GA4 property** no es linking a todas. **Multi-property setups** requieren linking cada property explícitamente.
- **PII en GA4 audiences**: si GA4 captures PII (emails) y los pasas a DV360, **compliance con GDPR/CCPA es tu responsabilidad**. Verificar con legal.
- **GA4 audience deletion en GA4** impacta DV360: si borras la audience en GA4, DV360 también la pierde. **No delete-and-recreate** sin planning.
- **BigQuery export** de GA4 es un **tercer path** además de las dos linking options. Usar para custom analysis, no para DV360 targeting.
- **Direct link DV360 UI** está siendo migrada — el flow puede cambiar. Verificar doc oficial para state actual.

## Para ampliar

- [About linking Google Analytics to DV360](https://support.google.com/displayvideo/answer/11356656) — fuente canónica.
- [Direct link DV360 ↔ GA4](https://support.google.com/displayvideo/answer/13766070) — direct linking workflow.
- [GA4 + Floodlight integration](https://support.google.com/campaignmanager/answer/13776922) — CM360-side workflow.
- [CM360 link DV360 advertiser](kb-08-cm360-link-dv360-advertiser) — prerequisite para Floodlight integration.
- [Floodlight shared data layer](kb-08-floodlight-shared-data-layer) — base canónica.
- [Customer Match setup](../03-audiencias-targeting/kb-03-customer-match-setup-limites) — alternativa first-party data.
- [Custom bidding overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview) — usando GA4 data.
