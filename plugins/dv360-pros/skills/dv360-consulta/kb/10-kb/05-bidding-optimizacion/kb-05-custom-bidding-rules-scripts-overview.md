---
id: kb-05-custom-bidding-rules-scripts-overview
area: 05-bidding-optimizacion
title: "Custom Bidding en DV360: Goals (rules) vs Scripts — overview, training, status states, limitaciones"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/9723477
    type: oficial
  - url: https://support.google.com/displayvideo/answer/9728993
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16041013
    type: oficial
  - url: https://support.google.com/displayvideo/answer/14210738
    type: oficial
related: [kb-05-bid-multiplier-fixed-bidding-deprecation, kb-01-bid-strategy-herencia-io-li, kb-07-api-v4-deprecaciones-activas]
tags: [custom_bidding, rules, scripts, goals, weighted_values, conversion_tracking, training_data, algorithm_status, 21_day_suspension, youtube_limitation]
---

# Custom Bidding en DV360: Goals (rules) vs Scripts — overview, training, status states, limitaciones

**TL;DR** — Custom Bidding ([9723477](https://support.google.com/displayvideo/answer/9723477)) ofrece **advanced control beyond automated bidding** para advertisers con necesidades específicas. Dos flavours: **Goals** (rules-based, weighted values sobre impression data o Floodlight activities) y **Scripts** (lógica programática en DV360 DSL). Requiere training data (min 500 positively scored impressions por advertiser). 5 algorithm status states (Training, Insufficient data, Ready, Suspended, Active). **No disponible en YouTube, Programmatic Guaranteed, ni Demand Gen inventory**. **Apr 1, 2025**: conversion alignment enforced con line item settings.

## Contexto

Custom Bidding es el "advanced tier" de bidding en DV360. Para la mayoría de advertisers, Automated Bidding (Maximize conversions, tCPA, etc.) es suficiente. Custom Bidding entra en juego cuando el advertiser tiene KPIs únicos, signals de first-party data complejas, o lógica de bidding que no encaja en las strategies pre-built. Migración natural: cuando Bid Multiplier for Fixed Bidding se deprecó (May 2025, [kb-05-bid-multiplier-fixed-bidding-deprecation](kb-05-bid-multiplier-fixed-bidding-deprecation)).

## Detalle

**Qué es** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

- Automatiza cómo se alcanzan campaign goals maximizando ROAS.
- Optimiza bids para specific conversion events, goals, o impression signals valuable para el business.
- **Beyond automatic bidding**: control granular que automated bidding no da.
- ML-based: training phase usando historical campaign data para score y prioritize bids.

**Goals vs Scripts**:

| Aspecto | Custom Bidding Goals | Custom Bidding Scripts |
|---------|----------------------|-------------------------|
| **Tipo** | Rules-based, weighted values | Programático en DV360 DSL |
| **Inputs** | Impression data, Floodlight activities, Google Analytics goals | Lógica custom del advertiser |
| **Setup complexity** | Bajo (UI guided) | Alto (script writing) |
| **Use case típico** | Brand optimization, conversion value weighting | Lógica compleja con signals combinados |
| **Per advertiser minimum** | 10,000 scored impressions + 500 positively scored | 500 positively scored |
| **Per LI minimum** | 50 positively scored, impression values 0.000001–1,000,000, GA goals requieren clicks | 50 positively scored |

**Use cases canónicos** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

**1. Brand optimization**:
- Bid toward most valuable impressions usando **weighted values with impression data**.
- Priorizar video impressions más likely to increase brand exposure.
- Crear goals/scripts con weighted assignments.

**2. Maximizing conversion activity**:
- Bid toward most valuable impressions usando weighted values + Floodlight tags.
- Priorizar bidding toward Floodlight activities que increase sales revenue.

**3. Maximizing ROAS con Google Analytics**:
- Share conversion data de Google Analytics.
- Prioritize impressions de users que **click through more than 5 pages per session** (example).
- Ver [Using data from Google Analytics](https://support.google.com/displayvideo/answer/11969662).

**Setup workflow (Scripts)** ([9728993](https://support.google.com/displayvideo/answer/9728993)):

1. Navigate to **Partner o Advertiser**.
2. Expand **Resources** → **Custom Bidding** → click **New Algorithm**.
3. Enter name para el custom bid algorithm.
4. Escribir el script (referencia: [Custom bidding script reference](https://support.google.com/displayvideo/answer/11967043)).
5. **Test** con sample de 10,000 impressions → revisar distribution of scores.
6. Click **Create**. Procesa en ~20 minutos.
7. Assign a active LI para activar.

**Algorithm status states** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

| Status | Description | Notas críticas |
|--------|-------------|----------------|
| **Training** | Model aprendiendo | ⚠️ **Assigning untrained model to live campaign will stop spending**. Plan training antes de campaigns críticas. |
| **Insufficient data** | Model lacks minimum data | - Uses impression data de last 30 days<br>- Pausing 30+ days resets requirements<br>- Model takes 1-3 days to train después de meeting requirements<br>- **Fixes**: edit scoring criteria o increase impression volume |
| **Ready** | Model trained y ready | Must assign a active LI para prevent suspension |
| **Suspended** | Model stops training | - If **no spend for 21 days**, model suspends<br>- Reactivate assigning to active LI/IO with future budgets within 21 days |
| **Active** | Model en active campaign | Continuously optimizing y bidding. Monitor performance regularly. |

**Limitaciones críticas**:

- **No YouTube**: si necesitas custom bidding en YouTube & partners LIs, **no es opción**. Automated Bidding es la única.
- **No Programmatic Guaranteed**: PG tiene su propio pacing/reservation, no acepta custom bidding.
- **No Demand Gen**: nuevo LI type sin integration.
- **Solo open auction, PMP, preferred deals, non-guaranteed inventory**.

**Permissions and access** ([9723477](https://support.google.com/displayvideo/answer/9723477)):
- Algorithms created at **advertiser level**: solo advertisers.
- Algorithms created at **partner level**: cross-advertiser del partner.
- Verificar permissions antes de setup.

**Summary insights** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

- **Custom bidding summary view** muestra cómo se han scored las impressions.
- Distribution of impression scores en chart.
- Time period options: last 30 days, week over week.
- Top 3 charts: past 7 days vs previous 7 days.
- Score distribution: current past 7 days con black horizontal lines = previous 7 days para comparison.

**Conversion alignment (Apr 1, 2025)** ([16041013](https://support.google.com/displayvideo/answer/16041013)):

- **Forzado** desde Apr 1, 2025: conversion settings deben match entre custom bidding y line item.
- Si IO/LI usa custom bidding with rules, DV360 ensures alignment.
- Impact positivo en performance, especialmente con enhanced automation.
- Reporting impact: conversions consistentes entre CB y LI.
- **Acción recomendada**: align conversions across custom bidding y line item settings.

**Third-party custom bidding algorithms** ([14210738](https://support.google.com/displayvideo/answer/14210738)):

- **Custom bidding with rules**: cualquier IO o LI usando el algorithm **automáticamente** trackea la conversion (no requiere setup manual post-Apr 2025).

**Best practices para conversion tracking** ([9723477](https://support.google.com/answer/9723477)):

- Cuando se incluyen conversions en custom bid strategy, seguir best practices para mejor performance.
- Detalles no extractados en el doc accesible; consultar doc canónica.

**Key takeaways** ([9723477](https://support.google.com/answer/9723477)):

1. **Plan for training time** — No assignar untrained models a live campaigns (will stop spend).
2. **Watch the 21-day clock** — Models suspend después de 21 days sin spend.
3. **Account for 30-day data window** — Pausing resets your training data.
4. **Monitor actively running models** — Continuously optimize y adjust algorithms.
5. **Know your limitations** — Not available en YouTube, Programmatic Guaranteed, or Demand Gen inventory.

## Gotchas

- **"Untrained model stop spending"** es el foot-gun principal. Si tienes prisa por lanzar una campaign, **no puedes** assignar un CB sin training. Planear 1-3 días de training phase antes de flight start.
- **21-day suspension rule**: campaigns estacionales con gaps largos son vulnerables. Si el LI no tiene spend por 21 días, el model se suspende y requiere re-activation.
- **30-day data window reset** (pausing 30+ days): pausa prolongada borra el training. Si necesitas pausar >30 días, planear re-training después.
- **Custom Bidding no es drop-in replacement para fixed bidding + bid multipliers**: el flow es distinto. **No es 1:1**. Requiere reescribir la lógica en CB scripts.
- **Per LI minimum (50 positively scored)** es restrictivo para LIs nuevos. Si acabas de lanzar, el CB puede no tener suficiente data. Esperar a que acumule impressions.
- **Reporting de CB es score distribution**, no accuracy. No hay "lift vs control" automático. Análisis manual externo.
- **No YouTube, no PG, no Demand Gen**: si tu estrategia principal es YouTube o PG, custom bidding no aplica. Volver a automated bidding o manual fixed.
- **Conversion alignment (Apr 2025) puede romper workflows** que tenían CB con conversion X y LI con conversion Y. **Auditar antes de April 1**.
- **Test con 10,000 impressions es sample aleatorio** — no es representativo de production traffic. Scores son indicativos, no predictivos.
- **Custom bidding scripts DSL** es propietario. No es SQL, no es Python, no es JS. **Requiere training del equipo**. Ver [Custom bidding script reference](https://support.google.com/displayvideo/answer/11967043).
- **El algoritmo "Training" puede ser confundido con "Active"**: el UI muestra status claramente, pero en bulk operations es fácil perder el status.

## Para ampliar

- [Custom bidding overview](https://support.google.com/displayvideo/answer/9723477) — fuente canónica.
- [Create and use a custom bidding script](https://support.google.com/displayvideo/answer/9728993) — workflow script.
- [Custom bidding script reference](https://support.google.com/displayvideo/answer/11967043) — syntax del DSL.
- [Third-party custom bidding algorithms](https://support.google.com/displayvideo/answer/14210738) — third-party options.
- [Conversion alignment for custom bidding](https://support.google.com/displayvideo/answer/16041013) — Apr 2025 enforcement.
- [Using data from Google Analytics](https://support.google.com/displayvideo/answer/11969662) — GA signals en CB.
- [Bid multiplier deprecation May 2025](kb-05-bid-multiplier-fixed-bidding-deprecation) — migration path.
