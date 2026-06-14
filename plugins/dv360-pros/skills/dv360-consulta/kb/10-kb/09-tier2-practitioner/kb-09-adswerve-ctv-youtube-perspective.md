---
id: kb-09-adswerve-ctv-youtube-perspective
area: 09-tier2-practitioner
title: "Adswerve en DV360: perspective practitioner sobre CTV inventory, YouTube TV, Custom Bidding, y 3P IFA audiences"
status: verified
confidence: media
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://adswerve.com/blog/demystifying-connected-tv-for-media-buyers
    type: practitioner
  - url: https://adswerve.com/blog/last-quarters-10-most-important-dv360-product-updates
    type: practitioner
  - url: https://adswerve.com/blog/why-to-consider-dv360-as-your-dsp-of-choice
    type: practitioner
related: [kb-04-ctv-insertion-order-setup, kb-04-youtube-tv-instant-reserve-vs-rtb, kb-05-custom-bidding-rules-scripts-overview, kb-08-ga4-audience-linking]
tags: [adswerve, practitioner, ctv, ott, vMVPD, AVOD, TVE, youTube_tv, youTube_ctv, 3p_audiences, ifa, liveramp, comscore, custom_bidding_python, troubleshoot, frequency_cap, custom_floodlight_variables]
---

# Adswerve en DV360: perspective practitioner sobre CTV inventory, YouTube TV, Custom Bidding, y 3P IFA audiences

**TL;DR** — Adswerve es un **Google Marketing Platform partner reseller** con foco en DV360, CTV, y YouTube. Ofrece perspective **practitioner** (vs oficial Google) sobre CTV taxonomy (vMVPD/AVOD/TVE), YouTube TV vs YouTube CTV inventory access, **3P IFA-based audiences** (LiveRamp, ComScore, Nielsen), **Custom Bidding via Python scripts**, y operational troubleshooting. Adswerve Connect = hub para clients con training, account info, y proprietary tools.

> **Practitioner perspective**: este contenido es **Adswerve** interpretation y best practices. **Complementa**, no reemplaza, la doc oficial de Google Help Center. Validar contra docs oficiales antes de decisiones operativas.

## Contexto

Adswerve es uno de los principales Google Marketing Platform resellers. Sus blog posts tienen **practitioner-grade content** — son el equivalente Help Center "interpretado por practitioners". Su perspective es especialmente útil para: CTV taxonomy clarifications, Custom Bidding real-world use cases, y cross-product (CM360, GA4, GMP) integration patterns. Como reseller, tienen incentive comercial, pero su blog content es técnicamente sólido y citado frecuentemente en la comunidad.

## Detalle

### 1. CTV taxonomy (Adswerve "Demystifying CTV" guide)

