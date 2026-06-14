---
id: kb-06-unique-reach-overlap-2026
area: 06-measurement-brand-safety
title: "Unique Reach Overlap reports: nuevas dimensions campaign/placement-level desde April 2026"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/17014737
    type: oficial
related: [kb-06-iar-instant-reporting]
tags: [unique_reach, overlap, frequency_caps, budget_allocation, apr_2026, dimensions]
---

# Unique Reach Overlap reports: nuevas dimensions campaign/placement-level desde April 2026

**TL;DR** — A fecha **Estimated April 2026** ([announcement 17014737](https://support.google.com/displayvideo/answer/17014737)), los **Unique Reach Overlap reports** incluyen **nuevas campaign-level (DV360) y placement-level (CM360) dimensions**. Mayor precisión en identifying audience overlap y redundant reach. Habilita refining frequency caps y reallocating budgets más granularmente.

## Contexto

Los Unique Reach Overlap reports son críticos para diagnosticar redundancia entre campañas/placements que llegan a los mismos usuarios. Sin granularidad de dimensión campaign/placement, el overlap se medía a nivel agregado (por advertiser o por line item). Las nuevas dimensions permiten pinpointing táctico.

## Detalle

**El cambio** ([announcement 17014737](https://support.google.com/displayvideo/answer/17014737), April 10, 2026):

- **New dimensions in Unique Reach Overlap reports** (Estimated April 2026).
- **Campaign-level (DV360)** y **placement-level (CM360)** dimensions añadidas.
- **Beneficio**: greater precision in identifying audience overlap and redundant reach.
- **Aplicación práctica**: more effective tactical optimizations, including:
  - Refining frequency caps.
  - Reallocating budgets.

**Por qué importa**:

- Una campaign que está "sobresaturando" a un segmento común con otra campaign puede identificarse ahora a nivel de campaign ID, no solo de LI.
- La reallocation presupuestaria entre campaigns con alto overlap es ahora accionable con datos granulares.

## Gotchas

- **Las dimensions son campaign-level (DV360) y placement-level (CM360)**, no line-item-level. Si tienes múltiples LIs en una campaign, **no verás el overlap entre LIs específicos** — solo entre campaigns.
- **Cross-platform (DV360 + CM360)**: el reporte es cross-platform, lo que significa que puedes ver overlap entre una campaign de DV360 y un placement de CM360. Útil para full-funnel analysis.
- **Frequency cap refinement** es ahora data-driven, no rule-of-thumb. Si el overlap es X%, ajustar cap por Y% tiene base cuantitativa.
- **No confundir con reach report data source update** (Q3 2025): eso fue un cambio en la fuente de datos de reach reports, no una adición de dimensions. Ambos son complementarios.
- **No documentado si aplica también a Unique Reach reports "puros"** (no overlap) o solo a los overlap. El announcement menciona explícitamente "Unique Reach Overlap reports", no Unique Reach standard. Asumir que el cambio es solo a los overlap hasta confirmación.

## Para ampliar

- [Unique reach and inventory availability updates April 2026](https://support.google.com/displayvideo/answer/17014737) — fuente canónica.
- [Reporting updates Q1 2025](https://support.google.com/displayvideo/answer/15874746) — reach confidence default change (relacionado, contexto de cambios en reach).
- [Reporting updates Q3 2025](https://support.google.com/displayvideo/answer/16319827) — reach data source update (relacionado, contexto histórico).
