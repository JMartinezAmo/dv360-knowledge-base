---
id: kb-04-youtube-pause-ads-instant-deals
area: 04-youtube-ctv-audio-dooh
title: "YouTube Pause Ads en DV360: requisitos, formatos, comportamiento, disponible vía Instant Deals desde Feb 2025"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/15909497
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16204771
    type: oficial
  - url: https://support.google.com/displayvideo/answer/10273315
    type: oficial
related: [kb-02-youtube-instant-deals-pg-vs-nonguaranteed, kb-04-youtube-tv-instant-reserve-vs-rtb, kb-04-ctv-insertion-order-setup]
tags: [pause_ads, instant_deals, ctv_audience, premium_display, non_disruptive, cpm, masthead, feb_2025, pixel_size, static_image]
---

# YouTube Pause Ads en DV360: requisitos, formatos, comportamiento, disponible vía Instant Deals desde Feb 2025

**TL;DR** — **YouTube Pause Ads** ([15909497](https://support.google.com/displayvideo/answer/15909497), [16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)) son **static image ads** que aparecen **10 segundos después** de que el viewer pause un video. Permanecen visibles hasta que el viewer resume, interactúa, o dismiss el ad. **Disponibles para YouTube Instant Deals customers** (PG y PNG). Premium display ads para CTV audiences en unique non-disruptive way.

## Contexto

Pause Ads son un formato único de YouTube que captura attention cuando el viewer está engaged (decidieron pausar para, e.g., buscar algo, hablar, o atender otra cosa). Es "premium display" porque el viewer está prestando atención al pause screen — alta visibilidad. No es skippable, no es interrumpible: aparece después de 10s de pause.

## Detalle

**Comportamiento** ([16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)):

> "Pause ads are static image ads that appear 10 seconds after the viewer pauses a video. A Pause ad is shown alongside the pause screen and remains on screen until the viewer resumes watching or if the viewer interacts with or dismisses the ad."

**Timing**:
- Aparece **10 segundos después** de que el viewer pause el video.
- Se muestra **alongside the pause screen** (no reemplaza, coexiste).
- Permanece visible hasta que:
  - El viewer **resume** watching (desaparece al continuar).
  - El viewer **interactúa** con el ad (click, hover, etc.).
  - El viewer **dismiss** el ad explícitamente.

**Tipo de creative**:
- **Static image ads**. No video. No HTML5 rich media. No animated GIFs.
- (Limitaciones de formato en el spec; verificar el spec actual al diseñar creative.)

**Disponibilidad**:
- **Solo YouTube Instant Deals customers** (PG y PNG) ([15909497](https://support.google.com/displayvideo/answer/15909497)).
- Lanzado como "coming soon" en [Coming soon: February 3, 2025 edition](https://support.google.com/displayvideo/answer/15909497).
- Compatible con YouTube & partners + Google TV inventory en ambos tipos de instant deal.

**CTAs y click-through**:
- Pause ads pueden incluir CTA que llevan al viewer a una landing page.
- El formato del CTA es similar a Masthead: depende de la configuration del deal (CTA + URL + optionally Google TV App ID + Deeplink).
- Para specifics de click-through behavior, ver [kb-02-youtube-instant-deals-pg-vs-nonguaranteed](../02-inventory-deals/kb-02-youtube-instant-deals-pg-vs-nonguaranteed).

**Setup**:
- Crear YouTube Instant Deal (PG o PNG) en Marketplace.
- Configurar Pause Ads como uno de los formats del deal.
- Submit creative (static image) para approval.
- Lead time: **2 business days mínimo** para creative approval.
- Pause Ads son **static image** — no se requiere YouTube video source (a diferencia de in-stream ads).

**Comparación con otros YouTube formats**:

| Format | Tipo | Skippable | Aparece en | Use case |
|--------|------|-----------|------------|----------|
| **In-stream skippable** | Video | Sí (después de 5s) | Pre-roll, mid-roll | Awareness + consideration |
| **In-stream bumper** | Video | No (6s) | Pre-roll | Reach, brand-building |
| **In-stream non-skippable** | Video | No (15-60s) | Pre-roll | Awareness premium |
| **Masthead** | Display | No | Home feed YouTube/Google TV | High-impact awareness |
| **Shorts ads** | Video | N/A | Shorts feed | Reach, awareness mobile |
| **Pause ads** | **Static image** | N/A (skip = dismiss) | **Alongside pause screen** | High-attention CTV moments |

**Ventajas operativas**:
- **No disruptive**: el viewer pausó voluntariamente, no es interrupción.
- **High visibility**: el pause screen está en foco del viewer.
- **Long dwell time**: si el viewer está pausado varios minutos (buscar, atender otra cosa), el Pause Ad está visible todo el tiempo.
- **CTVs premium**: en CTV, el viewer está en sofá, no en mobile — más engagement.

**Limitaciones operativas**:
- **Solo Instant Deals**: no disponible en YouTube & partners LI regular (RTB).
- **Solo static image**: no video, no animation. Limita la creatividad.
- **Low fill si el viewer resume rápido**: si el viewer pausa brevemente y resume, el Pause Ad no aparece (10s threshold).
- **Formato menos conocido**: brands pueden no saber cómo diseñar creative efectivo.

## Gotchas

- **"Static image"** es restrictivo: si tu brand tiene video assets para Pause Ads, no aplican. Necesitas diseño específico para static image.
- **El 10-second delay puede reducir fill**: si el viewer pause → 5s → resume, no aparece. Impressions son menos predecibles que in-stream.
- **No confundir con In-stream non-skippable**: Pause Ads son display, In-stream son video. Reporting dimensiones son distintas.
- **Masthead con Pause Ad**: ambos pueden coexistir en el mismo deal, pero son formats separados con setup separado.
- **Lead time 2 business days**: idéntico a otros YouTube instant deal formats.
- **No confundir Pause Ads (Instant Deal) con Bumpers (in-stream)**: aunque ambos son "non-skippable", Bumpers son video in-stream pre-roll (6s), Pause Ads son static image en pause screen.
- **CTAs en Pause Ads siguen la mecánica de Masthead click-through**: si necesitas un CTA complejo, requiere setup específico del deal.
- **Reporting de Pause Ads** es limitado: el "Ad format reporting" en Demand Gen (post Mar 2025) segmenta por ad format, pero Pause Ads como separate dimension es post-YouTube instant deals context.

## Para ampliar

- [Coming soon: February 3, 2025 edition](https://support.google.com/displayvideo/answer/15909497) — Pause Ads launch announcement.
- [YouTube Programmatic Non-Guaranteed instant deals](https://support.google.com/displayvideo/answer/16204771) — contexto Instant Deals PNG.
- [YouTube Programmatic Guaranteed via instant deals](https://support.google.com/displayvideo/answer/10273315) — contexto Instant Deals PG.
- [YouTube & partners ad formats](https://support.google.com/displayvideo/answer/6274216) — overview de todos los formats YouTube.
- [Masthead click-through behavior](../02-inventory-deals/kb-02-youtube-instant-deals-pg-vs-nonguaranteed) — mecánica de CTA compartida con Pause Ads.