**CTV types** ([Demystifying CTV](https://adswerve.com/blog/demystifying-connected-tv-for-media-buyers)):

| Type | Description | Examples | Note clave |
|------|-------------|----------|------------|
| **vMVPD** (Virtual Multichannel Video Programming Distributor) | Virtual cable — digital linear TV streaming | FuboTV, PhiloTV Live, SlingTV, DirecTV Now, Hulu Live | Larger variety de audiences (consumidores pueden switch entre publishers) |
| **AVOD** (Advertising Video On Demand) | Free on-demand video con ads distributed | YouTube, TubiTV, The Roku Channel, PlutoTV, Vudu, Hulu, PhiloTV, Crackle | SVOD version (Netflix, HBO Max, Prime Video, Disney+, AppleTV+, Discovery+) **no permite ads** |
| **TVE** (TV Everywhere) | Cable subscribers log into apps para ver ese canal's content | ABC, A&E, AMC, TNT, FOX | Apps available en many devices (Roku, Apple TV) |

**CTV vs OTT clarified**:
- **CTV** = hardware/device (Smart TV, Gaming Console, Roku, Amazon Firestick).
- **OTT** = "over-the-top" TV-like content over internet, **regardless of device** (e.g., Hulu on desktop).

**Connected TV formats**:
- **Long Form** = > 10 minutes (FEP — Full Episode Player, 20-60 min typical). High completion rates, ~100% viewability. **Beware applying viewability settings** — not measured like traditional viewability.
- **Short Form** = < 10 minutes. Highlights on ESPN, YouTube, Cinedigm, ZMG, ABC. **Include mobile devices** for this content type.
- **Streaming** = real-time (not on-demand). Highest CPMs (**up to $75**). Nearly impossible to forecast accurately. Low scale. **Use day-parting** for right bid times. **Avoid heavy targeting layering**.

**Ad-supported services in DV360**:
- Content Suppliers: YouTube, Roku, SlingTV, PlutoTV, TubiTV, Vudu, UNIFD, Samsung TV Plus.
- Content Creators: Disney-Hulu, Discovery INC, FloSports, CBS, A&E, CNN, Univision NOW.
- Subscription-based (no ads): Netflix, Disney+, Apple TV+, Discovery+.

**Pro tip (Adswerve)**: Reach out to video exchanges like **SpotX** para curate group de CTV publishers to target in one deal ID, o **Xandr** para save time.

### 2. YouTube TV vs YouTube CTV in DV360

**YouTube TV** (Adswerve):
- Purchased through a **Preferred deal** secured via client's Google Ads point of contact.
- Reach out to Google Ads POC for targeting, pricing, and next steps.

**YouTube Connected TV** (Adswerve):
- Readily available en **open auction** through standard YouTube Line Item workflow.
- Activation method: decrease bid adjustments in a Line Item.

> **Cross-reference**: ver [kb-04-youtube-tv-instant-reserve-vs-rtb](../04-youtube-ctv-audio-dooh/kb-04-youtube-tv-instant-reserve-vs-rtb) para las 3 vías (RTB, YouTube Select, Instant Reserve) — Adswerve simplifica a 2 pero la doc oficial cubre 3.

### 3. 3P IFA-based CTV audiences (Adswerve perspective)

**Identifier for Advertisers (IFA)** audiences están becoming more adopted. Google anunció "3P partners have all met our policy standards for using IFA-based audience lists" — allowing DV360 media buyers a **serve audience-targeted ads across TV screens** while maintaining viewer privacy.

**Cómo empezar**:
- Search for **"LiveRamp Data Store"** y **"CTV audiences by Nielsen"** en Audience List Targeting section de Line Items.

**Por qué IFAs matter**:
- TV screens don't use cookies o device IDs como desktop/mobile.
- Industry previously relied on IP addresses (PII, accuracy issues) y publisher-specific IDs (no cross-publisher).
- **IFAs** son:
  - Different en each device.
  - Completely disconnected from hardware ID, MAC address, IMEI, o IP.
  - Track performance y audiences en privacy-safe way.

**Más audiencia partners (Adswerve "Q2 2020" guide)**:
- **ComScore** — demographic y behavioral segments (onboarded via Oracle).
  - Find en Audience List section: `"Comscore - CTV - OTT"` (demo) y `"Comscore - CTV - Personas"` (behavioral).
- **LiveRamp** — 3P IFA-based CTV audiences mapped to IdentityLink (available upon request).

**Caveat de Adswerve**: Scale is unknown — treat ambos como "test and learn" opportunity.

### 4. Custom Bidding con Python scripts (Adswerve perspective)

**Custom Bidding allows advertisers** to combine Google's machine learning con brand's unique insights para auto-optimize toward KPIs como transaction value, customer value, y weighted conversions.

**Pre-DV360 Custom Bidding** (antes): only automated bidding for:
- Maximizing clicks.
- Viewable impressions con ActiveView.
- Conversions from a floodlight.

**Custom Bidding** (ahora): using a **custom Python script**, DV360 can **score ad impressions** to define how much each impression is worth based on its expected ability to drive the chosen KPI.

**When to use** (Adswerve):
- Your campaign goal **is not available** as an auto-bidding algorithm dropdown.
- The campaign has many conversion pixels attached but only one counts toward the ultimate goal.
- You have **advanced KPIs** and want more automation, less manual work.

> **Note (Adswerve)**: GA360 events are available in beta (Custom Bidding with GA360).

> **Cross-reference**: ver [kb-05-custom-bidding-rules-scripts-overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview) para los detalles canónicos.

### 5. 10 Most Important DV360 Product Updates (Q2 2020 snapshot, Adswerve)

**New Opportunities** ([Last Quarter's 10 Most Important](https://adswerve.com/blog/last-quarters-10-most-important-dv360-product-updates)):

1. **Custom Bidding Algorithms** (ver #4).
2. **New TV Planning and Buying Tools**:
   - Dedicated TV section en Marketplace.
   - Auction packages (pre-bundled CTV inventory).
   - New "OTT line item" y TV Insertion Order.
3. **Audience Targeting for Connected TV** (ver #3).
4. **Additional Details in Troubleshooter Tool**: new reasons for rejection, detailed descriptions, call-outs about which settings are limiting opportunities.
   - When to use: campaigns not delivering expected impressions o spend, identifying which frequency cap en campaign hierarchy is causing lost impressions, etc.
5. **Pivot Floodlight Activities in Offline Reports**: show which Floodlight activity drove strongest performance sin pull separate reports.
6. **Turn Plans into Insertion Orders and Line Items**: "Set up" button next to each plan to move from planning to execution.
7. **Report on % Invalid Impressions Blocked by Pre-Bids**: new metric en offline reporting.
8. **New Inventory Opportunities** (truncated, no detail).

> **Caveat de timing**: este article es de Q2 2020. Algunas features pueden estar deprecated o cambiadas. Validar contra doc oficial.

### 6. CM360 + GA4 integration (Adswerve "4 reasons" guide)

**4 razones para usar CM360 con GA4** ([4 Reasons](https://adswerve.com/blog/4-reasons-why-you-should-be-using-cm360-with-ga4)):

1. **Seamless Integration for Enhanced Insights**: Unified data sources, holistic campaign measurement.
   - Note: CM360 reports siendo added to **Acquisition section de GA4**.

2. **Advanced Attribution & Conversion Tracking**: GA4 machine learning-powered attribution models + CM360 detailed campaign data.

3. **Enhanced Campaign Optimization**: Real-time GA4 + CM360 insights, granular audience targeting, simplified bidding & reporting.

4. **Future-Proofing Analytics Strategy**: Adapting to privacy changes, scalability.

**Pro tip (Adswerve)**: GA4 linking process:
1. En CM360: **Floodlight → Configuration → Google Analytics**.
2. Click **New link** y select a GA4 property.
3. Need: **Admin access & Floodlight permissions** en CM360 + **Editor permissions** en GA4.
4. To unlink: same path, select property to remove.

**Caveats (Adswerve)**:
- Attribution models and conversion reporting pueden differ across platforms.
- Invalid clicks may still result in conversions en GA4.
- **GA4 currently does not report view-through conversions** (differ from Universal Analytics).

> **Cross-reference**: ver [kb-08-ga4-audience-linking](../08-integraciones-gmp/kb-08-ga4-audience-linking) para detalles canónicos.

### 7. First-party data y PAIR (Adswerve "Future-Proof" guide)

**First-Party Data in GMP** ([Future-Proof](https://adswerve.com/blog/future-proof-your-marketing-leveraging-first-party-data-solutions-in-cm360-ga4-and-gmp)):

- CM360 es **invaluable** as 1P data media hub: floodlight creation, direct integrations with 3P measurement + GA4 + GTM (Consent Mode compat), Instant Reporting, cross-device CTV measurement (incl. YouTube).
- GA4 como **central hub for analytics teams**: integration with CM360 (Floodlight), DV360 (audiences + bidding), SA360 (reporting + bidding).
- **3 actionable tactics**:
  1. **Search Bidding: Value-Based**: import GA4, Adobe Analytics, o BQ data into Google Ads o SA360.
  2. **Programmatic Bidding: Custom or Automated**: custom script OR in-line settings con GA4, CM360, o BQ data.
  3. **Audience Capabilities**: upload + share Customer Match, LiveRamp, GA4, CM360, o BQ audience sets con DV360.

**PAIR (Publisher Advertiser Identity Resolution)** (Adswerve):

> "PAIR gives publishers and advertisers the option to securely and privately reconcile their first-party data for audiences who have visited both an advertiser's and a publisher's site."

- Compatible industry players: **LiveRamp, NBCU, Disney's DRAX**.
- DV360 serves as activation hub.
- Makes programmatic media targeting **stronger than through 3P cookies**.

> **Cross-reference**: PAIR ya mencionado anteriormente — "PAIR audiences" como secure privacy-forward way to reconcile 1P data.

## Gotchas

- **Adswerve es reseller, tiene incentive comercial**: leer con lens crítico. **Su blog es bueno, pero no es oficial**.
- **El "Last Quarter's 10 Most Important" article es Q2 2020** — 6 años de antigüedad. Features pueden estar deprecated o haber cambiado significativamente. **Validar contra doc oficial actual**.
- **CTV taxonomy de Adswerve es "una" de varias**: otros practitioners usan taxonomías diferentes. Lo importante es entender vMVPD/AVOD/TVE y CTV/OTT distinction.
- **3P audience "scale is unknown"** (palabras de Adswerve) — ComScore y LiveRamp en DV360 son **nuevos en 2020**, su scale puede haber cambiado dramáticamente desde entonces.
- **"GA360 events en beta"** en el article de 2020 puede ser ya GA4 standard en 2026. Validar.
- **"GA4 currently does not report view-through conversions"** era cierto en 2020; **puede haber cambiado**. GA4 ha evolucionado mucho.
- **Pro tip "Use SpotX o Xandr"** — esos exchanges pueden tener partnerships o availability different en 2026. Verificar.
- **Audience taxonomy `"Comscore - CTV - OTT"`** puede haber cambiado. ComScore fue adquirido por Charle y reorganizado.
- **"Custom Bidding con Python script"** en doc Adswerve coincide con la doc oficial ([9728993](https://support.google.com/displayvideo/answer/9728993)) — buena corroboración.
- **PAIR mentioned como compatible con NBCU y Disney DRAX**: cross-reference con [kb-04-inventory-2025-2026-netflix-tubi-household](../04-youtube-ctv-audio-dooh/kb-04-inventory-2025-2026-netflix-tubi-household) que menciona Netflix pre-registration — **PAIR partnerships pueden haber evolucionado**.
- **Adswerve Connect** es un **producto de pago** (no free). El blog content es free pero el hub requiere client relationship.

## Para ampliar

- [Demystifying CTV for Media Buyers](https://adswerve.com/blog/demystifying-connected-tv-for-media-buyers) — fuente canónica de CTV taxonomy.
- [Last Quarter's 10 Most Important DV360 Product Updates](https://adswerve.com/blog/last-quarters-10-most-important-dv360-product-updates) — Q2 2020 snapshot (validar fecha).
- [4 Reasons Why You Should Be Using CM360 with GA4](https://adswerve.com/blog/4-reasons-why-you-should-be-using-cm360-with-ga4) — CM360 + GA4 integration.
- [Future-Proof: First-Party Data in CM360, GA4, and GMP](https://adswerve.com/blog/future-proof-your-marketing-leveraging-first-party-data-solutions-in-cm360-ga4-and-gmp) — 1P data + PAIR.
- [Why consider DV360 as your DSP of choice](https://adswerve.com/blog/why-to-consider-dv360-as-your-dsp-of-choice) — strategic perspective.
- [Adswerve DV360 page](https://adswerve.com/partners/google/display-and-video-360) — partner page.
- [CTV IO setup](../04-youtube-ctv-audio-dooh/kb-04-ctv-insertion-order-setup) — doc oficial complement.
- [YouTube TV vs RTB](../04-youtube-ctv-audio-dooh/kb-04-youtube-tv-instant-reserve-vs-rtb) — YouTube inventory.
- [Custom Bidding overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview) — doc oficial.
- [GA4 audience linking](../08-integraciones-gmp/kb-08-ga4-audience-linking) — doc oficial complement.
