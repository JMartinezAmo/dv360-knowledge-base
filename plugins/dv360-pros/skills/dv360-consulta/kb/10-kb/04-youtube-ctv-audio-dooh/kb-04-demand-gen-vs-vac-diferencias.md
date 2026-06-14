---
id: kb-04-demand-gen-vs-vac-diferencias
area: 04-youtube-ctv-audio-dooh
title: "Demand Gen vs YouTube video action: diferencias operativas (inventario, formatos, audiencia, bidding, frequency)"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16062960
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16033902
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16030445
    type: oficial
related: [kb-04-vac-deprecacion-demand-gen, kb-07-demand-gen-ga]
tags: [demand_gen, video_action, vac, inventario, formatos, audiencia, bidding, frequency_caps, comparison]
---

# Demand Gen vs YouTube video action: diferencias operativas (inventario, formatos, audiencia, bidding, frequency)

**TL;DR** — A fecha 2026-06-12, Demand Gen es el LI type que sustituye a YouTube video action. Las diferencias operativas principales son: **(1) Inventario ampliado** (Demand Gen añade Discover, Gmail, Shorts image, GDN image); **(2) Formatos ampliados** (in-feed image, Shorts image, carousel, product-only); **(3) Lookalike audiences** solo en Demand Gen; **(4) Maximize clicks** bidding solo en Demand Gen; **(5) Ad format reporting** solo en Demand Gen. **Pérdidas**: line item-level frequency caps (Demand Gen solo tiene IO/campaign/ad-group), Lead form ads (beta), Affiliate location assets (beta).

## Contexto

La tabla de diferencias del [announcement 16062960](https://support.google.com/displayvideo/answer/16062960) es el recurso canónico. Esta nota la destila y la cruza con los cambios posteriores (Q1 2026 announcement, Q2 2026) que afectan Demand Gen, para tener una visión operativa completa.

## Detalle

**Inventario** ([16062960](https://support.google.com/displayvideo/answer/16062960)):

| Superficie | Demand Gen | YouTube video action |
|------------|------------|----------------------|
| YouTube | ✅ | ✅ |
| YouTube Shorts | ✅ | ✅ |
| Discover | ✅ | ❌ |
| Gmail | ✅ | ❌ |
| Google Display Network (video) | ✅ | ✅ (Google Video Partners) |
| Google Display Network (image) | ✅ (from Apr 2025) | ❌ |
| Mid-lower funnel | ✅ | (YouTube only) |
| Devices: Mobile/Desktop/Tablet/CTV | ✅ | YouTube supports |

**Ad formats** ([16062960](https://support.google.com/displayvideo/answer/16062960)):

| Formato | Demand Gen | YouTube video action |
|---------|------------|----------------------|
| In-stream video | ✅ | ✅ |
| In-feed video | ✅ | ✅ |
| Shorts video | ✅ | ✅ |
| In-feed image | ✅ | ❌ |
| Shorts image | ✅ | ❌ |
| Carousel ads | ✅ | ❌ |
| Product-only ads | ✅ | ❌ |

**Audiencia**:

- Demand Gen añade: **Lookalike audiences** (nuevo en 2025).
- Common to both: custom lists, first-party audiences, Google audiences, demographics, optimized targeting, combined audiences.

**Bidding** ([16062960](https://support.google.com/displayvideo/answer/16062960)):

- Demand Gen: Maximize conversions, Target CPA, Maximize conversion value, Target ROAS, **Maximize clicks (nuevo)**.
- VAC: Maximize conversions, Target CPA, Maximize conversion value, Target ROAS.

**Measurement** (mismo para ambos): DDA, Conversion Lift, Brand Lift, Search Lift, third-party.

**UI / Workflow / Reporting**:

- Demand Gen: **Ad format reporting** (segmentado por In-Feed, Skippable in-stream, Shorts); location y language settings at **ad-group level**; IO y campaign-level frequency caps (aplican a todo el inventario, **incluyendo YouTube in-feed video ads**).
- VAC: Line item-level frequency caps (no en Demand Gen); IO y campaign-level frequency caps **no aplican a YouTube in-feed video ads**.

**Extensions**:

- Common: Product feeds, Call to action, Sitelinks.
- Solo VAC: Lead form ads (beta), Affiliate location assets (beta).

**Inventory source controls (Mar 17, 2025 — [16030445](https://support.google.com/displayvideo/answer/16030445))**:

- Granular controls introducidos en ad group level: skippable in-stream, in-feed, Shorts, Gmail, Discover, GDN.
- Targeting moved LI level → ad group level.
- Auto-migration: existing "video partners" LI level settings auto-aplicados a todos los ad groups.
- SDF v8.1 (released ahead) supports ad group level settings.

**GDN image expansion (Apr 2025 — [16033902](https://support.google.com/displayvideo/answer/16033902))**:

- March: Google Video Partners renamed → Google Display Network.
- April: all Demand Gen campaigns opted-in to GDN with image assets auto-serving en GDN.
- No action needed si LI está opted into Google Video Partners y tiene image ads.

## Gotchas

- **Frequency caps no son equivalentes**: migrar un VAC LI con LI-level frequency cap a Demand Gen obliga a subir el cap a campaign/IO/ad-group level. Esto puede **incrementar la frecuencia efectiva** si la lógica original era restrictiva por LI.
- **Audience Expansion replaced by Lookalike (Jun 15, 2026)**: cualquier migrated LI que usaba Audience Expansion debe manualmente aplicar Lookalike. No hay auto-migration.
- **"In-feed image" y "Shorts image" son formatos distintos** del video del mismo nombre. Algunos advertisers esperan que el reporting agregue; no lo hace. Ad format reporting los separa.
- **GDN image inventory en Demand Gen es opt-in por ad group**: si el LI original estaba opted-in a Google Video Partners (legacy), la migración automática lo pone en GDN, pero revisar configs manualmente es buena práctica.
- **La nueva dimensión YouTube "Inventory Source"** (Mar 17, 2025) reemplaza el "Mixed" value: ahora se segmenta entre YouTube, Discover, Gmail, y GDN. Reportes históricos que esperan "Mixed" devolverán vacío post-cambio.

## Para ampliar

- [Anuncio YouTube video action → Demand Gen](https://support.google.com/displayvideo/answer/16062960) — tabla comparativa canónica.
- [GDN integration with Demand Gen](https://support.google.com/displayvideo/answer/16033902) — GDN expansion.
- [March 3 2025 edition](https://support.google.com/displayvideo/answer/16030445) — inventory source controls Mar 17, 2025.
- [Q1 2026 announcement](https://support.google.com/displayvideo/answer/16923375) — cambios adicionales Demand Gen.
