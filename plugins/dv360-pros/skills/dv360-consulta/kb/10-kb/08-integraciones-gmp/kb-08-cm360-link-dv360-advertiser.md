---
id: kb-08-cm360-link-dv360-advertiser
area: 08-integraciones-gmp
title: "CM360 + DV360: linking advertisers vía Floodlight share, 8-hour sync, attribution settings"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/3155819
    type: oficial
  - url: https://support.google.com/displayvideo/answer/3027419
    type: oficial
related: [kb-08-floodlight-shared-data-layer, kb-08-sa360-integration-dv360, kb-08-ga4-audience-linking]
tags: [cm360, campaign_manager_360, link_advertiser, floodlight_share, attribution, 8_hour_sync, placement_creative_sync, dcm_dbm]
---

# CM360 + DV360: linking advertisers vía Floodlight share, 8-hour sync, attribution settings

**TL;DR** — Linking **CM360 a DV360 NO es directo** — es **share-based**: CM360 account admin comparte el **Floodlight configuration** con el DV360 partner, y luego un DV360 admin crea un nuevo advertiser usando ese shared Floodlight config. **Up to 8 hours** de sync delay para que placements, creatives, y tracking ads aparezcan en DV360. Attribution settings: select el Floodlight group shared from CM360 advertiser. Google Marketing Platform support **no puede** crear linked advertisers o unlink advertisers.

## Contexto

La integración CM360 + DV360 es la combinación más común en setups maduros: CM360 para direct-sold (PMP, PG deals, manual trafficking histórico) + DV360 para programmatic + unified measurement vía shared Floodlight. La mecánica de linking es distinta a la intuición — no es "OAuth link" sino "data share" via Floodlight.

## Detalle

