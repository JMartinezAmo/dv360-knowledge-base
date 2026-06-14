---
id: kb-06-brand-suitability-controls-q2-2026
area: 06-measurement-brand-safety
title: "Brand suitability en DV360: Brand safety vs suitability, content categories levels, Q2 2026 deprecation de legacy categories hacia content themes"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/3032915
    type: oficial
  - url: https://support.google.com/displayvideo/answer/17006423
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15968266
    type: oficial
related: [kb-06-viewability-targeting-active-view, kb-06-creative-rotation-deprecation-aug-2026, kb-01-jerarquia-partner-advertiser-campaign-io-li]
tags: [brand_safety, brand_suitability, content_categories, content_themes, digital_content_labels, sensitive_categories, deprecation, q2_2026, profanity, violence, drugs, sexualized_content, hurtful_language, inventory_modes, youtube_sponsorships, sov]
---

# Brand suitability en DV360: Brand safety vs suitability, content categories levels, Q2 2026 deprecation de legacy categories hacia content themes

**TL;DR** — **Brand Safety** filtra contenido inappropriate que ningún advertiser quiere ver (harmful, illegal). **Brand Suitability** es opt-in/opt-out de contenido que algunos advertisers aceptan y otros no (mutually exclusive con brand safety). DV360 ofrece 3 niveles: **Maximum, Moderate, Limited**, con tablas específicas por content type (Profanity, Sexualized Content, Violence, Drugs, Hurtful Language). **Q2 2026 deprecation**: legacy **Digital content labels** y **sensitive category exclusions** deprecated, replaced by **Advanced brand safety controls (inventory Modes + content themes)**. **Q2 2026 deprecation**: legacy **category exclusions** (e.g., News, Politics) deprecated, replaced by **Advertiser-level content themes**. **Action required**: migrar antes del cutover.

## Contexto

Brand safety/suitability es la pieza de DV360 que evita que un ad de una marca de lujo aparezca en content con violence o de una marca de retail aparezca en content adult-themed. La estructura de Brand Safety (universal) vs Brand Suitability (configurable) ha existido por años. La deprecation Q2 2026 de las legacy categories hacia un sistema unificado de "content themes" + "inventory modes" simplifica la operativa pero requiere migración cuidadosa de advertisers con categories legacy.

## Detalle

