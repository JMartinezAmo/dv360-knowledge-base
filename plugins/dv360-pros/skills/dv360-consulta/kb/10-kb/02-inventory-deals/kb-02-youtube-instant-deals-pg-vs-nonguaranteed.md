---
id: kb-02-youtube-instant-deals-pg-vs-nonguaranteed
area: 02-inventory-deals
title: "YouTube Instant Deals: PG (guaranteed) vs Non-Guaranteed — pricing, targeting, creative, lead times"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/10273315
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16204771
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16030445
    type: oficial
related: [kb-02-pmp-vs-pg-vs-preferred-deals, kb-02-deals-troubleshooting-no-delivery, kb-04-vac-deprecacion-demand-gen]
tags: [youtube, instant_deal, programmatic_guaranteed, pg, nonguaranteed, masthead, pause_ads, ctv, youTube_tv, short, gd_v1, lift_study, market_reserve]
---

# YouTube Instant Deals: PG (guaranteed) vs Non-Guaranteed — pricing, targeting, creative, lead times

**TL;DR** — YouTube tiene dos flavors de "instant deals" (compra sin RFP): **Programmatic Guaranteed (PG) instant deals** ([10273315](https://support.google.com/displayvideo/answer/10273315)) con **inventory reservado, fixed CPM, delivery garantizado**; y **Programmatic Non-Guaranteed (PNG) instant deals** ([16204771](https://support.google.com/displayvideo/answer/16204771)) con **inventory NO reservado, bid al floor CPM, delivery no garantizado**. Ambos sirven YouTube (incl. YouTube TV & Shorts) y Google TV; PG también incluye Video partners en GDN. **Lead time mínimo: 2 días laborables** para creative approval. El proceso es "minutes" para crear el deal via Marketplace.

## Contexto

Los Instant Deals son la vía rápida para comprar inventario premium de YouTube sin pasar por la negociación manual de PG (que tarda días/semanas). En 2025-2026 han ganado tracción como alternativa para campañas que necesitan premium YouTube reach sin la fricción contractual. Importante para campañas de CTV/YouTube orientadas a awareness con flight corto.

## Detalle

**Comparativa PG vs PNG instant deals** ([10273315](https://support.google.com/displayvideo/answer/10273315), [16204771](https://support.google.com/displayvideo/answer/16204771)):

| Feature | Non-Guaranteed Instant Deal | Guaranteed Instant Deal |
|---------|------------------------------|--------------------------|
| **Inventory** | YouTube (TV, Shorts), Google TV | YouTube (TV, Shorts), Google TV, **Video partners on GDN** |
| **Ad formats** | In-stream (skippable, bumper, non-skip ≤60s), Masthead, Shorts, Pause ads | Mismos formatos |
| **Pricing** | Bid a **fixed CPM, at or above floor CPM** | **Fixed CPM** |
| **CPM calculation** | Instant rate, agreed rate, o market rate (incl. VIP perks) | Igual |
| **Commitment** | **Delivery not guaranteed** (inventory not reserved) | **Delivery guaranteed** (inventory reserved; subject to cancellation policy & auto-expiration) |
| **Targeting** | Core + **Advanced** + Customer Match + Proximity radius | **Core only** (no Customer Match, no proximity, no first-position) |
| **Time to finalize** | Minutes | Minutes |
| **Lift study enablement** | Sí (editable post-deal) | Sí (editable post-deal, con requote) |

**Core targeting (ambos deal types)**:
- Basic regional geography (countries).
- Language.
- Device.
- Day & time.
- Category exclusions.
- Placements.
- Google audiences (Affinity).
- Demographics (Age & gender).
- First position.

**Advanced targeting — solo Non-Guaranteed**:
- Full regional geography (cities, zip codes, etc.).
- Device operating system, model, carriers/Wi-Fi.
- Category inclusions & keyword exclusions.
- Google audiences (In-market, Affinity exclusions & Custom Affinity).
- Demographics (Household income & parental status).
- **Proximity radius geography**.
- **First-party audiences via Customer Match**.

**Setup process (ambos tipos)**:

1. **Get a quote en Marketplace**:
   - Configurar deal settings (advertiser, campaign, IO, flight dates, budget, format).
   - Click **"Get floor CPM"** (PNG) o aceptar el CPM (PG).
   - Review flight dates, budget, CPM.
   - Click **Refresh** al editar para ver quote actualizado.
2. **Confirmar el deal** en Marketplace.
3. El deal aparece en **Inventory > My Inventory**.
4. **Line item auto-creado** con el mismo nombre que el deal, en el advertiser/campaign/IO seleccionado.
5. **YouTube instant deals se agrupan con otros YouTube & partners LIs**.

**Lead time crítico** ([16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)):
- **Mínimo 2 business days** para creative approval.
- Si no se cumple, el LI puede no launchar a tiempo.

**Creative setup** ([16204771](https://support.google.com/displayvideo/answer/16204771), [10273315](https://support.google.com/displayvideo/answer/10273315)):

- **In-stream ads**: elegir source para el creative — YouTube video **OR** Display & Video 360 creatives. **Todos los creatives del deal deben ser de la misma source**.
- **Third-party tracking**: contactar account manager (no es self-service).
- **Masthead ads — click-through behavior** (tabla con 4 variantes según config de CTA / Google TV App ID / Deeplink):
  - Sin CTA + sin Google TV: "Watch now" → opens video on YouTube app.
  - Con CTA + sin Google TV: Specified CTA + final landing URL (mobile/desktop) + QR code (Google TV).
  - Con CTA + Google TV App ID: opens Google TV app.
  - Con CTA + Google TV Deeplink: opens deeplinked section en Google TV app.
- **Pause ads**: static image ads 10 segundos después de que el viewer pause el video. Visible hasta que el viewer resume, interactúa, o dismiss.

**Policy restrictions** ([10273315](https://support.google.com/displayvideo/answer/10273315)):
- Critical para deal accuracy: seleccionar policy restrictions basadas en [restricted products policies](https://support.google.com/displayvideo/answer/6027406).
- **Masthead ads tienen content requirements específicos** ([content requirements](https://support.google.com/adspolicy/answer/10249050#105)).
- **Algunos restricted products requieren certification**.
- **Sin esta info, el quote puede ser inexacto y el deal no servirá**.

**Pacing — guaranteed** ([10273315](https://support.google.com/displayvideo/answer/10273315)):
> "The primary goal of guaranteed instant deal line items is to spend the budget by the end of the flight. Pacing is subject to fluctuations and not guaranteed to be even throughout the flight."

Pacing no es uniforme, está sujeto a fluctuations. El goal es **gastar el budget al final del flight**, no evenly.

**Managing deals**:

*Edit* (ambos tipos):
- **Editable**: budget, flight dates, start/end times, targeting, lift study enablement.
- **Cambios en deal terms pueden alterar el quoted CPM** → requiere re-acceptance.
- **No editable**: advertiser, campaign, ad format, budget amount, pacing settings. Estos requieren crear un nuevo deal.
- Lift study: se puede enable (requiere requote), pero **no se puede disable si el IO está actualmente en un lift study**.

*Pause*:
- **Line item NO se puede pausar** después de deal creation (en ambos tipos).
- Se puede pausar **ads dentro del LI**.
- **Long paused durations pueden causar under-delivery**.

*Cancel / Archive*:
- Subject to [cancellation policy](https://support.google.com/adspolicy/answer/9797545).
- **Holds no están sujetas a cancellation policy**.
- Archive preserva inventory source, IO, LI, y reporting data.

**Hold mechanics** ([10273315](https://support.google.com/displayvideo/answer/10273315)):
- Auto-expire si no se acepta dentro del stated window.
- Accept hold → deal se finaliza.

**YouTube Pause Ads (specifics)** ([announcement Feb 2025](https://support.google.com/displayvideo/answer/15909497)):
- Disponible para YouTube Instant deals customers.
- Premium display ads al pausar video.
- CTV audience en unique non-disruptive way.

**Connection con YouTube video action deprecation** ([kb-04-vac-deprecacion-demand-gen](../04-youtube-ctv-audio-dooh/kb-04-vac-deprecacion-demand-gen)):
- Los Instant Deals no son VAC. Son deals directos de YouTube inventory.
- **Coexisten** con Demand Gen (que se sirve en Discover, Gmail, YouTube, Shorts, GDN).
- Instant deals son **YouTube-puro** (más GDN video partners para PG).

## Gotchas

- **PG targeting restrictions son reales**: si necesitas Customer Match o proximity radius, **PG instant deal no funciona**, necesitas PNG. La inversa también: si necesitas delivery garantizado, PNG no lo da.
- **Lift study no se puede disable**: si habilitas lift study para un deal, **estás casado** con él hasta el final del study. Decisión premeditada.
- **No pause LI = solo pausar ads**: si necesitas pausar todo el delivery, hay que pausar creative por creative. En PG deals, esto puede causar under-delivery y violation del contract.
- **Masthead pause en Google TV requiere CTA + App ID + Deeplink** para comportamiento completo. Sin Deeplink, el comportamiento por defecto es abrir YouTube app, no la app de Google TV directamente.
- **Floor CPM recalculado en cada edit**: cambiar budget / flight dates / targeting **recalcula el floor**. Si ya tienes el deal firmado con un CPM específico, los edits pueden invalidarlo.
- **2 business days lead time es el mínimo, no el típico**: en publishers con creative review más estricto, puede tomar 4-5 días. Planear en consecuencia.
- **Policy restrictions son bloqueantes**: si la sección está vacía, el quote es inexacto. Esto es un foot-gun común — el deal se crea, pero al activarse no sirve por policy issues.
- **Auto-expiration de holds**: si tienes un hold activo y no lo aceptas a tiempo, **se pierde**. No hay extensión automática.
- **PG YouTube usa one-way frequency counter** (conecta con [kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)): las impressions de un YouTube instant deal cuentan hacia el cap de campaign / IO / otros LIs YouTube & partners.
- **PAUSE ads son "static image"**: no video, no HTML5 rich media. Si necesitas un creative más complejo, no aplica este formato.
- **YouTube TV inventory** está disponible en ambos tipos, pero **Google TV inventory** también. Son diferentes — no confundir.

## Para ampliar

- [YouTube Programmatic Guaranteed via instant deals](https://support.google.com/displayvideo/answer/10273315) — fuente canónica PG instant deals.
- [YouTube Programmatic Non-Guaranteed instant deals](https://support.google.com/displayvideo/answer/16204771) — fuente canónica PNG instant deals.
- [Coming soon: February 3, 2025 edition](https://support.google.com/displayvideo/answer/15909497) — YouTube Pause Ads announcement.
- [Programmatic Guaranteed deals](https://support.google.com/displayvideo/answer/7067656) — PG general (no YouTube-specific) con flujo de RFP.
- [Restricted products policies](https://support.google.com/displayvideo/answer/6027406) — base de policy restrictions.
- [Cancellation policy](https://support.google.com/adspolicy/answer/9797545) — para archive/cancel de PG deals.
