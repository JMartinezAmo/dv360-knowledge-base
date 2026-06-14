---
id: kb-02-deals-troubleshooting-no-delivery
area: 02-inventory-deals
title: "Troubleshooting de deals sin delivery en DV360: el embudo del Troubleshooter (prebid, targeting, creative, ads.txt, brand safety)"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/6292894
    type: oficial
related: [kb-02-pmp-vs-pg-vs-preferred-deals, kb-01-frecuencia-caps-jerarquia]
tags: [troubleshooting, troubleshooter, no_delivery, prebid, ads_txt, brand_safety, creative_rejection, frequency_cap, filtered_impressions, invalid_traffic]
---

# Troubleshooting de deals sin delivery en DV360: el embudo del Troubleshooter (prebid, targeting, creative, ads.txt, brand safety)

**TL;DR** — El **Troubleshooter** de DV360 ([6292894](https://support.google.com/displayvideo/answer/6292894)) descompone el delivery en 4 etapas secuenciales: (1) **Total Available Requests**, (2) **Filtered Impressions** por prebid issues, (3) **Targeting Issues**, (4) **Creative Rejection**. Para deals sin tráfico, empezar por verificar que el deal esté **explícitamente añadido al inventory source targeting** del LI, luego pasar por cada etapa del embudo. La mayoría de no-delivery se explica por: deal no añadido al targeting, creative no aprobada, frequency cap ya alcanzado, o prebid filter (ads.txt unauthorized, invalid traffic, content language unsupported).

## Contexto

"No está sirviendo" es la consulta más común en operativa DV360. El Troubleshooter es la herramienta canónica de diagnosis — modela el embudo de entrega de forma secuencial, lo que permite identificar en qué etapa se está "perdiendo" la impression. Esta nota desglosa cada etapa con los gotchas típicos y el orden de investigación.

## Detalle

**El Troubleshooter descompone el delivery en 4 etapas** ([6292894](https://support.google.com/displayvideo/answer/6292894)):

### Etapa 1 — Total Available Requests
- Número de impressions matching los inventory sources seleccionados en el dropdown.
- **Si este número es 0 o muy bajo**: el problema es upstream — el inventory source no está sirviendo impressions para tu targeting. No hay nada que el LI pueda hacer.
- **Causas típicas**: deal no asignado al LI, exchange no habilitado en partner, geographic mismatch.

### Etapa 2 — Filtered Impressions
Impressions no compradas por **prebid issues** (antes de la puja):

**Prebid issues canónicas**:
- **Invalid traffic** — queries filtradas como invalid traffic (DV360 / exchange-side filtering).
- **Unauthorized seller (Ads.txt)** — queries filtradas porque el seller no está autorizado en el archivo ads.txt del publisher.
- **Request sent before Deal was created** — bid requests llegaron antes de que el deal ID existiera. Común en deals recién creados.
- **Domain could not be crawled (Brand safety)** — el domain no permite crawling de Google (no se puede verificar contenido).
- **Domain is not approved for ad requests** — domain flagged como blacklisted.
- **Traffic from minors in CA and DL** — suspected minors en California o Delaware (compliance: COPPA / state laws).
- **Content language not supported** — language del webpage no soportada.
- **Rewarded ads are not supported** — requests con rewarded ads no soportadas.
- **Provided URL is an IP address** — URL es una IP (targeting issue).
- **Non-monetizable content** — dangerous/derogatory, sexually explicit, violence/gore, etc.
- **Other** — contactar account manager.

### Etapa 3 — Targeting Issues
Impressions filtradas por targeting del LI. Lista exhaustiva de dimensiones que se pueden analizar:

- A/B or brand lift experiments (descartan 30-50% del traffic con cookies).
- Ad position.
- Apps and URLs.
- Audience list.
- Authorized Seller state (advertiser excluye inventory sin ads.txt).
- **Brand safety** (incluye sensitive category blocks).
- Browser.
- Carrier and ISP.
- Categories.
- Connection speed.
- Day and time.
- Demographics.
- Device.
- Environment.
- Geography.
- **Inventory source** (¿está el deal en targeting?).
- Keywords.
- Language.
- User-rewarded content.
- Video targeting.
- Viewability.

**Limitaciones del Troubleshooter targeting data**:
- No disponible para "Current day" date range.
- **LIs activados recientemente** (e.g., ayer) no muestran data.
- LIs con parent IO sin budget segment no muestran data.
- LIs con **<200k valid queries en los últimos 7 días** no muestran data.
- LIs con parent IO pausado en los últimos 7 días no muestran data.
- Default reservation line items no tienen targeting functionality (nunca mostrarán targeting rejections).

### Etapa 4 — Creative Rejection
Impressions no compradas por creative issues. Razones canónicas:

- Click-through URL not allowed by publisher.
- Creative content in restricted category.
- Creative dimensions don't match inventory.
- Creative doesn't match brand safety requirements.
- Creative format doesn't match inventory.
- Creative not approved by exchange.
- Creative not approved for secure (SSL) inventory.
- Creative requires companion slot but doesn't match.
- Creative type doesn't match inventory type.
- **Creatives con unidentified third party vendors no permitidos** (en region específica).
- Direction of expandable creative doesn't match inventory.
- Landing page blacklisted by publisher.
- Language of creative doesn't match inventory.
- No creatives in ad group meet restrictions.
- Product category blocked by exchange.
- Publisher doesn't accept creative assets de este type.
- Skippability of video doesn't match inventory requirements.
- Skippable video ads not allowed / required.
- Creative not classified.

### Consideraciones generales
- Default reservation line items: never show targeting rejections.
- LIs activados el día anterior: no data.
- IO sin budget segment: no data.
- LIs con <200k valid queries (7d): no data.
- LIs con parent IO pausado (7d): no data.

## Workflow de diagnosis (orden recomendado)

**Paso 1 — Verificar que el deal está en el targeting del LI** (causa #1 de no-delivery en deals):
- Abrir el LI → "Inventory source targeting" → buscar el deal por nombre/ID.
- Si no está: añadir. **A diferencia de open auction, los deals NO se targetan por default**.

**Paso 2 — Verificar el estado del deal en My Inventory**:
- ¿Está el deal **Active**?
- ¿Está en un **advertiser accesible** desde tu contexto?
- ¿Las **fechas del deal** incluyen la fecha actual?

**Paso 3 — Verificar creative**:
- ¿El LI tiene ≥1 creative aprobado y asignado?
- ¿La creative es compatible con el inventory type del deal (display/video/CTV/audio)?
- ¿La creative pasa los checks de brand safety?

**Paso 4 — Verificar frequency cap** (conecta con [kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)):
- ¿El cap de campaign / IO / LI ya se alcanzó?
- YouTube one-way counter: ¿otro LI YouTube & partners está consumiendo el cap?

**Paso 5 — Verificar ads.txt / sellers.json**:
- Si el publisher no tiene ads.txt válido, las impressions se filtran como "Unauthorized seller".
- Especialmente problemático con publishers pequeños o setups custom.

**Paso 6 — Verificar la calidad del inventory** (Authorized Sellers):
- "Authorized Seller state" excluye inventory sin ads.txt.
- A veces el LI está targeting Authorized Sellers only, y el publisher no califica.

**Paso 7 — Si todo lo anterior OK, abrir el Troubleshooter**:
- Seleccionar el LI + rango de fechas.
- Mirar la primera etapa con volumen bajo. Esa es la causa raíz.

## Gotchas

- **El Troubleshooter NO muestra "current day" data** por diseño (datos parciales generan conclusiones erróneas). Esperar al día siguiente para diagnosticar.
- **"Invalid traffic"** es un filtro legítimo de DV360/exchange. No indica que el LI está mal configurado — indica que el publisher tiene tráfico no-monetizable. **Esto reduce el fill, no es un bug**.
- **"Non-monetizable content"** filtra pornography, violence, etc. Si un publisher aparece aquí, es red flag para brand safety.
- **Deal creado y configurado el mismo día**: el primer día suele tener muy poca delivery (deal ID generation race con bid requests entrantes). Esperar 24-48h.
- **Frequency cap alcanzado en un LI puede estar bloqueando otro LI** (YouTube one-way counter). Si dos LIs YouTube en el mismo IO comparten cap, uno puede estar "consumiendo" el cap del otro.
- **"Other" en prebid issues** = contactar account manager. No intentar diagnosticarlo sin su ayuda.
- **LIs default reservation** (auto-creados por PG deals) no se pueden tunear manualmente para targeting — no tiene sentido.
- **Si el LI lleva <7 días activo**, el Troubleshooter targeting data no aparece. Esperar.
- **El deal puede estar en status "Archived"** en My Inventory sin que el LI lo sepa. Check `Inventory > My Inventory > Show archived`.

## Para ampliar

- [Troubleshoot your deals and line items](https://support.google.com/displayvideo/answer/6292894) — fuente canónica del Troubleshooter.
- [Manage your deals](https://support.google.com/displayvideo/answer/6224774) — status del deal, archiving.
- [Inventory source targeting](https://support.google.com/displayvideo/answer/2726009) — mecánica del targeting.
- [sellers.json specification](https://iabtechlab.com/sellers-json/) — estándar IAB para seller authorization.
- [Authorized Sellers](https://support.google.com/displayvideo/answer/7509551) — filtro de calidad de inventory.
