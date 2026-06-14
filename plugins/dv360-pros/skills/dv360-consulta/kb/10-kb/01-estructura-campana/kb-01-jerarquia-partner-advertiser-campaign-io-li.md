---
id: kb-01-jerarquia-partner-advertiser-campaign-io-li
area: 01-estructura-campana
title: "Jerarquía DV360: Partner > Advertiser > Campaign > Insertion Order > Line Item"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/7205081
    type: oficial
  - url: https://support.google.com/displayvideo/answer/2696705
    type: oficial
  - url: https://support.google.com/displayvideo/answer/2891312
    type: oficial
related: [kb-01-io-targeting-consolidacion-2026, kb-01-frecuencia-caps-jerarquia, kb-01-pacing-asap-even-flight]
tags: [jerarquia, partner, advertiser, campaign, insertion_order, line_item, settings, inheritance]
---

# Jerarquía DV360: Partner > Advertiser > Campaign > Insertion Order > Line Item

**TL;DR** — DV360 organiza entidades en 5 niveles: **Partner > Advertiser > Campaign > Insertion Order (IO) > Line Item (LI)**. Cada nivel contiene al siguiente. La mayoría de settings (targeting, frequency caps, pacing) **se pueden aplicar a varios niveles**, y prevalecen las del nivel más específico (LI gana sobre IO, IO sobre Campaign). A partir de Feb 23 2026, **Campaign e IO ya no soportan targeting/inventory source** — solo Partner y LI.

## Contexto

La jerarquía es la columna vertebral operativa de DV360. Entender qué se hereda y dónde se sobrescribe es prerequisito para evitar errores en campañas multi-formato y para diagnosticar problemas de delivery.

## Detalle

**Los 5 niveles** ([Create a campaign](https://support.google.com/displayvideo/answer/7205081), [Create an IO](https://support.google.com/displayvideo/answer/2696705), [Create a LI](https://support.google.com/displayvideo/answer/2891312)):

| Nivel | Qué contiene | Qué se configura |
|-------|--------------|------------------|
| **Partner** | 1+ Advertisers | Defaults globales (aplican a todos los advertisers del partner) |
| **Advertiser** | 1+ Campaigns; configuración de Floodlight, brand settings, EU political ads defaults | Account-level: integrations (CM360, GA4), EU political ads advertiser-level default |
| **Campaign** | 1+ IOs; tiene goal + KPI | Campaign-level frequency cap, planned spend, planned dates, default targeting (LEGACY) |
| **Insertion Order (IO)** | 1+ LIs; comparte budget y flight dates entre sus LIs | IO budget, pacing, IO-level frequency cap, default targeting (LEGACY) |
| **Line Item (LI)** | Unidad ejecutable: bidding + serving | Budget (subset del IO), bid strategy, frequency cap, targeting completo, creatives, disclosures |

**Herencia de settings (regla general)**: settings configurados a niveles más altos son **defaults** que los niveles inferiores heredan automáticamente. Si un nivel inferior especifica el setting, **ese sobrescribe** el heredado. La regla práctica: "el LI gana siempre que especifique".

**Campaigns** ([7205081](https://support.google.com/displayvideo/answer/7205081)):
- Agrupan IOs con un business goal común.
- Configuran: name, goal + KPI, creative type, planned spend, planned dates, **campaign-level frequency cap**, inventory sources, default targeting.
- Goal + KPI → drives optimization recommendations, automatic budget allocation, performance visualization.

**Insertion Orders** ([2696705](https://support.google.com/displayvideo/answer/2696705)):
- Contienen LIs relacionados con la misma advertising campaign.
- Comparten **budget** y **start/end dates** entre los LIs.
- Configuran: name, **budget** (money o impressions), **pacing**, KPI + optimization, frequency cap, default targeting.
- **Objectives** (5 tipos): Brand awareness, Clicks, Conversion, Custom, IO without objective. Cada objetivo determina KPIs permitidos, bid strategies, y LI types permitidos.
- No se pueden crear IOs en el "system-generated campaign" — el campaign debe ser user-created.

**Line Items** ([2891312](https://support.google.com/displayvideo/answer/2891312)):
- Unidad ejecutable: **bid on impressions and serve creatives to inventory sources**.
- Consiste en: **budget + bid + 1+ assigned creatives + targeting criteria** + (opcional) fees, performance goal, partner costs.
- Hay **varios LI types** según el tipo de media buy (Display, Video, YouTube & partners, Audio, Mobile app install, etc.).
- Creación: dentro de un IO en el campaign. **Once activated, puede tomar hasta 24h** para empezar a servir.
- **Status "Draft"** evita serving hasta que esté listo; **"Active"** sirve desde start date.

**Cambio reciente (Q1 2026)**: **Campaign e IO ya no aceptan targeting/inventory source settings**. Solo Partner y LI. Ver [kb-01-io-targeting-consolidacion-2026](kb-01-io-targeting-consolidacion-2026). Esto reduce la matriz de superficies de 4 a 2 niveles para targeting.

**Flujo de creación** (orden canónico): Partner (ya creado) → Advertiser → Campaign → IO → LI. Cada nivel referencia al padre.

## Gotchas

- **La regla "LI gana" tiene excepciones**: frequency caps son **acumulativos** entre niveles, no override. Si campaign cap = 5/día y IO cap = 3/día, el cap efectivo es 3/día (el más restrictivo en cada nivel, ver [kb-01-frecuencia-caps-jerarquia](kb-01-frecuencia-caps-jerarquia)).
- **Budget no es libre entre IO y LI**: el budget del IO es el **cap agregado** de sus LIs. Si IO budget = $500 y 3 LIs con $200 cada uno, **gasto agregado tope = $500** ([3114676](https://support.google.com/displayvideo/answer/3114676)).
- **Tipo de budget debe coincidir**: si IO budget es en dinero, los LIs también; no se puede mezclar money/impressions entre IO y LIs.
- **Fechas de flight**: el "most restrictive flight" rule aplica. Si IO flight = 30 días y un LI tiene flight = 3 días, el cálculo daily target del IO usa los 3 días del LI.
- **Campaign "system-generated"**: no acepta IOs nuevos. Es para reporting histórico de campañas migradas; no se puede usar como parent.
- **Duplicación preserva status pero ajusta fechas**: al duplicar un IO con start date pasada, el duplicado recibe start date = hoy + 30 días con la misma duración.
- **Cambio de objetivo (objective) del IO post-creación**: el announcement reciente menciona "Insertion order objectives — a new insertion order objective selection will determine what default KPIs, line item types, and bid strategies are". Migrar entre objectives es delicado porque cambia las opciones permitidas — los LIs existentes pueden volverse incompatibles.

## Para ampliar

- [Create a campaign](https://support.google.com/displayvideo/answer/7205081) — fuente canónica de Campaign.
- [Create an IO](https://support.google.com/displayvideo/answer/2696705) — fuente canónica de IO, con matriz KPI×bid strategy×LI type.
- [Create a LI](https://support.google.com/displayvideo/answer/2891312) — fuente canónica de LI.
- [Create campaigns topic](https://support.google.com/displayvideo/topic/9060429) — overview del flujo completo.
