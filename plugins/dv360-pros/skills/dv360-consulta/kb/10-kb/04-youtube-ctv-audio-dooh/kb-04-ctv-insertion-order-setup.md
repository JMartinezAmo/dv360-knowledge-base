---
id: kb-04-ctv-insertion-order-setup
area: 04-youtube-ctv-audio-dooh
title: "Connected TV insertion order en DV360: setup, line item types permitidos, pre-selected targeting, CTV vs Standard IO"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/9979415
    type: oficial
  - url: https://support.google.com/displayvideo/answer/12168640
    type: oficial
  - url: https://support.google.com/displayvideo/answer/6274611
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16043476
    type: oficial
related: [kb-04-yt-partners-on-ctv-line-item, kb-04-youtube-tv-instant-reserve-vs-rtb, kb-04-ctv-performance-upgrades-household-signals, kb-04-youtube-pause-ads-instant-deals]
tags: [connected_tv, ctv, insertion_order, otp, line_item_type, brand_awareness, conversions, pre_selected_targeting, household_ip, privacy_principles, cpm]
---

# Connected TV insertion order en DV360: setup, line item types permitidos, pre-selected targeting, CTV vs Standard IO

**TL;DR** — El **Connected TV (CTV) insertion order** ([9979415](https://support.google.com/displayvideo/answer/9979415)) es un IO type especializado para comprar **digital TV inventory across screens**, con pre-selected targeting por defecto (Apps & URL, Position, Video, Device; **no disponibles**: Keywords, Position on screen, User rewarded content, Browser, Connection speed, Carrier & ISP). Solo permite **2 LI types**: **Connected TV** (over-the-top streaming, CPM only) y **YouTube & partners on CTV** (target CPM). Optimizations por defecto: viewability-focused. Pre-selecciona **Over-the-Top Publishers Collection** (todos los in-stream video de publishers con CTV inventory).

## Contexto

Antes de CTV IO, comprar CTV inventory requería un standard IO con muchas configuraciones manuales. CTV IO simplifica el workflow asumiendo defaults sensatos para TV, y limita los LI types a los compatibles con CTV. La simplificación viene con trade-off: menos flexibilidad.

## Detalle

**CTV IO vs Standard IO** ([9979415](https://support.google.com/displayvideo/answer/9979415)):

| Feature | Standard IO | Connected TV IO |
|---------|-------------|-----------------|
| **Suggested video buying options** | Desktop and mobile digital video | TV y over-the-top content en CTV devices |
| **Line item types para video** | Video; YouTube & partners | **Connected TV** (over-the-top streaming); **YouTube & partners on CTV** |
| **Performance goal** | Multiple: CPM, CPC, CPA, etc. | CTV LIs: **CPM only**; YT & partners on CTV: **target CPM (tCPM)** |
| **Optimization** | Automated bid strategies; automatic budget allocation | Automated bidding favoring **viewability**; automatic budget allocation; automated bidding to conversions; **automated bidding to Maximize reach** (LI level) |
| **Targeting** | All options available | Pre-selected: Apps & URL, Position, Video, Device. **Not available**: Keywords, Position on screen, User rewarded content, Browser, Connection speed, Carrier & ISP |

**KPIs y Bid Strategies por objective** ([9979415](https://support.google.com/displayvideo/answer/9979415)):

| Objective | KPIs | Bid Strategies | LI Types |
|-----------|------|----------------|----------|
| **Brand awareness** | CPM; Value/Cost; **Cost per total unique co-view reach** (CTV only) | Maximize completed in-view and audible; Maximize custom value/cost; Maximize viewable for at least 10 seconds; Maximize viewable impressions; Target CPM; Target custom value/cost; Target viewable impressions; **Maximize reach while spending full budget (CTV only)** | Connected TV; YouTube & partners on CTV |
| **Conversions** | CPA; Value/Cost | Maximize conversions; Maximize custom value/cost; Target CPA; Target custom value/cost | Connected TV |
| **Custom** | Value/Cost | Maximize custom value/cost; Target custom value/cost | Connected TV |
| **IO without objective** | CPA; CPM; Value/Cost; Cost per total unique co-view reach (CTV only) | All of the above combined | Connected TV; YouTube & partners on CTV |

**Setup workflow**:

1. Open advertiser in DV360.
2. Click **Campaigns** → select existing campaign or create new one.
3. Choose **Connected TV** as IO type.
4. Select **objective** (determina KPIs, bid strategies, LI types).
5. Enter **name** for the IO.
6. (Optional) Click **Add targeting** para additional options.
7. Click **Create**.
8. Add **Connected TV LIs** y/o **YouTube & partners on CTV LIs**.

**Pre-selected targeting por defecto**:

- **Inventory Source**: **Over-the-Top Publishers Collection** — incluye todos los in-stream video inventory de publishers que sirven in-stream video en CTV devices. Content viewable on CTV puede también verse en otros devices (laptops, smartphones, tablets) — ej., Disney Media Networks.
- **CTV IO excluye non-CTV devices por default**; solo CTV inventory targeted **unless device targeting is updated**.
- **Position**: All position-in-content options for video in-stream.
- **Video targeting**: Large y HD video player sizes.
- **Device**: Connected TV included; all other device types excluded.

**No disponibles en CTV IO** (vs standard IO):
- Keywords targeting.
- Position on screen.
- User rewarded content.
- Browser.
- Connection speed.
- Carrier & ISP.

**CTV performance upgrades (announcement)** ([16043476](https://support.google.com/displayvideo/answer/16043476)):

- **Household-level targeting/measurement** mediante incorporación de **IP addresses** entre otras signals, aligned con [privacy principles](https://safety.google/intl/en_us/principles/).
- CTV watched en groups → better audience understanding → more relevant ads y performant CTV campaigns.
- **All DV360 advertisers automáticamente benefit**:
  - More effective household connections.
  - Deeper campaign insights.
  - Higher CTV ROI.
- Coverage: YouTube y top streaming content en DV360.
- **Action recomendada**: evaluar el impact en CTV campaign performance.

**Initial setup para YouTube & partners LIs en CTV IO** ([6274611](https://support.google.com/displayvideo/answer/6274611)):

Para que YouTube & partners LIs funcionen en un CTV IO, el advertiser debe:

- **Accept terms** en partner's Advertiser configurations.
- **(Optional) Link YouTube channels** al advertiser.
- **(Optional) Enable third-party measurement via Ads Data Hub**:
  - Available para in-stream, bumper, non-skippable ads.
  - Contact support para enable el advertiser.
  - Provide **vendor client ID** (unique identifier del DV360 advertiser provided by third-party measurement partner).
  - Opcional: **on-by-default enablement** (request on-by-default para automatically select measurement partner durante campaign construction).
  - Enable measurement on LIs: Additional settings > Third-party vendors.
  - Add **reporting ID** (unique identifier para el LI provided by third-party measurement partner).

**Pacing para YouTube & partners LIs** ([6274611](https://support.google.com/displayvideo/answer/6274611)):

- YouTube & partners LIs en CTV IO (o YouTube & partners IO, o RTB IO con **Flight ASAP, Flight Even, o Flight Ahead** pacing).
- Bid y budget se controlan a nivel LI.
- **24-hour pre-flight rule**: crear campaign, IO, LIs, ad groups, ads, y setearlos a active **al menos 24h antes** del flight start. Para que el campaign pueda empezar a entregar inmediatamente al flight start sin delays de ad approvals o serving.

## Gotchas

- **"Over-the-Top Publishers Collection"** es un inventario agregado, no deals específicos. Para CTV con deals específicos (PMP/PG/Preferred), hay que cambiar el targeting.
- **CTV IO excluye non-CTV devices por default**: si quieres añadir mobile/tablet/Desktop como adicionales, **debes actualizar el device targeting explícitamente**. Es fácil olvidar y quedarse con solo CTV.
- **CPM only en Connected TV LI type** (vs tCPM en YouTube & partners on CTV): el LI type de "pure CTV" no permite tCPA / tROAS. Para conversions, tienes que ir a YouTube & partners on CTV (que sí permite automated bid to conversions).
- **"Cost per total unique co-view reach"** (CTV-only KPI) es household-level, no individual. Si tu LI está reportando reach bajo vs expectations, puede ser porque household dedup es más estricto que individual.
- **"Maximize reach while spending full budget"** es CTV-only: agresivo en CTV, pero solo aplica a CTV LI type.
- **No keywords targeting en CTV IO**: si necesitas contextual targeting (brand safety fine-tuning por topic), CTV IO no te deja. Workaround: usa standard IO con CTV-specific LIs.
- **24-hour pre-flight rule** es estricto: si creas la campaña el mismo día del start, el campaign **no** empezará a entregar a tiempo. Planear con al menos 1-2 días laborables.
- **El "pre-selected targeting" no es visible en el audit trail**: si necesitas replicar la config en otro IO, tienes que saber qué pre-selected se aplicaron. Documentar internamente.
- **CTV performance upgrades (household IP)** es **opt-out implícito**: ALL DV360 advertisers automáticamente lo reciben. Si tenías compliance concerns sobre IP-based householding, no hay opt-out documentado.
- **CPM-only performance goal** en CTV LIs significa que el LI **no optimiza hacia conversion events**. Para CTV con conversions, necesitas YouTube & partners on CTV con bid strategy "Maximize conversions" o similar.

## Para ampliar

- [Create a Connected TV insertion order](https://support.google.com/displayvideo/answer/9979415) — fuente canónica.
- [Create YouTube & partners on Connected TV line items](https://support.google.com/displayvideo/answer/12168640) — LI type específico.
- [Create Connected TV line items](https://support.google.com/displayvideo/answer/9988834) — LI type puro CTV.
- [Initial setup for running YouTube & partners and Demand Gen LIs](https://support.google.com/displayvideo/answer/6274611) — base canónica.
- [Performance upgrades for DV360 CTV ad solutions](https://support.google.com/displayvideo/answer/16043476) — household IP announcement.
- [Privacy principles](https://safety.google/intl/en_us/principles/) — base de las IP-based householding.
