---
id: kb-04-youtube-tv-instant-reserve-vs-rtb
area: 04-youtube-ctv-audio-dooh
title: "YouTube TV inventory: Instant Reserve (PG) vs YouTube Select vs RTB estándar — frecuencia, control, formato"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/10273315
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16204771
    type: oficial
  - url: https://support.google.com/displayvideo/answer/14992844
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15464409
    type: oficial
related: [kb-04-ctv-insertion-order-setup, kb-02-youtube-instant-deals-pg-vs-nonguaranteed, kb-04-youtube-pause-ads-instant-deals]
tags: [youtube_tv, instant_reserve, youTube_select, rtb, programmatic_guaranteed, pg, nonguaranteed, masthead, non_skippable, q1_cta_overlay, cross_device_conversions]
---

# YouTube TV inventory: Instant Reserve (PG) vs YouTube Select vs RTB estándar — frecuencia, control, formato

**TL;DR** — YouTube TV inventory (US only) se puede comprar por **3 vías**: **(1) RTB estándar** vía YouTube & partners LIs (no reserva, optimizado por automated bid); **(2) YouTube Select** (premium lineups targetable vía Instant Reserve); **(3) Instant Reserve / PG instant deals** (fixed CPM + reserved, [kb-02-youtube-instant-deals-pg-vs-nonguaranteed](../02-inventory-deals/kb-02-youtube-instant-deals-pg-vs-nonguaranteed)). YouTube Select lineups pueden targetar sin requerir lineup targeting ([15464409](https://support.google.com/displayvideo/answer/15464409)). 30/60-sec non-skippable y CTV QR code CTA overlays son features específicas de Instant Reserve.

## Contexto

YouTube TV (US only, premium live TV + on-demand) es inventory premium con control de frecuencia estricto. Comprarlo requiere entender las 3 vías y sus trade-offs. Confundirlas genera: o underspend (si overcompras PG) o subdeliver (si subcompras Instant Reserve cuando necesitas reach garantizado).

## Detalle

**Las 3 vías para YouTube TV** ([16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)):

**1. RTB estándar (YouTube & partners LIs)**:
- Compra inventory via auction en real-time.
- **No reserved**: el LI puja en cada auction; no garantiza delivery.
- Compatible con automated bidding (Maximize conversions, tCPA, etc.).
- Permite full targeting (Customer Match, Proximity, etc.).
- Setup: [Initial setup for YouTube & partners and Demand Gen](https://support.google.com/displayvideo/answer/6274611).
- Frecuencia: sujeto a campaign / IO / LI frequency caps ([kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)).

**2. YouTube Select**:
- Premium lineups de YouTube content (top creators, top categories).
- **Anteriormente requería lineup targeting** explícito (e.g., "YouTube Select > Sports").
- **Desde Sep 2024**: YouTube Select lineups pueden targetar **sin requerir YouTube Select lineup targeting** ([15464409](https://support.google.com/displayvideo/answer/15464409)). Habilita el format para booking en wider variety de inventory.
- Se compra vía Instant Reserve (PG) en la mayoría de casos.

**3. Instant Reserve (PG instant deals)** ([10273315](https://support.google.com/displayvideo/answer/10273315)):
- Fixed CPM + reserved inventory.
- Core targeting only (no Customer Match, no proximity, no first-position).
- Setup via Marketplace con "Get floor CPM".
- Lead time: 2 business days mínimo para creative approval.
- **Pacing goal**: gastar el budget al final del flight (no even).

**Specifics de YouTube TV en PG/PNG instant deals** ([16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)):

- **Inventory incluye YouTube TV** en ambos tipos (PG y PNG) instant deals.
- **60-second non-skippable ads en YouTube TV**: US only, available para todos los customers targeting YouTube Select buys through Instant Reserve.
- **30-second non-skippable ads**: show on YouTube TV o connected TV devices.
- **CTV QR code CTA overlays para Instant Reserve deals**: viewers pueden scan el QR code con mobile device para abrir click-through URL. Available para non-skippable YouTube ads en CTV devices.

**Non-skippable 30/60-sec + CTV QR** ([14992844](https://support.google.com/displayvideo/answer/14992844)):

- **30-sec non-skippable**: shows on YouTube TV o connected TV devices.
- **60-sec non-skippable**: shows on YouTube TV (US only).
- **CTV QR code CTA overlays**: feature para Instant Reserve customers. Viewers scanean el QR code con mobile device durante el non-skippable ad en CTV.
- **Use case típico**: lead generation / app downloads / landing page visits que requieren "second-screen" interaction.

**Bidding with cross-device conversions on Connected TV campaigns (US only)** ([14992844](https://support.google.com/displayvideo/answer/14992844)):

- Al crear CTV campaigns, los users pueden usar **automated bidding at both IO y LI level** para **maximize the number of cross-device conversions** (US only).
- Use case: usuario ve CTV ad → no convierte immediately → user después convierte en mobile o desktop → atribución cross-device.
- Optimization strategy: maximize cross-device conversions vs maximize viewable impressions.
- Geography: US only (limitada data en otros geos).

**Pacing específico de YouTube TV inventory**:

- **Instant Reserve (PG)**: pacing goal = gastar el budget al end of flight. **Pacing fluctuates** (no even). El publisher (YouTube) controla el pacing — el buyer no puede acelerarlo.
- **RTB YouTube & partners LIs**: pacing configurable (Flight ASAP, Even, Ahead; [kb-01-pacing-asap-even-flight](../01-estructura-campana/kb-01-pacing-asap-even-flight)).
- **Frecuencia**: en PG, las impressions cuentan hacia el cap de campaign / IO / otros LIs YouTube & partners (one-way counter, [kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)).

**Lead times y creative approval**:

- **Mínimo 2 business days** para creative approval (ambos tipos de instant deal).
- En la práctica, 4-5 días para publishers con review estricto. Planear en consecuencia.
- Policy restrictions: críticas para deal accuracy ([10273315](https://support.google.com/displayvideo/answer/10273315)).

**Masthead en YouTube TV** ([16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)):

- Disponible en YouTube y Google TV.
- Click-through behavior: 4 variantes según CTA + Google TV App ID + Deeplink config (ver [kb-02-youtube-instant-deals-pg-vs-nonguaranteed](../02-inventory-deals/kb-02-youtube-instant-deals-pg-vs-nonguaranteed)).
- **Sin CTA + sin Google TV App ID**: "Watch now" → opens YouTube app.
- Con CTA + sin App ID: Specified CTA + landing URL (mobile/desktop) + QR code (Google TV).
- Con CTA + App ID: opens Google TV app.
- Con CTA + App ID + Deeplink: opens deeplinked Google TV section.

## Gotchas

- **"YouTube TV" ≠ "TV viewing on YouTube"**: YouTube TV es el producto de live TV + on-demand ($/mes suscripción). YouTube (gratis) también se ve en TVs pero es otro inventory. Confundirlos genera targeting mal.
- **YouTube Select sin lineup targeting** (Sep 2024) es un cambio reciente: si tienes workflows viejos que asumían "YouTube Select requiere lineup", **ya no es así**. El UI puede mostrar selectores adicionales que antes no.
- **60-sec non-skippable es US only**: si operas fuera de US, esta opción no aparece.
- **Instant Reserve LI no se puede pausar** ([kb-02-youtube-instant-deals-pg-vs-nonguaranteed](../02-inventory-deals/kb-02-youtube-instant-deals-pg-vs-nonguaranteed)): pausar ads dentro del LI es la única forma de pausar delivery. Long pauses → under-delivery.
- **Masthead "Watch now" default** en ausencia de CTA: si quieres un CTA específico (ej., "Shop now", "Learn more"), **debes configurarlo en deal creation**. Si no, el "Watch now" se muestra.
- **Frecuencia caps cross-LI YouTube**: si tienes 2 LIs YouTube (uno RTB, otro Instant Reserve) en el mismo campaign, comparten el cap. **El LI con cap más restrictivo marca el límite total**.
- **"Automated bidding to cross-device conversions"** es US only: en otros geos, el bid strategy "Maximize conversions" optimiza para conversions en el mismo device.
- **PG con Core targeting only**: si necesitas Customer Match o proximity, **PNG instant deal es la única opción** con esos signals.
- **2 business days lead time = mínimo, no típico**: 4-5 días es más realista para publishers con review.
- **YouTube TV inventory es caro**: 30/60-sec non-skippable tienen CPMs significativamente más altos que standard YouTube. Validar economics antes de commit.
- **No todos los publishers de YouTube Select son Instant Reserve-compatible**: si necesitas una lineup específica, verificar disponibilidad.

## Para ampliar

- [YouTube Programmatic Non-Guaranteed instant deals](https://support.google.com/displayvideo/answer/16204771) — PNG con targeting avanzado.
- [YouTube Programmatic Guaranteed via instant deals](https://support.google.com/displayvideo/answer/10273315) — PG con Core targeting only.
- [Coming soon: May 28, 2024 edition](https://support.google.com/displayvideo/answer/14992844) — 30/60-sec non-skippable + CTV QR code CTA.
- [Coming soon: September 23, 2024 edition](https://support.google.com/displayvideo/answer/15464409) — YouTube Select sin lineup targeting.
- [Initial setup for YouTube & partners and Demand Gen LIs](https://support.google.com/displayvideo/answer/6274611) — base RTB.
