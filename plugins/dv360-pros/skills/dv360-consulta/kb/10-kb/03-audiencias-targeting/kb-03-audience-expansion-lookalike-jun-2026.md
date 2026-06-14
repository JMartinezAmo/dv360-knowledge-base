---
id: kb-03-audience-expansion-lookalike-jun-2026
area: 03-audiencias-targeting
title: "Audience expansion replaced by Lookalike audiences: manual migration required el 2026-06-15"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/17006423
    type: oficial
related: [kb-04-vac-deprecacion-demand-gen]
tags: [audience_expansion, lookalike, youtube_video_reach, video_view, jun_2026, manual_migration, fecha_futura]
---

# Audience expansion replaced by Lookalike audiences: manual migration required el 2026-06-15

**TL;DR** — A fecha **2026-06-15**, **Audience Expansion** está siendo reemplazado por **Lookalike audiences** para YouTube Video reach y Video view campaigns. Las settings existentes **NO migran automáticamente**; el advertiser debe **manualmente** aplicar Lookalike audiences a las campañas afectadas. Replacement is part of the Q2 2026 cleanup of legacy features.

> **Volatility: alta.** Cutover anunciado para 2026-06-15, ~3 días después de la fecha de esta nota. Estado de rollout no confirmado en master snapshot; requiere re-verificación en revisiones posteriores.

## Contexto

Audience Expansion era una feature de DV360 que permitía ampliar automáticamente el targeting de audiencias de first-party a lookalikes u otras audiencias similares. La funcionalidad ha sido redundante con Lookalike audiences, que es la feature canónica y más reciente. Google optó por **consolidar** en Lookalike, eliminando Audience Expansion.

## Detalle

**El cambio** ([Q2 2026](https://support.google.com/displayvideo/answer/17006423), May 22, 2026):

- **Audience Expansion replaced by Lookalike audiences** for:
  - **YouTube Video reach** campaigns.
  - **Video view** campaigns.
- **June 15, 2026**: must manually apply lookalike audiences to campaigns.
- **Importante**: existing settings will **not migrate automatically**. Must manually set up and apply new lookalike audiences to maintain audience reach.

**Cross-reference con VAC → Demand Gen** ([16062960](https://support.google.com/displayvideo/answer/16062960)):

- Demand Gen incluye Lookalike audiences como built-in feature.
- VAC no. La transición a Lookalike en migrated Demand Gen LIs debe ser parte del upgrade plan.

**Cross-reference con CCO deprecation** (Q3 2025, [16319827](https://support.google.com/displayvideo/answer/16319827)):

- CCO deprecation (Sep 1, 2025) es un cambio paralelo: PG deals ya no se pueden añadir a multiple LIs. Ambos son parte de la simplificación general de superficies.

## Gotchas

- **No hay auto-migration**. Si tienes campañas YouTube Video reach o Video view que dependían de Audience Expansion, el reach puede **caer abruptamente** post-Jun 15, 2026, a menos que Lookalike esté configurado. Plan de mitigación: configurar Lookalike **antes** del cutover.
- **Lookalike audiences no son equivalentes 1:1 con Audience Expansion**. La segmentación resultante puede ser distinta. Esperar resultados de audiencia **diferentes** tras la migración, no iguales.
- **El cutover cae cerca de otros deadlines críticos** (Jun 15 2026 = ~3 meses después del VAC pause Feb 28 2026). Acumular riesgo: si la migración VAC→Demand Gen no estaba completa, el cambio de Audience Expansion complica más.
- **No documentado si la deprecation aplica también a LI types fuera de YouTube Video reach y Video view**. Asumir que **no** hasta confirmación oficial; los otros LI types siguen con Audience Expansion.
- **El reemplazo coincide con el bid strategy alignment** (Q2 2026, Aug 12, 2026). Acumulación de cambios Q2-Q3 2026: Audience Expansion Jun 15, Floodlight/IAR instant Jun 2026, creative rotation Aug 12. **Q3 2026 va a ser un periodo de validación intensivo** para integraciones.

## Para ampliar

- [Q2 2026 updates](https://support.google.com/displayvideo/answer/17006423) — fuente canónica del cambio.
- [Announcement VAC → Demand Gen](https://support.google.com/displayvideo/answer/16062960) — Lookalike audiences como feature de Demand Gen.
- [Lookalike audiences docs](https://support.google.com/displayvideo/answer/7126634) — base canónica.