**Brand Safety vs Brand Suitability** ([3032915](https://support.google.com/displayvideo/answer/3032915)):

| Concepto | Definición |
|----------|-----------|
| **Brand Safety** | Automatically filter out inappropriate or harmful content que **ningún advertiser**, independientemente de vertical o preference, **nunca** quiere run on. Universal filter. |
| **Brand Suitability** | Allow advertisers a opt-in/opt-out de traffic que some advertisers find acceptable while others don't. **Mutually exclusive** con brand safety content: all brand suitability content is brand safe. |

**Operativa**:
- Brand suitability controls se configuran al **advertiser level** → aplican a todas las LIs.
- Configuras: **Content categories**, **Other content types**, **Excluded themes**.
- Auto-aplican a all LIs (current and future).
- También se puede **block channels of apps or URLs** para prevent ads de serving near unsuitable content.

**3 content category levels** ([3032915](https://support.google.com/displayvideo/answer/3032915)):

| Level | Significado |
|-------|-------------|
| **Maximum** | Most inclusive. Allows content con profanity/violence moderate. |
| **Moderate** | Middle. Excludes some content. |
| **Limited** | Most restrictive. Excludes most content. |

**Tablas por content type** (resumen de las 5 que define DV360):

**Profanity**:
- Light profanity en comedic/artistic: included in all 3 levels.
- Moderate profanity, music video: included en Maximum + Moderate, excluded en Limited.
- Strong profanity en comedy/documentary/news: included solo en Maximum.

**Sexualized Content**:
- Romance, kissing, limited clothing non-sexual: included en all 3.
- Limited clothing sexual, sensual dancing: included en Max + Mod, excluded en Limited.
- Blurred nudity, focus on sexual body parts: included solo en Max.

**Violence**:
- Mild violence sin blood: all 3.
- Violence en video games/comedy/music videos: all 3 (porque son creative context).
- Blood, gore, animal violence, sports/accidents serious injury: included solo en Max.

**Drugs**:
- Humorous references, education: all 3.
- Consumption/fabrication/distribution en music/comedy/news: included en Max, excluded en Mod + Limited.

**Hurtful Language**:
- News/documentary/education con biased/demeaning language: included solo en Maximum.

**Consideraciones para YouTube Instant Deals** ([3032915](https://support.google.com/displayvideo/answer/3032915)):

- **Advertiser-level brand suitability changes** impactan **inmediatamente** el serving de existing PG y PNG YouTube instant deal LIs.
- **Exception**: YouTube share of voice (SOV) line items.
- **Changes resulting en more restrictive serving** pueden llevar a **underdelivery** → reforecast LIs después de hacer advertiser-level changes.

**YouTube Sponsorships (Share of Voice)**:

- Cuando book YouTube Sponsorships vía PG instant deals, **most advertiser-level suitability exclusions son automáticamente bypassed**.
- Razón: sponsorships target specific content/creators, broad account-level exclusions are often redundant y pueden limitar SOV goal achievement.
- **Auto-adjustment rule**:
  - If advertiser level is "Limited" → Content categories auto-adjust to "Moderate".
  - If advertiser level is "Moderate" or "Maximum" → settings remain in effect.

**Q2 2026 deprecation** ([17006423](https://support.google.com/displayvideo/answer/17006423)):

> **Digital Content Labels & Sensitive Categories (Deprecation)**:
> - Legacy Digital content labels deprecated (except "Content not yet rated").
> - Sensitive category exclusions deprecated for display, video, Connected TV, and audio line items.
> - **Replaced by**: Advanced brand safety controls (inventory Modes and content themes).
> - **Action required**: Transition brand suitability workflows to new controls to prevent unrestricted serving.

> **Categories Exclusions (Deprecation)**:
> - Legacy category exclusions (e.g., News and Politics) deprecated.
> - **Replaced by**: Advertiser-level content themes.
> - **Action required**: Map current exclusions to new Content themes and contextual solutions before launch.

**Context (Q2 2026 announcements relacionados)**:

- **Aug 12, 2026**: Creative rotation settings deprecated (Display + Video LIs). Creative selection auto-matches LI's bidding goal. LIs migrated to "aligned rotation" (ver [kb-04-demand-gen-vs-vac-diferencias](../04-youtube-ctv-audio-dooh/kb-04-demand-gen-vs-vac-diferencias)).
- **Jun 15, 2026**: Audience Expansion replaced by Lookalike (YouTube Video reach + Video view). Manual migration required (ver [kb-03-audience-expansion-lookalike-jun-2026](../03-audiencias-targeting/kb-03-audience-expansion-lookalike-jun-2026)).

**Patrón**: Q2 2026 está lleno de **deprecations con cutover dates concretos**, todos requiriendo acción del advertiser.

## Cross-reference con Other Content Type controls

**Content theme exclusions**:
- Prevent ads de showing en videos, websites, o apps related a specific themes.
- Themes granulares: religion, politics, mature video games, sensitive news, health, etc.
- More nuanced que legacy category exclusions (e.g., "exclude news about politics" sin excluir todo el news).
- Accedido via "Brand suitability settings" en advertiser level.
- Reference: [Content theme exclusions for YouTube & Google Video Partners](https://support.google.com/displayvideo/answer/15909497) (anuncio Feb 3, 2025).

## Gotchas

- **"Brand safe" no implica "brand suitable"**: una pieza de content puede pasar brand safety filters pero aún así ser inappropriate para una marca específica. Suitability es por advertiser.
- **Q2 2026 deprecation es hard**: digital content labels y sensitive categories se apagan. Si tu workflow depende de esas categories, **migra antes del cutover** o perderás control de brand suitability.
- **Content themes son more granular que categories**: "exclude News" → "exclude News about Politics" o "exclude News about Crime" (mucho más preciso).
- **"Action required" del Q2 2026 announcement es explícito**: "to prevent unrestricted serving". Sin migración, el LI sirve **sin filtros de brand suitability** — máxima exposición.
- **Advertiser-level changes impact existing LIs immediately**: si haces un change restrictivo en advertiser level, los LIs existentes (incluyendo PG instant deals) experimentan underdelivery **sin warning**. Validar primero en test advertiser o LIs.
- **YouTube Sponsorships auto-bypass suitability**: si tu advertiser es "Moderate" y book un Sponsorship, el sponsorship se ajusta automáticamente. Útil para evitar underdelivery, pero requiere entender la mecánica.
- **Brand suitability vs target audience**: suitability es filter (negative), target audience es inclusion (positive). Confundirlos genera 0 impressions o reach muy limitado.
- **"Maximum" no es "no filter"**: incluso Maximum excluye el contenido más harmful (DSA-required, illegal content). Para truly unrestricted serving, hay que usar inventory modes (legacy "Open auction all").
- **Categorías legacy tienen "nombres familiares"** (News, Politics) — los content themes usan terminología más abstracta. Migración requiere releer y re-mapear.
- **CTV y Audio LIs también affected** por la Q2 2026 deprecation: el scope no es solo Display/Video, incluye CTV y audio.
- **El Q2 2026 announcement no da fecha exacta** para el cutover de content labels/categories. Estimated timing es "Q2 2026" sin día específico. **Asumir a partir de April 2026** y validar con TAM/AM.
- **Brand suitability settings pueden ser overriden en LI level** (advertiser settings = default, LI puede override). Si tienes LIs con override que dependan de legacy categories, tienes que migrar el override también.

## Para ampliar

- [Brand suitability](https://support.google.com/displayvideo/answer/3032915) — fuente canónica con tablas detalladas.
- [Q2 2026 updates](https://support.google.com/displayvideo/answer/17006423) — deprecation announcement.
- [Brand suitability experience updates](https://support.google.com/displayvideo/answer/15968266) — early announcement de la deprecation.
- [Content theme exclusions for YouTube & GVP](https://support.google.com/displayvideo/answer/15909497) — Feb 3, 2025 announcement.
- [Content targeting topic](https://support.google.com/displayvideo/topic/2726034?hl=en&ref_topic=2949129) — overview.
