---
id: kb-07-sdf-partial-uploads
area: 07-api-sdf-automatizacion
title: "SDF partial uploads en DV360: Estimated May 2026, reduce processing times en bulk edits"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/17072174
    type: oficial
related: [kb-07-sdf-v10-estado]
tags: [sdf, partial_uploads, bulk_edit, line_items, fecha_futura]
---

# SDF partial uploads en DV360: Estimated May 2026, reduce processing times en bulk edits

**TL;DR** — A fecha 2026-06-12, la capacidad de **partial SDF uploads** para line items está **anunciada pero no completamente lanzada**: el announcement de Brand Partner Access (May 18, 2026) la lista como "Estimated May, 2026 — Expected in early May" pero el master snapshot de 2026-06-12 no confirma rollout. Esta nota documenta el cambio previsto y su impacto esperado en integraciones bulk.

> **Volatility: alta.** Es un cambio con fecha futura y estado de rollout no confirmado en el registro de releases. Requiere re-verificación en próximas revisiones.

## Contexto

Tradicionalmente, un upload SDF de line items exigía el fichero **completo**: si se quería cambiar un solo campo de un solo LI, había que re-enviar todas las columnas de ese LI. Esto penalizaba las integraciones de bulk edit (pequeños cambios sobre miles de LIs). Google anunció en mayo 2026 la posibilidad de subir **ficheros parciales** que contengan solo las columnas a actualizar.

## Detalle

**El cambio** ([announcement 17072174](https://support.google.com/displayvideo/answer/17072174), publicado 2026-05-18):

- Advertisers podrán subir SDFs de line items conteniendo **solo las columnas específicas que quieren actualizar**, en lugar del fichero completo.
- Expected in early May 2026.
- Beneficio declarado: **significantly reduces processing times** y **simplifies bulk campaign management** para line items.

**No confirmado en master snapshot**: el master snapshot de announcements (index 9210754) lista el announcement, pero el body de la página de detalle (answer 17072174) reza literalmente "Expected in early May" sin confirmación de rollout. La nota de release notes del 2026-06-10 (SDF v10) no menciona partial uploads.

**Acción operativa esperada en integraciones**:

- Pipelines que generan SDFs completos hoy deben estar preparados para enviar SDFs con subset de columnas. **Pero** sin un comportamiento confirmado del validador (¿qué columnas son obligatorias en un partial upload?), no se puede cambiar el código todavía.
- El cambio aplica solo a **line items** según el announcement, no a otros recursos (Campaign, IO, AdGroup). Esto es coherente con la afirmación de "simplifies bulk campaign management for line items".

## Gotchas

- **"Expected in early May" pero la KB está fechada 2026-06-12**: hay un gap de 5-6 semanas entre el "expected" y la fecha de esta nota. Sin verificación posterior confirmando el rollout, **el estado real es incierto**. Trátalo como **draft**, no como confirmed.
- **No hay documentación técnica del formato parcial** en el announcement. No se sabe si las columnas omitidas se asumen "leave as-is" o "reset to default". Esto es crítico para bulk edits.
- **Posible interacción con SDF v10**: la partial upload capability podría requerir v10 específicamente, o podría funcionar en versiones anteriores. Sin doc oficial, ambos escenarios son posibles.
- **No confundir con "partial ad group" o "partial insertion order"**: la nota del announcement es **explícitamente sobre line items**.

## Para ampliar

- [Announcement 17072174](https://support.google.com/displayvideo/answer/17072174) — fuente primaria.
- [SDF Format Documentation](https://developers.google.com/display-video/api/structured-data-file/format) — schema canónico (revisar si añaden nota sobre partial uploads).
- Próxima verificación mensual de api-release-notes: confirmar si la release del 2026-07-XX menciona partial uploads.
