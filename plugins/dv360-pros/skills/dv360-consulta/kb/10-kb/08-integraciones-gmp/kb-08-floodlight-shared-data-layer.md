---
id: kb-08-floodlight-shared-data-layer
area: 08-integraciones-gmp
title: "Floodlight: shared data layer para CM360 + DV360 + SA360 — Google tag, Enhanced conversions, Custom Variables, lookback"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/3027419
    type: oficial
  - url: https://support.google.com/displayvideo/answer/7562276
    type: oficial
related: [kb-08-cm360-link-dv360-advertiser, kb-08-sa360-integration-dv360, kb-03-customer-match-setup-limites, kb-05-custom-bidding-rules-scripts-overview]
tags: [floodlight, gtag, google_tag, conversion_tracking, enhanced_conversions, custom_floodlight_variables, offline_conversions, lookback_window, sa360, cm360, shared_data_layer, sha256, attribution]
---

# Floodlight: shared data layer para CM360 + DV360 + SA360 — Google tag, Enhanced conversions, Custom Variables, lookback

**TL;DR** — **Floodlight** es el conversion tracking system de Google Marketing Platform. Acts como **shared data layer** entre CM360, DV360 y SA360 usando un único set de tags. **CM360** es el parent para Floodlight Configuration; DV360/SA360 sync a él. **Google tag (gtag.js)** es el recommended implementation (más fácil, mejor integration) sobre legacy iframe/image tags. **Enhanced conversions** capturan first-party data hashed con SHA256 para match contra Google accounts y recover conversions missed por cookie restrictions. **Custom Floodlight Variables (CFV)**: hasta 100, sync a SA360 para reporting y bidding.

## Contexto

Floodlight es la pieza central de measurement cross-product en GMP. Sin él, cada plataforma (CM360, DV360, SA360) tiene su propio silo de conversion data, imposibilitando cross-channel attribution. La elección entre Google tag y Google Tag Manager, y entre Standard vs Enhanced conversions, define la calidad de la data que alimenta a DV360.

## Detalle

