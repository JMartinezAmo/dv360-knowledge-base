---
id: kb-03-optimized-targeting-cuando-activarlo
area: 03-audiencias-targeting
title: "Optimized Targeting en DV360: cuándo activarlo, respected vs soft signals, compatibilidad con bid strategy"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/12060859
    type: oficial
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
related: [kb-01-bid-strategy-herencia-io-li, kb-03-customer-match-setup-limites, kb-05-optimized-targeting-bug-fix, kb-03-audience-expansion-lookalike-jun-2026]
tags: [optimized_targeting, audience_signals, respected_inputs, soft_signals, automated_bidding, fixed_bidding, bulk_enable, sdf, audience_expansion, targeting_expansion]
---

# Optimized Targeting en DV360: cuándo activarlo, respected vs soft signals, compatibilidad con bid strategy

**TL;DR** — **Optimized Targeting** usa real-time campaign data + audience signals (manualmente seleccionados) para encontrar new relevant people more likely to convert. Disponible en Display, Video, Audio, YouTube Video Action. **Requiere automated bidding** (incompatible con fixed bidding). Distingue **respected inputs (hard constraints)** de **soft signal inputs (guidance)**. Auto-enabled para nuevos LIs con automated bid strategy + eligible audiences. Bulk enable vía SDF: `optimized targeting field = TRUE`. Bug fix Feb 17 2026 corrige combinación inválida con bid strategy incompatible.

## Contexto

Optimized targeting es el feature principal de **audience expansion** en DV360. Reemplazó a **Targeting Expansion** (deprecado May 2023) y a **Audience Expansion for YouTube** (deprecado Jun 15 2026, [kb-03-audience-expansion-lookalike-jun-2026](kb-03-audience-expansion-lookalike-jun-2026)). Es la forma canónica de "no restringir todo a mi lista manual" sin perder control total.

## Detalle

