---
id: kb-06-impression-counting-begin-to-render
area: 06-measurement-brand-safety
title: "Impression counting on-download → begin-to-render: shift effective 2025, affects display ads en CM360 y DV360"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16544983
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16666300
    type: oficial
related: [kb-06-iar-instant-reporting, kb-06-unique-reach-overlap-2026]
tags: [impression_counting, begin_to_render, on_download, mrc, cm360, dv360, display, billed_impressions]
---

# Impression counting on-download → begin-to-render: shift effective 2025, affects display ads en CM360 y DV360

**TL;DR** — A fecha **Estimated August 2026** ([GMP capabilities updates](https://support.google.com/displayvideo/answer/16544983)), Display & Video 360 y Campaign Manager 360 cambian la metodología de **impression-counting para display ads facturables** de **on-download** a **begin-to-render**. La nueva cuenta impressions solo cuando los creative assets **han terminado de descargarse**, no cuando el ad comienza a descargar. Afecta a **display ads en DV360 y CM360** (third-party hosted display en DV360 y CM360 hosted display). **No afecta** a video, native u otros formatos medidos por tracking pixels. Outcome esperado: **ligera decrease en billed impression volume** por stricter counting standard. Aligns con Media Rating Council (MRC).

> **Discrepancia documentada**: [Q4 2025 reporting](https://support.google.com/displayvideo/answer/16666300) menciona "Effective 2025" sin fecha. La fuente canónica ([16544983](https://support.google.com/displayvideo/answer/16544983), Aug 26 2025) es más específica: "Estimated August 2026". La nota confía en la fecha de la fuente canónica.

## Contexto

La metodología de contar impressions de display一直是 un área gris. "On-download" cuenta cuando el ad empieza a llegar al browser, lo que técnicamente precede al "renderizado visible" en pantalla. "Begin-to-render" es más estricto: cuenta solo cuando el creative está listo para pintarse. La industria (MRC accreditation, brand safety audits) viene empujando hacia el estándar más estricto desde 2020-2022. Google adoptó el estándar MRC-compatible effective 2025.

## Detalle

**El cambio** ([GMP capabilities updates](https://support.google.com/displayvideo/answer/16544983), Aug 26 2025; [Q4 2025 reporting](https://support.google.com/displayvideo/answer/16666300)):

- **Old method (on-download)**: counts impressions once the ad **begins to download**.
- **New method (begin-to-render)**: counts impressions only when **creative assets have finished downloading**.
- **Benefit**: impressions are more likely to have an opportunity to be seen and impact end users.

**Scope**:

- ✅ **Affected**: display ads.
- ❌ **Not affected**: video, native, o otros formatos medidos solo por tracking pixels.
- ✅ **Applies to**: third-party hosted display ads en DV360 y CM360 hosted display ads.
- ⚠️ **Expected outcome**: **slight decrease en billed impression volume** por stricter counting standard.

**Rationale (Google)**: align con **Media Rating Council (MRC)** requirements, supporting continued accreditation y ensuring impression data adheres to industry standards for ad display.

**Timing** ([16544983](https://support.google.com/displayvideo/answer/16544983), Aug 26 2025):

- **Estimated August 2026**: cutover oficial según la fuente canónica.
- [Q4 2025 reporting](https://support.google.com/displayvideo/answer/16666300) menciona "Effective 2025" sin fecha específica. La interpretación más coherente es que el rollout comienza en algún momento post-2025-Q4 y se completa para August 2026. La nota confía en la fecha específica de la fuente canónica ([16544983](https://support.google.com/displayvideo/answer/16544983)).

## Gotchas

- **Comparativas históricas**: si comparas Q1 2025 con Q1 2026, espera una **caída artifactual** en billed impressions para display campaigns que no es por bajo rendimiento sino por cambio metodológico. Documenta esto en cualquier board report que compare periodos pre/post cambio.
- **CTR / CPM aparente**: el CTR puede subir ligeramente (mismas conversiones, menos impressions). El CPM efectivo (cost per mille) puede subir porque el denominator baja. Ambos son efectos mecánicos, no de optimización.
- **No aplica a video, native**: una campaña mixta no verá cambios uniformes. Auditar por LI type.
- **Discrepancia entre fuentes oficiales (resuelta)**: el [Q4 2025 reporting](https://support.google.com/displayvideo/answer/16666300) dice "Effective 2025" sin fecha; el [GMP capabilities updates](https://support.google.com/displayvideo/answer/16544983) (Aug 26 2025) dice "Estimated August 2026". Conflicto resuelto a favor de la fecha específica de la fuente canónica. Si en próximas verificaciones hay un announcement con fecha confirmada, ajustar.
- **Data Transfer files**: si se usan para reporting, los impression counts en files post-cambio ya están en begin-to-render. Para data histórica, los files pre-cambio están en on-download. No hay re-procesamiento.

## Para ampliar

- [GMP capabilities updates](https://support.google.com/displayvideo/answer/16544983) — fuente canónica con tabla old/new.
- [Q4 2025 reporting](https://support.google.com/displayvideo/answer/16666300) — confirmación "Effective 2025".
- [MRC accreditation standards](https://mediaratingcouncil.org/) — contexto del estándar.