**Qué es** ([3027419](https://support.google.com/displayvideo/answer/3027419)):

- Conversion tracking system de Google Marketing Platform (GMP).
- **Shared data layer** entre CM360, DV360, y SA360.
- Permite trackear conversions y user events cross-platform con un único set de tags.
- Ofrece **unified view** de user activity, preventing data silos entre search y display efforts.

**Cómo funciona**:

- **Tag** = snippet de code placed on website/app.
- Cuando user visita page con tag (e.g., "Thank You" page), tag genera **Floodlight impression**.
- System checks si el user ha visto/clicked un ad dentro del **lookback window**.
- Si match: **conversion counted**.

**Configuration y sharing**:

- **CM360 acts as parent** for Floodlight settings (en most workflows).
- **Floodlight Configuration** (container for tags) debe establecerse en **CM360**.
- **Floodlight Activities** (specific events) pueden crearse en **CM360 o SA360**.
- Settings se **synced** a SA360.
- Cross-platform: DV360 hereda el Floodlight config de CM360 (per [link CM360 to DV360 advertiser](https://support.google.com/displayvideo/answer/3155819)).

**Google tag (gtag.js) — recommended implementation** ([7562276](https://support.google.com/displayvideo/answer/7562276)):

- Google's **recommended web tagging library** para Floodlight activities.
- Provides better control y easier implementation across Google site + conversion measurement products.
- **Highly recommended** sobre legacy iframe/image tags (que risk data loss).

**Google tag components**:
- **Global snippet**: placed on every page (in `<head>`).
- **Event snippet**: additionally placed en pages con tracked events.

**Global snippet example** ([7562276](https://support.google.com/displayvideo/answer/7562276)):

```html
<!-- Google tag (gtag.js) - Google Marketing Platform -->
<script async src="https://www.googletagmanager.com/gtag/js?id=DC-[floodlightConfigID]"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'DC-[floodlightConfigID]');
</script>
```

**Event snippet example**:

```html
<script>
  gtag('event', 'conversion', {
    'allow_custom_scripts': true,
    'u1': '[variable]',
    'send_to': 'DC-[floodlightConfigID]/[activityGroupTagString]/[activityTagString]+[countingMethod]'
  });
</script>
<noscript>
  <img src="https://ad.doubleclick.net/ddm/activity/src=...;type=...;cat=...;ord=1?" width="1" height="1" alt=""/>
</noscript>
```

**Cookies de Google tag**:

- **New first-party cookies** en tu domain storing unique identifiers para users o ad clicks.
- **Opt out** con `'conversion_linker': false` en `gtag('config')`:
  ```javascript
  gtag('config', 'DC-1234567', {'conversion_linker': false});
  ```
  - ⚠️ **No recommended** — leads a less accurate conversion measurement.

**Controlling remarketing data**:

- Disable remarketing data collection para users que no quieren personalized ads:
  ```javascript
  gtag('set', 'allow_ad_personalization_signals', false);
  ```
- Default = `true`. Set to `false` para disable.
- **Required by GDPR/CCPA** en muchos jurisdictions.

**Enhanced conversions** ([3027419](https://support.google.com/displayvideo/answer/3027419)):

- Captura **first-party data** (emails) during conversion.
- Hashed con **SHA256** para privacy.
- Matched contra Google accounts.
- **Recovers conversions** que cookies missed por browser restrictions.
- Compatible con **Customer Match** ([kb-03-customer-match-setup-limites](../03-audiencias-targeting/kb-03-customer-match-setup-limites)).
- Ver [About enhanced conversions](https://sa360/answer/12862935).

**Custom Floodlight Variables (CFV)** ([3027419](https://support.google.com/displayvideo/answer/3027419)):

- Standard Floodlight tags count **volume** of conversions.
- **CFV** capturan **context** (dimensions o metrics).
- Ejemplos: "Movie Genre" (dimension), "Shipping Cost" (metric).
- **Max 100 custom variables** en CM360.
- **Sync a SA360** para usar en reporting columns y bidding strategies.
- Ver [About custom Floodlight metrics y dimensions en SA360](https://sa360/answer/13567857).

**Floodlight instructions** ([3027419](https://support.google.com/displayvideo/answer/3027419)):

- Clean o modify Floodlight data en SA360 **sin cambiar code** en website.
- Casos de uso: convert revenue a different currency, exclude testing activities, correct erroneous tag fires.
- Ver [About Floodlight instructions](https://sa360/answer/13457590).

**Offline conversion tracking** ([3027419](https://support.google.com/displayvideo/answer/3027419)):

- Para conversions que **begin online, finish offline** (e.g., call center sales).
- Upload offline data a Floodlight.
- **Best practice**: usar un placeholder Floodlight activity (no implemented on live site) para offline uploads. Mantiene offline data separada de online pixel fires.
- Ver [About uploading offline conversions](https://sa360/answer/13607956).

**Connection con linking CM360 to DV360 advertiser** ([kb-08-cm360-link-dv360-advertiser](kb-08-cm360-link-dv360-advertiser)):

- **CM360 no se "link" directamente a DV360** — es share-based.
- CM360 account admin shares Floodlight config con DV360 partner.
- DV360 advertiser se crea usando shared Floodlight config.
- Up to 8 hours para placements, creatives, tracking ads en sync.

**Connection con SA360 integration** ([kb-08-sa360-integration-dv360](kb-08-sa360-integration-dv360)):

- SA360 también syncs al CM360 Floodlight config.
- Three-way integration: CM360 (Floodlight parent) + DV360 (display) + SA360 (search) = unified conversion data.

**Reporting en DV360**:

- Conversions atribuidas a DV360 visibles en instant reporting ([7674615](https://support.google.com/displayvideo/answer/7674615)).
- Custom Variables en DV360 reporting requieren Custom Column creation.
- **Floodlight Configuration** debe seleccionarse antes de report con Custom Variables (constraint del UI).

**Métricas disponibles en reports DV360** ([3187025](https://support.google.com/displayvideo/table/3187025)):

- Audio Mutes, Audio Unmutes, Complete Listens, Midpoint (audio ads).
- (Lista extensiva de metrics en tabla oficial.)

## Gotchas

- **CM360 es parent, no peer**: si trabajas con DV360 sin CM360, **no tienes Floodlight config shared**. Necesitas CM360 como upstream.
- **Linking CM360 to DV360 NO es directo** — es share-based con up to 8 hours sync delay. **No intentes "link" como un OAuth**.
- **Google tag (gtag.js) vs Google Tag Manager**: son **alternatives**, no complementarios. GTM es container-based; gtag.js es direct. **Recomendar gtag.js para Floodlight** según docs.
- **`<noscript>` sections no son supported como standalone**: solo dentro de event snippet. **Necesitas `<head>` snippet para el global**.
- **Migración de iframe/image tags a Google tag**: si tienes legacy tags, **migra ASAP** para prevent data loss. **No es drop-in** — requiere testing.
- **Enhanced conversions requieren SHA256 hashing**: mismo SHA256 que Customer Match. Si tienes Customer Match setup, Enhanced conversions puede reusar la misma data.
- **Custom Variables sync CM360 → SA360**: si necesitas Custom Variables en SA360, **deben definirse en CM360 primero**. No se pueden definir en DV360.
- **Max 100 CFV** en CM360. Si necesitas más, **rebuild architecture** con new dimensions o reusar CFV slots.
- **Offline conversions + Enhanced conversions**: diferentes propósitos. Offline conversions = conversions fuera de track online. Enhanced conversions = improves online tracking accuracy.
- **"Lookback window"** es configurable per campaign. **Default** es 30 días click + 1 día view (varies by product). Verificar.
- **Floodlight activities en CM360 no son editables en DV360**: solo readonly access via DV360 reporting.
- **Removing a Floodlight activity en CM360 impacta DV360 reporting**: si creas dashboards en DV360 basados en una activity, y la borras en CM360, el dashboard falla silenciosamente.
- **Enhanced conversions disabled by default en DV360**: si quieres usar, **enable at advertiser level** ([7562276](https://support.google.com/displayvideo/answer/7562276)). Compliance reminder: ensure consent.

## Para ampliar

- [About Floodlight and Floodlight activities](https://support.google.com/displayvideo/answer/3027419) — fuente canónica.
- [Use the Google tag (gtag.js)](https://support.google.com/displayvideo/answer/7562276) — Google tag implementation.
- [How Floodlight activities are shared between CM360 y SA360](https://sa360/answer/9922312) — sharing mechanics.
- [About enhanced conversions](https://sa360/answer/12862935) — enhanced conversions detail.
- [About custom Floodlight metrics y dimensions en SA360](https://sa360/answer/13567857) — CFV in SA360.
- [About Floodlight instructions](https://sa360/answer/13457590) — data cleaning en SA360.
- [About uploading offline conversions](https://sa360/answer/13607956) — offline conversion upload.
- [Customer Match setup](../03-audiencias-targeting/kb-03-customer-match-setup-limites) — relacionado first-party data.
- [Custom bidding overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview) — usando Floodlight data en custom bidding.
