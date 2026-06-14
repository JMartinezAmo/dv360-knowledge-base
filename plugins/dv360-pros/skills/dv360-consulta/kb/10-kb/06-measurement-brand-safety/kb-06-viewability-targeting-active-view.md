---
id: kb-06-viewability-targeting-active-view
area: 06-measurement-brand-safety
title: "Viewability targeting en DV360: Active View, predicted viewability %, CTV default exclusion, mobile app limitation"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/6101342
    type: oficial
  - url: https://support.google.com/displayvideo/answer/3214556
    type: oficial
related: [kb-06-brand-suitability-controls-q2-2026, kb-04-ctv-insertion-order-setup, kb-02-pmp-vs-pg-vs-preferred-deals]
tags: [viewability, active_view, mrc, 50_percent, 2_seconds, predicted_viewability, mobile_app_open_measurement, ctv_default_exclusion, ctv_publisher_check]
---

# Viewability targeting en DV360: Active View, predicted viewability %, CTV default exclusion, mobile app limitation

**TL;DR** — **Active View** ([3214556](https://support.google.com/displayvideo/answer/3214556)) es la tecnología de Google para medir si una impression fue viewable y por cuánto tiempo. **Display ad viewable** = 50% pixels visible + 1 second. **Video ad viewable** = 50% pixels visible + 2 consecutive seconds. **Viewability targeting** ([6101342](https://support.google.com/displayvideo/answer/6101342)) permite al LI bid en impressions con **predicted viewability ≥ un threshold** (e.g., 50% or greater). **CTV está excluded por default** del viewability targeting para video LIs (para no limitar inventory). **Mobile app impressions sin Open Measurement SDK no son targetable** para viewability.

## Contexto

Viewability es el indicador estándar de la industria (MRC) para medir si un ad fue realmente visto. Active View es la implementación de Google. Sin viewability targeting, un LI puede comprar impressions que técnicamente se sirven pero que el usuario nunca ve (banner below the fold, video player que no carga). Viewability targeting es la herramienta para filtrar inventory "no viewable".

## Detalle

**Active View — qué es** ([3214556](https://support.google.com/displayvideo/answer/3214556)):

- Google technology para medir si una impression fue viewable y por cuánto tiempo.
- Trackea viewability de ads served por Google Marketing Platform.
- Ayuda a advertisers a determinar la probabilidad de que un ad fue realmente seen por el user.

**Definición canónica de viewable impression**:

- **Display ad** (50%+ pixels visible) + 1 second (o más).
- **Video ad** (50%+ pixels visible) + 2 consecutive seconds (o más).
- (Documentado en el source; el extracto solo confirma los thresholds generales.)

**Por qué medir viewability**:

- No todas las impressions son equally likely to be seen.
- Ejemplo: placement at the bottom of a webpage. User might not see el ad antes de navigate away. Ambos scenarios count as impressions, pero **solo viewability tracks** si fue actually seen.
- Para advertisers, viewability es un proxy de "effective reach" vs "raw impressions".

**Viewability targeting** ([6101342](https://support.google.com/displayvideo/answer/6101342)):

- **Open a LI o IO** → **Viewability** targeting page.
- En la sección **Active View** de Viewability targeting, **select a predicted viewability percentage** para controlar qué impressions el LI will bid on.
- Ejemplo: si quieres bid solo en impressions que son **al menos 50% likely to be viewable**, select "50% or greater".

**Operativa**:
- Predicted viewability percentages están directamente related a how viewable each impression is likely to be.
- **High predicted viewability = small subset** of all inventory. Targeting high predicted viewability = fewer matches.
- **If predicted viewability is constraining your inventory to the point where all budget isn't spent**, **try lowering your predicted viewability threshold**.
- **Impressions not measurable for Active View** (e.g., mobile app impressions not integrated con Open Measurement SDK) **shouldn't be targeted** for viewability — **no inventory will be available**.

**CTV default exclusion**:

- **By default, CTV devices son excluded** de viewability targeting settings aplicadas a video LIs.
- Razón: ensures que puedes bid en la mayoría de CTV inventory, regardless of viewability settings para other video inventory.
- **Update desde Display & Video 360 advertiser settings**:
  - Open advertiser → Settings → Video Line Item Targeting → CTV.
  - (Path canónico; verificar en doc actual.)

**Viewability targeting y creatives** ([6101342](https://support.google.com/displayvideo/answer/6101342)):

- Si estás usando **creatives synced de Campaign Manager 360** y planeas usar viewability targeting, **make sure Active View está enabled** para el CM360 placement que syncs con DV360.
- Sin Active View enabled en el CM360 placement, el viewability data no se transfiere a DV360, y el targeting falla silenciosamente.

**Best practices para deals** ([9198385](https://support.google.com/displayvideo/answer/9198385), referencia indirecta):

- **Active view targeting**: make sure el publisher está sending predicted viewability rate information. Verificar pulling an Inventory report y verificando que el publisher envía viewability data.

**Q1 2026 reporting deprecation — relevance**:

- Q1 2026 reporting ([16923375](https://support.google.com/displayvideo/answer/16923375)) cambió dimension names. Viewability metrics no específicamente afectados en este announcement, pero verificar con reporting changes generales.

**Connection con begin-to-render impression counting** ([kb-06-impression-counting-begin-to-render](kb-06-impression-counting-begin-to-render)):

- Ambos son measurement de "quality" de impressions.
- **Begin-to-render**: cuándo cuenta como impression (después de download completo).
- **Viewability**: si la impression fue actually seen.
- Son orthogonal: una impression puede ser counted (begin-to-render) pero no viewable (banner below fold).
- Ambos son **estimated Aug 2026** en la misma announcement window.

**Connection con CTV household IP** ([kb-04-inventory-2025-2026-netflix-tubi-household](../04-youtube-ctv-audio-dooh/kb-04-inventory-2025-2026-netflix-tubi-household)):

- CTV household IP es **measurement** (reach/frequency a nivel household).
- Viewability targeting es **filter** (bid only on predicted viewable).
- Ambos aplican a CTV pero son orthogonal: puedes target predicted viewable AND receive household-level reach metrics.

## Gotchas

- **"Viewable" es un threshold binario (50%+ 1s/2s), no un continuous measure**: una impression viewable al 51% cuenta igual que una al 99%. La granularity es limited.
- **CTV default exclusion** puede ser unexpected: si un LI tiene viewability targeting 50%+, el CTV inventory queda out **unless you explicitly include CTV**. No es bug, es default.
- **Mobile app + Open Measurement SDK**: si el publisher mobile app no tiene OM SDK integrado, sus impressions **no son targetable** para viewability. **No inventory will be available** para esos publishers. Esto filtra effectively el mobile app inventory.
- **Predicted viewability ≠ actual viewability**: predicted es una estimación pre-bid; actual viewability se mide post-bid. **Puede haber gap** entre predicted y actual.
- **CM360 sync + Active View disabled**: si el creative viene de CM360 y el CM360 placement no tiene Active View enabled, **viewability targeting falla silenciosamente**. No error message, solo no impressions match.
- **Lowering threshold = broader reach pero más bajo viewability rate**: si tu LI está underspending, bajar el threshold es la opción, pero el viewability rate de las impressions servidas baja. Trade-off.
- **Viewability en CTV es mostly trivial**: CTV se ve en pantallas grandes, alta viewability. Excluir CTV de viewability targeting tiene poco impacto en quality real.
- **No viewability targeting en mobile in-app** sin OM SDK. Si mobile in-app es tu main channel, viewability targeting puede quebrar el LI.
- **Reporting de viewability** es separado de "viewability targeting" — el primero mide lo que pasó, el segundo filtra pre-bid.

## Para ampliar

- [About Active View](https://support.google.com/displayvideo/answer/3214556) — feature overview.
- [Viewability targeting](https://support.google.com/displayvideo/answer/6101342) — workflow setup.
- [Best practices for setting up deals](https://support.google.com/displayvideo/answer/9198385) — viewability en deals context.
- [Begin-to-render impression counting](kb-06-impression-counting-begin-to-render) — related measurement change.
- [MRC standards](https://mediaratingcouncil.org/) — base del viewability standard.
- [Open Measurement SDK](https://iabtechlab.com/standards/open-measurement-sdk/) — base del mobile in-app viewability.
