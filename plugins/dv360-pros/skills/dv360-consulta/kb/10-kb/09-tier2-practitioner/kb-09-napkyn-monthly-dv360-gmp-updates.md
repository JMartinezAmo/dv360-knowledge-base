---
id: kb-09-napkyn-monthly-dv360-gmp-updates
area: 09-tier2-practitioner
title: "Napkyn en DV360: monthly updates digests, Tag Guaranteed sunset, non-skippable YouTube TV, Cost Transparency"
status: verified
confidence: media
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://www.napkyn.com/blog/what-s-new-in-dv360-summer-2023
    type: practitioner
  - url: https://www.napkyn.com/blog/october-2024-ga4-gmp-updates
    type: practitioner
  - url: https://www.napkyn.com/blog/july-2024-ga4-google-updates
    type: practitioner
related: [kb-02-pmp-vs-pg-vs-preferred-deals, kb-04-youtube-tv-instant-reserve-vs-rtb, kb-08-ga4-audience-linking]
tags: [napkyn, practitioner, monthly_updates, tag_guaranteed_sunset, programmatic_guaranteed, instant_reserve, non_skippable_30_60, cost_transparency, attribution_corrections, bigquery_export, gemini]
---

# Napkyn en DV360: monthly updates digests, Tag Guaranteed sunset, non-skippable YouTube TV, Cost Transparency

**TL;DR** — Napkyn es un **boutique digital consultancy** especializado en GA4, GMP, y DV360. Publica **monthly updates digests** que resumen announcements oficiales de Google con commentary practitioner. Posts canónicos cubren: **Tag Guaranteed sunset Jun 30 2023** (migrate a Programmatic Guaranteed), **30/60-sec non-skippable YouTube TV via Instant Reserve** (US only), **Cost Transparency reports**, **GA4 attribution corrections for CM360 + DV360** (Oct 2024), **BigQuery session-scoped traffic sources** (Oct 2024), **Gemini en Looker Studio Pro** (Oct 2024).

> **Practitioner perspective**: Napkyn content es **boutique consultancy** interpretation, complement a doc oficial. Foco en **operational impact** ("what to do today"), no strategic. Validar contra doc oficial.

## Contexto

Napkyn es un **smaller player** que Adswerve/Choreograph — boutique consultancy, no mega-reseller. Su **ventaja comparativa** es el **monthly digest format**: posts que resumen todos los Google updates del mes con practitioner commentary. Útil para **mantenerse al día** sin leer 50 announcements oficiales. No es paywall pero contenido está **time-bounded** (cada post es de su mes específico).

## Detalle

### 1. Tag Guaranteed sunset (Jun 2023, Napkyn)