**Qué es** ([Optimized targeting](https://support.google.com/displayvideo/answer/12060859)):
- Usa real-time campaign data para encontrar new + relevant people more likely to convert.
- Expande reach beyond manual targeting a audiences que no alcanzarías solo con manual.
- **Continuously optimizing**: puede dejar de servir a audience segments que no performan bien para maximizar KPI.
- Puede **desactivarse** para restringir targeting a existing first-party audiences.

**Disponibilidad**:
- Display, video, audio, **YouTube video action campaigns**.
- (No disponible para YouTube & partners LI en general — solo VAC legacy. **Demand Gen** lo incluye por default como built-in feature.)

**Cómo funciona**:
- **Audience signals** (manualmente selected audiences) como starting point.
- **Real-time click and conversion data** del campaign.
- Model que expande beyond the selected list a relevant audiences.

**Respected inputs (hard constraints) vs soft signal inputs (guidance)**:

| Respected Inputs (Hard Constraints) | Soft Signal Inputs (Guidance) |
|------------------------------------|-------------------------------|
| Geographic targeting | First-party audiences inclusions |
| Language settings | Third-party audiences inclusions |
| First-party audience exclusions | Google audiences: |
| Brand safety exclusions | • Affinity audiences |
| Placement targeting | • In-market audiences |
| Demographic targeting (display, video, audio) | • Custom affinity audiences |
| | • Custom intent audiences |
| | • Combined audiences |
| | Demographic targeting (YouTube video action) |

**Regla clave**: Cuando provides audience signals, **optimized targeting DEBE estar turned on** para que las signals se traten como signals (guidance), no como constraints. Si OT está off, las signals se vuelven hard constraints (= targeting manual puro).

**Setup**:

- **Display, Video, Audio**:
  - **Automatically turned on** para nuevos LIs que usan automated bid strategies con eligible audiences.
  - Si no auto-enabled: update bidding strategy y audience targeting para enable.
- **YouTube & Partners Video Action and Demand Gen**:
  - **Automatically turned on** para YouTube video action y Demand Gen LIs con eligible audiences.
  - Addable targeting signals: audience segments, custom segments, customer data segments.

**Bulk enable vía SDF**:
- Set el campo `optimized targeting` a `TRUE` en el SDF.
- Ejemplo: `LineItem.targetingExpansion.enableOptimizedTargeting = TRUE`.
- Aplica para v6 SDF (referenced). Versiones más recientes (v9, v10) mantienen la misma field.

**Turn off**:
- Restricts targeting a manually targeted audiences.
- Disponible para display/video/audio LIs y YouTube video action campaigns.

**Use cases canónicos** ([12060859](https://support.google.com/displayvideo/answer/12060859)):

**1. Expand reach beyond existing segments**:
- Usar targeting signals como custom audiences defined by keywords.
- Ejemplo: book publisher acquiring leads para children's books. Usar custom intent audiences con keywords "children's books", "family-friendly", "family books". Puede dejar de servir a underperforming signals como "family literature".

**2. Discover customers further down the sales funnel**:
- Model informed by campaign KPIs (clicks, conversions) + query signals de impressions.
- Ejemplo: established gaming company popular con repeat customers. Usar first-party audience list con optimized targeting para discover new relevant customers beyond that list.

**3. Pure prospecting campaigns**:
- Helps grow business within budget finding new customers unfamiliar con tu brand.
- Ejemplo: create pure prospecting campaign con automated bidding que excluye el remarketing list de existing customers. Soft signal inputs guide discovery.

**Brand safety**:
- Optimized targeting **respects audience exclusions** y no requiere cambios a brand safety settings.
- Ver [Brand safety targeting](https://support.google.com/displayvideo/answer/3032915).

**Reviewing performance**:
- **Instant reporting**: usar la **optimized targeting dimension** para medir impressions de optimized targeting vs. selected segments.
- **Audience insights** tool: asssess demographics, interests, behavioral characteristics de audiences reached through optimized targeting.

**Optimized Targeting vs. Targeting Expansion (legacy)**:

| Feature | Optimized Targeting | Targeting Expansion |
|---|---|---|
| Approach | Más flexible y dinámico | Expand against pre-set criteria |
| Status | **Current** | **No longer available desde early May 2023** |
| Bidding requirement | Solo con automated bidding | (n/a) |

**Migration from Targeting Expansion** (legacy, ya ejecutado):
- LIs existentes con targeting expansion **auto-migrated** a optimized targeting.
- Fixed bidding LIs sin automated bidding enabled fueron **paused**.
- **Action required**: si tu fixed bidding LI fue paused, turn on automated bidding + add eligible audience targeting para usar optimized targeting.
- **Para migration prep**: download CSV con affected LIs (legacy action, ya no aplica).

**Compatibilidad con bid strategy** (conecta con [kb-01-bid-strategy-herencia-io-li](../01-estructura-campana/kb-01-bid-strategy-herencia-io-li) y [kb-05-optimized-targeting-bug-fix](../05-bidding-optimizacion/kb-05-optimized-targeting-bug-fix)):
- **Solo compatible con automated bidding** (Maximize conversions / conversion value / clicks, etc.).
- **Incompatible con fixed bidding**.
- Bug fix Feb 17 2026 ([release notes](https://developers.google.com/display-video/api/release-notes)): API rechaza requests con `enableOptimizedTargeting = true` + bid strategy incompatible heredada del IO. Auto-set a `false` cuando el IO's bid strategy cambia a incompatible.
- **Practical rule**: optimized targeting ON solo si LI tiene automated bid strategy.

## Gotchas

- **Auto-enabled solo si elegible audience**: si tu LI tiene solo excluded audiences o no tiene ninguna, optimized targeting no se auto-enable. **Verificar manualmente** en cada LI nuevo.
- **Fixed bidding LI + optimized targeting = bug pre-Feb 2026**: si tienes un fixed bidding LI con optimized targeting que data de antes del Feb 17 2026, es un **bug preexistente** que el sistema ahora rechaza. **Acción**: auditar LIs existentes y migrar a automated bidding o desactivar optimized targeting.
- **Respected inputs (hard constraints) NO se pueden cambiar via optimized targeting**: si necesitas expandir a otros geos, **necesitas cambiar la geo targeting manualmente**. Optimized targeting no override respected inputs.
- **Soft signals pueden "consumirse"**: optimized targeting puede dejar de servir a un soft signal si no convierte. Si tu segment custom affinity "family literature" no convierte, el sistema lo descarta. Esto es by design pero confunde a advertisers que esperan "siempre servir a mis signals".
- **Custom Affinity / Custom Intent / Combined audiences son soft signals solo en optimized targeting**: en targeting manual puro son hard constraints. El contexto cambia el tratamiento.
- **YouTube & Partners LI (no-VAC)** no soportan optimized targeting. **Solo VAC legacy y Demand Gen**. Si tu workflow depende de OT en YouTube & Partners, migrar a Demand Gen o a VAC (que está deprecada).
- **El campo "audience insights"** puede tener latencia de 24-48h. No usar para decisiones en tiempo real.
- **Optimized targeting dimension** en instant reporting requiere que el LI haya sido running ≥24h con OT enabled.
- **Bulk enable con SDF** aplica solo a nuevos LIs o updates. No fuerza enable en LIs paused o completed.
- **LIs con lifetime frequency cap deprecado** (Feb 2025) son independientes de OT — la deprecation aplica al cap, no a OT.

## Para ampliar

- [Optimized targeting](https://support.google.com/displayvideo/answer/12060859) — fuente canónica.
- [Brand safety targeting](https://support.google.com/displayvideo/answer/3032915) — interaction con brand safety.
- [Audience insights](https://support.google.com/displayvideo/answer/12060859) — sección dentro del doc principal.
- [Bug fix Feb 17 2026](../05-bidding-optimizacion/kb-05-optimized-targeting-bug-fix) — incompatibilidad con bid strategy.
- [Audience expansion for YouTube](https://support.google.com/displayvideo/answer/13439762) — legacy feature pre-Jun 2026.
