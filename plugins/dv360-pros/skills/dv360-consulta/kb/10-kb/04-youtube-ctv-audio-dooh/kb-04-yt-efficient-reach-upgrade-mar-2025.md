---
id: kb-04-yt-efficient-reach-upgrade-mar-2025
area: 04-youtube-ctv-audio-dooh
title: "YouTube & partners efficient reach line items: default a todos los formatos, restrictions en SDF/duplication"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16030445
    type: oficial
related: [kb-04-vac-deprecacion-demand-gen]
tags: [youtube, efficient_reach, skippable, bumper, shorts, in_feed, sdf, duplication, mar_2025]
---

# YouTube & partners efficient reach line items: default a todos los formatos, restrictions en SDF/duplication

**TL;DR** — A partir de **mid-March 2025**, los YouTube & partners **efficient reach LIs** soportan **todos los efficient reach ad formats por default** (skippable, bumper, Shorts, in-feed). **Ya no se permite crear nuevos efficient reach LIs usando solo in-stream skippable y bumper ads** vía SDF upload o duplication. Los LIs existentes con solo skippable+bumper **no se duplican** durante IO/campaign-level duplication. Los LIs ya en producción siguen corriendo.

## Contexto

El formato efficient reach está pensado para campañas de YouTube orientadas a awareness con mix de formatos. Hasta marzo 2025, era posible crear LIs restringidos a skippable+bumper (los más usados para reach). Google cambió el default para ampliar el reach potencial automáticamente y reservar la restricción a escenarios donde se opta explícitamente.

## Detalle

**Cambios** ([announcement 16030445](https://support.google.com/displayvideo/answer/16030445), March 3 2025 edition):

- **Default behavior change**: new YouTube & partners efficient reach LIs now support all available efficient reach ad formats (skippable, bumper, Shorts & in-feed) **by default**, expanding potential reach.
- **Restriction removal**: starting **mid-March 2025**, DV360 will **no longer support creation** of new efficient reach LIs using **only** in-stream skippable and bumper ads through:
  - Structured Data File upload, OR
  - Line item duplication.
- **Duplication impact**: LIs usando solo in-stream skippable y bumper ads **no serán duplicados** durante IO/campaign-level duplication actions. Es decir, si duplicas una campaña que incluye este tipo de LI, ese LI se omite silenciosamente.
- **Existing LIs**: siguen corriendo sin cambios.
- **Opt-out per format**: users can still opt out of specific formats when constructing a LI (la granularidad se mantiene, lo que cambia es el default).

**Migración práctica**:

- Si tienes un efficient reach LI solo-skippable+bumper **y necesitas duplicarlo**, primero actualiza el LI a incluir los otros formatos, o créalo desde cero con la nueva config.
- Si tienes una campaña que se duplica periódicamente y depende de un efficient reach LI skippable+bumper, el duplicado perderá ese LI silenciosamente. **Bug-hunt**: auditar después de cada ciclo de duplication.

## Gotchas

- **El comportamiento de no-duplicación es silencioso**: el UI/API no avisa que se omitió el LI. Solo se nota porque el duplicado tiene menos LIs de los esperados. Riesgo: reporting incompleto sin error visible.
- **SDF workflows son los más afectados**: scripts que generan LIs via SDF con default `skippable+bumper only` fallarán. Hay que actualizar el template para incluir todos los formatos o marcar opt-outs explícitos.
- **El cambio es permanente**: no hay "rollback" planificado. Adaptarse al default ampliado.
- **Opt-out sigue siendo posible**: para campañas que necesiten la restricción a skippable+bumper (ej. creative limited), el opt-out per format al construir el LI sigue funcionando. No es un feature removal, es un default change.

## Para ampliar

- [March 3 2025 edition](https://support.google.com/displayvideo/answer/16030445) — fuente canónica del cambio.
- [YouTube & partners line item docs](https://support.google.com/displayvideo/answer/9207020) — base canónica del LI type.
