---
id: kb-06-creative-rotation-deprecation-aug-2026
area: 06-measurement-brand-safety
title: "Creative rotation settings deprecation Aug 12, 2026: aligned rotation, bidding goal match, no manual config"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/17006423
    type: oficial
related: [kb-04-demand-gen-vs-vac-diferencias, kb-01-bid-strategy-herencia-io-li, kb-06-brand-suitability-controls-q2-2026]
tags: [creative_rotation, deprecation, aug_2026, aligned_rotation, bidding_goal, maximize_conversions, maximize_clicks, fixed_bidding, migration, q2_2026]
---

# Creative rotation settings deprecation Aug 12, 2026: aligned rotation, bidding goal match, no manual config

**TL;DR** — A fecha **Aug 12, 2026** ([Q2 2026 announcement](https://support.google.com/displayvideo/answer/17006423)), el setting **Creative rotation** para Display y Video LIs será **deprecated**. Creative selection **automáticamente** match el LI's bidding goal (e.g., Maximize conversions, Maximize clicks, rotation para fixed bidding). LIs con creative selection settings **migrados a "aligned rotation"** en la fecha de cutover. No hay action required para advertisers — la migración es automática.

## Contexto

Antes de Q2 2026, los advertisers podían configurar manualmente cómo DV360 selecciona creatives dentro de un LI: weighted, sequential, random, optimized. Con la deprecation, **la decisión de creative selection se automatiza basándose en el bidding goal**. Esto es consistente con la estrategia general de Google de consolidar superficies (ver IO targeting removal Feb 2026, lifetime cap deprecation Feb 2025, etc.).

## Detalle

**El cambio** ([17006423](https://support.google.com/displayvideo/answer/17006423)):

- **Setting creative rotation settings for display and video line items will be deprecated**.
- Creative selection will **automatically match** the line item's bidding goal.
- Ejemplos de auto-match:
  - **Maximizing conversions** → rotation optimiza para conversions.
  - **Maximizing clicks** → rotation optimiza para clicks.
  - **Rotation for fixed bidding** → rotación estándar para LIs con fixed bidding.
- **Aug 12, 2026**: Display and video LIs con creative selection settings **migrated to "aligned rotation"** automáticamente.
- Post-change: Creative optimization will align with line item bidding strategy.

**Lo que cambia para el advertiser**:

- **No manual configuration** de creative rotation después del Aug 12, 2026.
- DV360 decide automáticamente basándose en el bidding goal del LI.
- "Aligned rotation" = nombre del nuevo default.

**Migration a "aligned rotation"**:

- **Automática** en Aug 12, 2026.
- **No action required** del advertiser (per announcement).
- Pre-cutover: puedes revisar tus LIs y planificar para el cambio.
- Post-cutover: el setting manual desaparece; el rotation behavior es determinado por el bidding goal.

**Cross-reference con bidding goal**:

- El bidding goal del LI determina el rotation behavior post-deprecation.
- LIs con **automated bidding** (Maximize conversions, tCPA, etc.): rotation optimiza para el KPI del bid strategy.
- LIs con **fixed bidding**: rotation es "estándar" (random weighted por default).
- LIs con **custom bidding**: rotation optimiza para el KPI del custom algorithm (subject a model status, [kb-05-custom-bidding-rules-scripts-overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview)).

**Connection con Demand Gen** ([kb-04-demand-gen-vs-vac-diferencias](../04-youtube-ctv-audio-dooh/kb-04-demand-gen-vs-vac-diferencias)):

- Demand Gen LIs **ya usan aligned rotation** desde launch.
- La deprecation Aug 2026 es **extender este comportamiento a Display y Video LIs** tradicionales.
- VAC (deprecated Feb 2026) tenía rotation custom en muchos casos — su migración a Demand Gen ya incorporó aligned rotation.

**Connection con Q2 2026 announcement cluster** ([17006423](https://support.google.com/displayvideo/answer/17006423)):

- Q2 2026 announcement incluye varios deprecations:
  - **Apr 27, 2026**: DOOH alcohol & gambling allowances.
  - **June 2026**: Floodlight/IAR instant reporting phased rollout (10%).
  - **Jun 15, 2026**: Manual Audience Expansion → Lookalike migration.
  - **Aug 12, 2026**: Creative rotation migration to aligned rotation.
  - Q2 2026 unspecified: Digital Content Labels, Sensitive Categories, Categories Exclusions → Content Themes.
- **Aug 12 creative rotation** es el último cutover de Q2 2026.

## Gotchas

- **"No action required" pero sí planning required**: aunque DV360 hace la migración automática, los advertisers con creative rotation custom (e.g., sequential storytelling campaigns) pueden ver **cambios de performance post-migration**. Validar después del Aug 12, 2026.
- **Sequential storytelling se rompe**: si tu campaign dependía de "creative A → creative B → creative C en orden", el aligned rotation no garantiza ese orden. **Refactorizar antes de Aug 12** si tienes campaigns con este patrón.
- **Weighted rotation custom** (e.g., 80% creative A, 20% creative B para A/B testing) se pierde. **No hay forma de mantener weighting manual** post-deprecation. Workaround: crear LIs separados con creative único cada uno.
- **"Aligned rotation" no es 100% transparente**: el algoritmo interno de selection no es público. Practitioners reportan (no confirmado oficialmente) que la heurística es "show top-performing creative more often" — pero el modelo exacto es opaco.
- **Cross-LI creative performance comparison** se complica: si cada LI ahora auto-selects creatives differently, comparar performance entre LIs requiere control de creative distribution.
- **CTV LIs NO affected por la deprecation** (announcement es "Display y Video LIs"). CTV conserva el rotation manual.
- **Audio LIs NO mentioned** — verificar si aplican. Asumir que también affected, validar tras Aug 2026.
- **YouTube & Partners LIs** historically ya tenían rotation custom. **Asumir affected**, validar.
- **Pre-Aug 12, puedes todavía editar el creative rotation setting**: si quieres mantener la rotación manual por algunas semanas más, está disponible. Plan la migración con tiempo.
- **Reporting de creative performance** post-deprecation: las dimensiones de "creative rotation type" pueden cambiar o desaparecer. Verificar dashboards.
- **Bid strategy debe estar en sync con rotation**: si cambias el bid strategy del LI después de Aug 12, el rotation se realinea automáticamente. Esto es by design.

## Para ampliar

- [Q2 2026 updates](https://support.google.com/displayvideo/answer/17006423) — fuente canónica de la deprecation.
- [Demand Gen vs VAC differences](../04-youtube-ctv-audio-dooh/kb-04-demand-gen-vs-vac-diferencias) — aligned rotation ya implementado en DG.
- [Bid strategy herencia IO-LI](../01-estructura-campana/kb-01-bid-strategy-herencia-io-li) — interacción bid strategy + rotation.
- [Custom bidding overview](../05-bidding-optimizacion/kb-05-custom-bidding-rules-scripts-overview) — custom bidding y rotation interaction.