**El cambio** ([What's New DV360 Summer 2023](https://www.napkyn.com/blog/what-s-new-in-dv360-summer-2023)):

> "DV360 is phasing out Tag Guaranteed (TG) as a transaction method for new inventory sources."

**Key dates**:
- **Jun 1, 2023**: New TG inventory sources no longer allowed. TG as transaction method unavailable for new inventory. Existing TG inventory sources remain active for a limited duration.
- **Jun 30, 2023**: All remaining active TG inventory sources cease and no longer incur expenses. LIs targeting TG sources must have alternative transaction methods set before this deadline.

**Recommended replacement**: Programmatic Guaranteed deals, que proveen:
- Automated buying solution.
- Tagless trafficking.
- Advanced targeting.
- Consolidated reporting and billing.

**Alternative**: Work directly con publishers if a programmatic deal is not feasible.

> **Cross-reference**: ver [kb-02-pmp-vs-pg-vs-preferred-deals](../02-inventory-deals/kb-02-pmp-vs-pg-vs-preferred-deals) para PG deep dive.

### 2. 30/60-sec non-skippable YouTube TV via Instant Reserve (Summer 2023, Napkyn)

**Feature**: Non-skippable ads (30 o 60 seconds) when targeting YouTube TV y YouTube Select lineups via **Instant Reserve**.

**Additional targeting features via Instant Reserve**:
- Custom Affinity targeting.
- Detailed demographics.
- Life events.
- In-market audiences.

**Availability by region**:
- 30 & 60-sec non-skippable ads for YouTube TV: **United States** only.
- 30-sec non-skippable ads for YouTube Select on CTV devices: **US, Canada, UK, Japan, South Korea**.

> **Cross-reference**: ver [kb-04-youtube-tv-instant-reserve-vs-rtb](../04-youtube-ctv-audio-dooh/kb-04-youtube-tv-instant-reserve-vs-rtb) para context más amplio sobre YouTube TV.

### 3. Cost Transparency reports (Summer 2023, Napkyn)

**Feature**: New reports designed to dissect media expenses y validate revenue accuracy.

> "Cost transparency reports allow you to analyze media costs for individual sellers and compare their gross revenue, all while safeguarding contractual details. This invaluable tool helps ensure transparency and prevents any hidden fees during the media buying process."

**Doc canónica**: [Cost Transparency reporting](https://support.google.com/displayvideo/answer/13570482).

### 4. GA4 attribution corrections for CM360 + DV360 (Oct 2024, Napkyn)

**El cambio** ([Oct 2024 GMP updates](https://www.napkyn.com/blog/october-2024-ga4-gmp-updates)):

> "Updates address misattributions for **Campaign Manager 360 and DV360**, improving multi-channel attribution accuracy."

**Specifics**:
- Recent updates address **attribution issues in CM360**, specifically fixing misattributions related to **Campaign Manager's URLs**.
- Correction aligns con **GA4's attribution models**, creating more consistent cross-platform measurement.

**Use case (Napkyn)**:
> "An airline that relies on multi-channel campaigns can now better track conversions from various campaigns, improving insights into user journeys across search, display, and email campaigns."

**Practical impact**:
- Pre-Oct 2024: some CM360-driven conversions were misattributed to DV360 (o vice versa) por URL mismatches.
- Post-Oct 2024: corrections align with GA4's data-driven attribution.

> **Cross-reference**: ver [kb-08-cm360-link-dv360-advertiser](../08-integraciones-gmp/kb-08-cm360-link-dv360-advertiser) y [kb-08-ga4-audience-linking](../08-integraciones-gmp/kb-08-ga4-audience-linking).

### 5. BigQuery session-scoped traffic sources (Oct 2024, Napkyn)

**Feature**: GA4's BigQuery export now includes **session-scoped traffic sources** via new **session_traffic_source_last_click (STSLC)** feature.

**What it does**:
- Introduces the **last non-direct attribution model** (used in GA4 UI) into BigQuery export.
- Eliminates need for complex SQL queries to reconstruct GA4's attribution model.
- Removes requirement to pull extra data from Google Ads when using gclid auto-tagging.

**Key benefit (Napkyn)**:
> "This feature significantly reduces discrepancies between the GA4 UI and BigQuery session attribution numbers."

**New BigQuery Event Export fields** (Oct 2024):
- `batch_page_id`
- `batch_ordering_id`
- `batch_event_index`

Para replicate browser's collection order. **Use case**: advanced channel analysis and event sequencing.

### 6. Looker Studio + Gemini (Oct 2024, Napkyn)

**Feature**: Looker Studio Pro users now have access to **Gemini** AI assistant.

**Capabilities**:
- Suggests calculated fields.
- Simplifies data manipulation.
- Supports creating presentations directly in Google Slides.

**Use case (Napkyn)**:
> "A marketing agency can quickly set up campaign performance reports and share them with clients via Google Slides, reducing reporting time."

### 7. Other notable Oct 2024 Napkyn items (DV360 specific)

**Bidding Adjustments** (Starting Oct 23): "DV360 will stop using multiple waterfall calls for mobile app inventory" (truncated in fetch — need full doc). Implication: faster, more efficient mobile app bidding.

**Attribution Channel Assignments** (Oct 2024): Significant improvements for **more accurate channel group assignments** for key events. Reduces events incorrectly attributed to "Direct" channel. Enhanced cross-channel y cross-device attribution.

### 8. July 2024 GA4 + Google updates (Napkyn)

**Internet Explorer support ends** (Effective Jul 15, 2024): Google Tag and Google Tag Manager ya no soportan IE. Scripts may still function, pero Google will not actively test or fix IE issues. Aligns con Microsoft June 15, 2022 end-of-support for IE.

**Custom Template API Unit Testing** (long-awaited): Can write unit tests para complex APIs that return an object (Firestore, LocalStorage). Previously impossible. [Read more](https://developers.google.com/tag-platform/tag-manager/server-side/api#mockobject).

**Cookies NOT going away** (Napkyn perspective):
> "Google Chrome has confirmed that they will not be phasing out cookies. Instead, they are enhancing their browser with additional privacy controls."

> **Note**: Napkyn article es de Jul 2024. Google después cambió timeline varias veces. **Validar contra announcements más recientes** — la posición actual puede ser diferente.

**Cross-Channel Budgeting en GA4**: closed alpha. Helps users analyze historical performance data to optimize media budgets. Features: Budgeting Overview, Projections Report, Data-Driven Insights, Budget Monitoring, Optimization Recommendations.

**Required Config for Automatically Collected Events** (Jul 2024): GA4 now mandates `config` command o Google tag on web pages. Mandatory Config Command. Prevention of "phantom" events. Improved Attribution Accuracy (eliminate `(not set)`).

**Session-Scoped Dimensions en BigQuery** (Jul 2024): STSLC feature added. **Reduces discrepancies** between GA4 UI and BigQuery session attribution.

**New BigQuery Event Export Fields**: `batch_page_id`, `batch_ordering_id`, `batch_event_index`.

### 9. Netflix Ads en DV360 (Jul 2024, Napkyn)

**Launch roadmap**:
- **Introductory Launch**: August 2024.
- **Full Launch**: November 2024.

**Platform stats** (per Napkyn):
- Global Monthly Active Users: 40 million.
- New Members Choosing Ad-Supported Plan: 45%.
- Average Monthly Watch Time: 10+ hours.

**Technical features**:
- Ad Experience: hand-curated ad breaks, frequency caps, 1080p video quality.

> **Cross-reference**: ver [kb-04-inventory-2025-2026-netflix-tubi-household](../04-youtube-ctv-audio-dooh/kb-04-inventory-2025-2026-netflix-tubi-household) para Netflix pre-registration announcement.

## Napkyn's content cadence

**Pattern observed**: Napkyn publica **monthly digests** (Jul 2024, Oct 2024) + **occasional feature-specific posts** (Summer 2023 DV360, etc.). Cada digest resume los announcements de Google del mes con practitioner commentary.

**Use case típico para esta nota**:
- **Monthly check-in**: cuando un practitioner necesita "what changed en DV360 este mes sin leer 50 announcements".
- **Historical reference**: cuando se necesita entender la timeline de un cambio específico.
- **Cross-product context**: Napkyn cubre CM360 + DV360 + SA360 + GA4 + Looker Studio + BigQuery en cada digest.

## Gotchas

- **Napkyn posts son time-bounded**: un post de Jul 2024 cubre lo que pasó **en Jul 2024**. **No es evergreen content**. Verificar la fecha del post antes de aplicar consejos.
- **"Boutique consultancy" bias**: Napkyn puede tener perspective "small-agency-friendly". Si operas a gran escala (Tier 1 holding), su advice puede no apply.
- **Quoting Google announcements**: Napkyn posts son **summaries**, no reemplazos. Para cambios críticos, ir a la source (Help Center o release notes).
- **"Cookies NOT going away" de Jul 2024 puede estar outdated**: la position de Google sobre cookies ha cambiado varias veces. **Validar contra current state** en 2026.
- **Tag Guaranteed sunset Jun 30, 2023**: ya pasó. Si encuentras LIs viejos con TG, **migrar a PG ASAP** o dejar de servir.
- **Netflix launch timeline Aug-Nov 2024**: useful context — si estás planeando Netflix campaigns en 2026, la integración ya está madura.
- **Cross-Channel Budgeting en GA4 = closed alpha** (Jul 2024). **Status en 2026 puede ser GA** — verificar.
- **Gemini en Looker Studio Pro** (Oct 2024): requiere **Looker Studio Pro subscription**. **No es free tier**.

## Para ampliar

- [What's New in DV360 - Summer 2023](https://www.napkyn.com/blog/what-s-new-in-dv360-summer-2023) — Tag Guaranteed sunset, non-skippable YouTube TV, Cost Transparency.
- [October 2024 GA4 & GMP Updates](https://www.napkyn.com/blog/october-2024-ga4-gmp-updates) — attribution corrections, BigQuery session-scoped, Gemini.
- [July 2024 GA4 & Google Updates](https://www.napkyn.com/blog/july-2024-ga4-google-updates) — IE support end, cookies status, Netflix launch.
- [PMP vs PG vs Preferred deals](../02-inventory-deals/kb-02-pmp-vs-pg-vs-preferred-deals) — Tag Guaranteed replacement.
- [YouTube TV vs RTB](../04-youtube-ctv-audio-dooh/kb-04-youtube-tv-instant-reserve-vs-rtb) — non-skippable 30/60.
- [CM360 link DV360 advertiser](../08-integraciones-gmp/kb-08-cm360-link-dv360-advertiser) — attribution corrections context.
- [GA4 audience linking](../08-integraciones-gmp/kb-08-ga4-audience-linking) — BigQuery export improvements.
