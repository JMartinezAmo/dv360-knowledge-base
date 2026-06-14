---
id: kb-05-optimized-targeting-bug-fix
area: 05-bidding-optimizacion
title: "Bug fix Feb 17, 2026: optimized targeting con bid strategies incompatibles se rechaza o auto-fija a false"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
related: [kb-07-api-v4-estado]
tags: [optimized_targeting, bid_strategy, bug_fix, targetingExpansion, enableOptimizedTargeting, feb_2026, api_v4]
---

# Bug fix Feb 17, 2026: optimized targeting con bid strategies incompatibles se rechaza o auto-fija a false

**TL;DR** — A fecha **Feb 17, 2026** ([release notes](https://developers.google.com/display-video/api/release-notes)), se fixó un bug que permitía line items con `targetingExpansion.enableOptimizedTargeting = true` heredando **bid strategies incompatibles** del insertion order. Nueva behaviour: (1) **rechaza** requests que intenten set `enableOptimizedTargeting = true` con bid strategy incompatible; (2) al actualizar IO's `bidStrategy` a incompatible, **auto-set** `enableOptimizedTargeting = false` en LIs heredando.

## Contexto

Optimized targeting es una feature que permite a DV360 expandir automáticamente el targeting de un LI para mejorar rendimiento. Algunas bid strategies (ej. fixed bidding con budgets estrictos, algunas strategies manuales) no son compatibles con esta expansión. El bug dejaba al advertiser configurar optimized targeting sin validar la bid strategy del IO padre.

## Detalle

**El bug**:

> Prior to this update, a line item could have its `targetingExpansion.enableOptimizedTargeting` field set to `true` while inheriting an incompatible bid strategy from its insertion order.

**El fix** ([release notes 2026-02-17](https://developers.google.com/display-video/api/release-notes)):

- **Reject requests** que set `targetingExpansion.enableOptimizedTargeting = true` si hereda incompatible bid strategy.
- **Al actualizar IO's `bidStrategy` a incompatible strategy**, auto-set `targetingExpansion.enableOptimizedTargeting = false` en LIs heredando.

**Compatibilidad de bid strategies** con optimized targeting: el release no lista explícitamente cuáles son compatibles. La doc canónica está en el [Help Center de optimized targeting](https://support.google.com/displayvideo/answer/9146778). Como referencia operativa, las strategies típicamente incompatibles son fixed bidding y algunas variantes de manual CPC/CPM sin optimization signals.

## Gotchas

- **El bug existed pre-Feb 17, 2026**, lo que significa que podía haber LIs en producción con la configuración inválida. El fix no corrige retroactivamente — solo previene nuevas configuraciones inválidas. **Acción**: auditar LIs existentes con `enableOptimizedTargeting = true` y verificar bid strategy heredada.
- **El auto-set a `false` en LIs hijos al cambiar el IO** es silencioso. Si un trader cambia la bid strategy del IO esperando mantener optimized targeting en los LIs hijos, **el cambio no se propaga como espera**. Documentar este comportamiento.
- **Fixed bidding y optimized targeting son explícitamente incompatibles**. Si un workflow dependía de fixed bidding + optimized targeting (funcional bajo el bug), hay que migrar a tCPA / tROAS / Maximize conversions para mantener la optimization.
- **El fix es en API v4**. Si el código está en v3, este release no aplica directamente, pero el comportamiento en producto (UI) sí.
- **No documentado si el fix genera event/audit log**. Si necesitas tracking de los auto-sets a `false`, puede que no haya visibility más allá de los valores en sí.

## Para ampliar

- [API Release Notes 2026-02-17](https://developers.google.com/display-video/api/release-notes) — fuente canónica del fix.
- [Optimized targeting docs](https://support.google.com/displayvideo/answer/9146778) — compatibilidad de bid strategies.
- [Q4 2025 reporting](https://support.google.com/displayvideo/answer/16666300) — optimized targeting update Sep 22, 2025 (auto budget allocation; contexto).