**Linking mechanic** ([3155819](https://support.google.com/displayvideo/answer/3155819)):

> "Linking Campaign Manager 360 is different from linking other Google ad products. Instead of establishing a direct link, you'll share the Floodlight configuration from the Campaign Manager 360 advertiser, then use the shared Floodlight configuration to create a new Display & Video 360 advertiser."

**Workflow paso a paso**:

1. **CM360 account admin** shares el Floodlight configuration con el DV360 partner:
   - En CM360 → Advertiser → Settings → "Share Floodlight configuration" con el partner de DV360.
   - Ver [CM360 docs](https://support.google.com/campaignmanager/answer/2893922#DBMlink) para specifics.

2. **DV360 account admin** (o quien tenga permisos) crea un **nuevo DV360 advertiser** usando el shared Floodlight config:
   - Ver [Create an advertiser](https://support.google.com/displayvideo/answer/3424070).
   - En la sección **"Ad server and attribution"**, use el shared Floodlight configuration.

3. **Up to 8 hours** de sync delay para que:
   - Placements de CM360 aparezcan en DV360.
   - Creatives de CM360 aparezcan en DV360.
   - Tracking ads de CM360 aparezcan en DV360.

4. **Attribution settings**: select el **Floodlight group shared from CM360 advertiser**.
   - Si no ves el ID que esperas, no ha sido shared aún.

**Key constraints** ([3155819](https://support.google.com/displayvideo/answer/3155819)):

> "Only Display & Video 360 account admins can create new advertisers. **Google Marketing Platform support can't create linked advertisers or unlink advertisers for you.**"

**Operativa implications**:

- **No es "linked" en sentido OAuth**: una vez shared, CM360 y DV360 mantienen cada uno su advertiser entity. No hay unlink — para separar, **dejar de usar** el shared Floodlight.
- **CM360 es parent**: changes en CM360 (Floodlight activities, custom variables) se sync a DV360.
- **DV360 es consumer**: lee del CM360 Floodlight, no puede modificarlo directamente.

**Cross-product measurement** (la razón principal de linking):

- DV360 conversions atribuidas (via Floodlight) **consolidan** con CM360 conversions en reporting.
- Permite **cross-channel attribution** (e.g., user click en CM360 banner → conversion en DV360-display).
- Bidirectional attribution: view-through conversions de DV360 cuentan en CM360 reporting también.

**Practical use cases**:

- **Brand campaigns en CM360 + performance campaigns en DV360**: unified conversion data para optimization cross-channel.
- **Custom bidding** con Floodlight signals: SA360/DV360 pueden usar Floodlight activities como inputs (ver [kb-05-custom-bidding-rules-scripts-overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview)).
- **Sequential storytelling** (e.g., awareness en CM360 + retargeting en DV360): unified audience data.

**Unlink**:

- No hay unlink UI.
- Para separar, dejar de usar el shared Floodlight.
- Crear un nuevo DV360 advertiser con un Floodlight config diferente.

**Connection con Floodlight shared data layer** ([kb-08-floodlight-shared-data-layer](kb-08-floodlight-shared-data-layer)):

- El linking CM360-DV360 es la mecánica que enables Floodlight sharing.
- **CM360 owns the Floodlight config**; DV360 hereda.
- CM360 es el "parent" para la configuration (creation, modification); DV360 es consumer (read-only para activities).

**Connection con SA360**:

- SA360 también syncs al CM360 Floodlight config.
- Three-way: CM360 (parent) + DV360 (display) + SA360 (search) = unified.

**Attribution settings en DV360**:

- En DV360 advertiser setup, "Ad server and attribution" section:
  - **Floodlight group ID** (shared from CM360).
  - **Attribution model** (Data-Driven, Last Click, etc.).
  - **Lookback windows** (click + view, default 30 + 1 days).
- Cambiar attribution model post-setup es disruptive — **afecta historical reporting**.

**Permissions required**:

- **CM360 account admin** para share Floodlight.
- **DV360 account admin** para create new advertiser.
- **No external support** para linking/unlinking.

**Common operational issues**:

- "I shared the Floodlight but DV360 doesn't see it" → wait 8 hours, then re-check.
- "Attribution doesn't match CM360" → check attribution model config en DV360.
- "Conversions missing in DV360" → verify Floodlight activity shared y tracking active en CM360.

**Linking alternatives** (no CM360):

- **Sin CM360, sin shared Floodlight**:
  - DV360 puede tener su propio Floodlight config independiente (crear en DV360 directo).
  - Useful para advertisers que solo usan DV360, sin CM360 campaigns.
  - **No cross-product attribution** (sin CM360 link).
- **Con GA4 linking** ([kb-08-ga4-audience-linking](kb-08-ga4-audience-linking)) como alternativa para measurement cross-platform.

## Gotchas

- **"8 hours" es un soft upper bound** — puede ser más en la práctica. **No planificar campaigns con assumption de <8h sync**.
- **No unlink mechanism**: una vez shared, el DV360 advertiser queda acoplado al CM360 Floodlight. **No hay vuelta atrás** sin crear nuevo advertiser.
- **Google Marketing Platform support no puede ayudar con linking**: si algo falla, **es un workflow de admin-level**, no de support. **Documentar internamente** quién es el admin en cada producto.
- **CM360 changes afectan DV360 retroactivamente**: si borras un Floodlight activity en CM360 que DV360 ya estaba usando, **DV360 reporting rompe silenciosamente**. **Coordinación cross-team** esencial.
- **Attribution model lock-in post-setup**: cambiar attribution model **no re-processa historical data**. Si cambias de Last Click a Data-Driven, las conversiones pre-cambio mantienen el modelo original.
- **Floodlight Configuration en CM360 es single**: el CM360 advertiser tiene un Floodlight config. Si quieres usar un subset de activities en DV360, **debes crear todas en CM360 y dejar que DV360 use selectivamente** — no puedes "excluir" activities específicas.
- **CM360 → DV360 sync es one-way**: DV360 no puede crear o modificar activities en CM360. Si DV360 necesita una activity, pedir a CM360 admin.
- **El "share" de Floodlight es permission-based, no data copy**: CM360 sigue siendo source of truth. Si CM360 desactiva el share, DV360 pierde access inmediatamente.
- **Placements en CM360 no aparecen en DV360 instantáneamente**: la 8-hour sync aplica. **No planificar campaigns con assumption de placements/creatives inmediatamente disponibles**.
- **GDPR/CCPA consent** en Floodlight tags: si tu CM360 setup no respeta consent signals, DV360 hereda el problema. Compliance es upstream.
- **Migrar de CM360-only a CM360+DV360**: requiere nuevo DV360 advertiser. No se puede "convertir" un advertiser existente.

## Para ampliar

- [Connect a CM360 advertiser to DV360](https://support.google.com/displayvideo/answer/3155819) — fuente canónica.
- [About Floodlight and Floodlight activities](https://support.google.com/displayvideo/answer/3027419) — base canónica de Floodlight.
- [CM360 share Floodlight instructions](https://support.google.com/campaignmanager/answer/2893922#DBMlink) — CM360-side workflow.
- [Create an advertiser](https://support.google.com/displayvideo/answer/3424070) — DV360 advertiser creation.
- [Floodlight shared data layer](kb-08-floodlight-shared-data-layer) — base detail.
- [SA360 + DV360 integration](kb-08-sa360-integration-dv360) — three-way integration.
- [GA4 + DV360 linking](kb-08-ga4-audience-linking) — alternative para cross-platform measurement.
