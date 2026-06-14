---
id: kb-08-sa360-integration-dv360
area: 08-integraciones-gmp
title: "SA360 + DV360 + CM360: tres-way integration via Floodlight, search + display + direct, unified measurement"
status: verified
confidence: media
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/3027419
    type: oficial
  - url: https://support.google.com/displayvideo/answer/3155819
    type: oficial
  - url: https://support.google.com/marketingplatform/answer/9013955
    type: oficial
related: [kb-08-floodlight-shared-data-layer, kb-08-cm360-link-dv360-advertiser, kb-08-ga4-audience-linking]
tags: [sa360, search_ads_360, cm360, dv360, three_way_integration, integration_center, floodlight_shared, search_and_display, google_marketing_platform, cross_channel_attribution]
---

# SA360 + DV360 + CM360: tres-way integration via Floodlight, search + display + direct, unified measurement

**TL;DR** — **SA360 (search) + DV360 (display) + CM360 (direct)** se integran via **Floodlight shared data layer**: CM360 es el parent para Floodlight config, DV360 y SA360 lo heredan. **Integration Center** de Google Marketing Platform es el hub centralizado para crear estas integraciones. **Universal Analytics linking a DV360/SA360/CM360 está deprecated** ([Integrate products](https://support.google.com/marketingplatform/answer/9013955)). La tres-way integration enables unified conversion tracking, custom bidding cross-platform, y cross-channel attribution.

## Contexto

La tres-way integration SA360 + DV360 + CM360 es el setup "full GMP stack" para advertisers que quieren unified measurement across search, display, y direct. Sin esta integration, cada producto opera en silo con su propia conversion data. Con ella, las decisiones de bidding (e.g., DV360 custom bidding) pueden usar signals de los tres canales.

## Detalle

**Google Marketing Platform stack**:

- **CM360** (Campaign Manager 360): ad serving para **direct-sold** deals, PMP, PG, reserved inventory. Tiene **Floodlight Configuration** como parent.
- **DV360** (Display & Video 360): **programmatic** display + video + CTV + audio + DOOH. Hereda Floodlight config de CM360.
- **SA360** (Search Ads 360): **search engine marketing** management, cross-engine. Hereda Floodlight config de CM360.
- **GA4** (Google Analytics 4): **web analytics**. Linking opcional a cualquiera de los tres.
- **GMP Integration Center**: hub para crear integrations cross-product.

**Integration Center** ([9013955](https://support.google.com/marketingplatform/answer/9013955)):

- **Centralized hub** para crear integrations entre productos.
- **Lists current integrations**.
- **Integration recommendations** (e.g., "link Google Ads y Analytics para mejorar ROAS").
- **Status tracking** para integration requests.
- **Edit + delete** integrations.

**Tipos de integration** ([9013955](https://support.google.com/marketingplatform/answer/9013955)):

- **Direct integration**: link entre dos productos (e.g., CM360 ↔ DV360 via Floodlight share, DV360 ↔ GA4).
- **Three-way integration**: CM360 ↔ DV360 + CM360 ↔ SA360 + DV360 ↔ SA360 (transitivo via CM360).
- **Permissions**: típicamente requiere **admin** en ambos productos.

**Floodlight shared data layer** ([kb-08-floodlight-shared-data-layer](kb-08-floodlight-shared-data-layer)):

- **CM360** is the **parent** for Floodlight Configuration.
- **DV360 y SA360** son **consumers** que sync.
- Single source of truth para conversion events across search y display.

**Search + Display + Direct three-way benefits**:

- **Unified conversion tracking**: user searches en Google → click en SA360 ad → ve DV360 banner → convierte. **Atribución cross-channel** possible.
- **Custom bidding cross-platform**: SA360 y DV360 pueden usar **Floodlight activities** como inputs. **Single signal source**.
- **Audience sharing**: SA360 audiences (e.g., converters) se pueden usar en DV360 como targeting.
- **Bid strategy optimization**: **tCPA/tROAS** en DV360 puede informed por SA360 conversion data (vía Floodlight).
- **Reporting consolidado**: cross-channel view en reporting tools.

**CM360 ↔ DV360 linking** ([kb-08-cm360-link-dv360-advertiser](kb-08-cm360-link-dv360-advertiser)):

- **Share-based**, no direct.
- CM360 account admin shares Floodlight config con DV360 partner.
- DV360 admin crea new advertiser usando shared config.
- **8-hour sync delay**.

**CM360 ↔ SA360 linking**:

- SA360 syncs al CM360 Floodlight config.
- Cross-platform: **Floodlight activities son shared** entre CM360 y SA360.
- SA360 puede crear Floodlight activities también.
- Ver [How Floodlight activities are shared between CM360 and SA360](https://sa360/answer/9922312).

**DV360 ↔ SA360 (transitivo)**:

- Sin linking directo entre DV360 y SA360.
- **A través de CM360**: ambos linkean a CM360 → pueden compartir signals via Floodlight.
- **No API directa** entre DV360 y SA360.

**Universal Analytics deprecation** ([9013955](https://support.google.com/marketingplatform/answer/9013955)):

> "You can no longer link Universal Analytics to Display & Video 360, Search Ads 360, Campaign Manager 360, and Google Ads. To link these products to Google Analytics 4 instead."

- **UA sunset** (Google ya stopped processing new UA hits en July 2023).
- **GA4 es el replacement**.
- Migración: link a GA4 property en lugar de UA.

**Integration setup workflow**:

1. **CM360 setup** (si no existe): create CM360 advertiser + Floodlight Configuration.
2. **CM360 share** Floodlight config con DV360 y SA360 partners.
3. **DV360 setup**: create DV360 advertiser con shared CM360 Floodlight config.
4. **SA360 setup**: link SA360 account al CM360 Floodlight config.
5. **GA4 (opcional)**: link GA4 property a DV360 (direct) y/o CM360 (Floodlight integration).
6. **Verify** Integration Center que todas las integrations están activas.

**Common use cases**:

- **Full-funnel attribution**: search impression (SA360) → display retargeting (DV360) → conversion. **Unified report**.
- **Cross-platform budget allocation**: tCPA/tROAS optimiza en DV360 informed por SA360 conversions.
- **Custom bidding con cross-channel signals**: algorithms usan Floodlight activities que vienen de search + display.
- **Audience strategy**: SA360 converters → DV360 exclusion o lookalike seed.

**Integration Center status** ([9013955](https://support.google.com/marketingplatform/answer/9013955)):

- **Active**: integration working.
- **Pending**: request submitted, awaiting approval from other product admin.
- **Failed**: integration setup failed — diagnose via error message.

**Operational considerations**:

- **Permissions**: admin en **ambos lados** de cada integration.
- **Latency**: integrations can take hours to activate. **8 hours típico** para CM360-DV360 ([kb-08-cm360-link-dv360-advertiser](kb-08-cm360-link-dv360-advertiser)).
- **One-way data**: search data de SA360 puede ir a DV360 (via Floodlight), pero no al revés (DV360 conversion data doesn't inform SA360 bidding).

**Cross-product attribution models**:

- **Data-Driven Attribution (DDA)**: solo con Floodlight integration.
- **Last Click** o **Position-Based**: disponibles en cada producto independientemente.
- **Ver [kb-08-ga4-audience-linking](kb-08-ga4-audience-linking)** para GA4 attribution con DV360.

**Reporting consolidation**:

- **DV360 Instant Reporting** ([7674615](https://support.google.com/displayvideo/answer/7674615)) muestra DV360 conversions + cross-product attribution si configured.
- **SA360 Reporting** muestra search conversions con cross-channel view.
- **CM360 Reporting** es la master view si linked correctly.

**Pre-requisites para three-way integration**:

- **CM360 advertiser** con Floodlight Configuration.
- **DV360 partner + advertiser** con shared CM360 Floodlight config.
- **SA360 account** linked al CM360 Floodlight.
- **GA4 property** (opcional pero recomendado) linked a cualquiera.
- **Admin permissions** en todos los productos.

## Gotchas

- **CM360 es parent — no peer**: si no tienes CM360, no puedes tener Floodlight shared. **SA360 y DV360 independientes sin CM360 es un silo setup** (no cross-product attribution).
- **"Three-way" no es linking directo SA360↔DV360**: el transitive via CM360 es la única forma. **No busques un "SA360-DV360 link" en Integration Center**.
- **Universal Analytics sunset**: si tienes integraciones con UA, están deprecated. **Migrar a GA4 ASAP**.
- **Floodlight Config en CM360 es single**: el CM360 advertiser tiene un Floodlight config. Si quieres usar un subset de activities en DV360, **todas las activities deben existir en CM360**.
- **Search data de SA360 no informs SA360 → DV360 bidding directamente**: el path es **SA360 conversion → Floodlight → DV360 sees via shared config**. Hay latencia.
- **Permissions bottleneck**: cada integration requiere admin en ambos lados. **Si falta un admin, bloquear todo**.
- **"Integration recommendations" en Integration Center** son heurísticas, **no SLA**. **Revisar manualmente** antes de aceptar recommendations.
- **Custom Variables sync CM360 → SA360 only**: si defines CFV en CM360, sync a SA360. **No sync a DV360 directamente** — DV360 lee via CM360.
- **8-hour sync delay** entre CM360 y DV360 se **apila** con latencia de SA360-CM360. Total latency puede ser **16-24 hours** para cross-product signal propagation.
- **GDPR/CCPA consent en Floodlight tags**: si tu CM360 setup no respeta consent signals, **todos los productos downstream heredan el problema**.
- **Integration Center status "Failed"** no siempre explica why. **Diagnosticar manualmente** si las integraciones no funcionan como esperado.
- **"Edit" integration en Integration Center puede romper** downstream signals. **Validar** antes de editar.
- **GA4 linking es independiente** del CM360-DV360 linking. No asumas que uno implica el otro.

## Para ampliar

- [Integrate products (GMP Integration Center)](https://support.google.com/marketingplatform/answer/9013955) — fuente canónica de integrations.
- [Display & Video 360 overview](https://support.google.com/displayvideo/answer/9059464) — DV360 modules overview.
- [Floodlight shared data layer](kb-08-floodlight-shared-data-layer) — base de la three-way integration.
- [CM360 link DV360 advertiser](kb-08-cm360-link-dv360-advertiser) — mecánica de linking CM360-DV360.
- [GA4 audience linking](kb-08-ga4-audience-linking) — alternative measurement path.
- [Manage Google Marketing Platform](https://support.google.com/marketingplatform/topic/9013757?hl=en&ref_topic=9011786) — admin overview.
