---
id: kb-03-combined-audiences-bluekai-removal
area: 03-audiencias-targeting
title: "BlueKai removal en Combined Audiences DV360: Q1 2026 deprecation, action required, March 2026 hard cutover"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16923375
    type: oficial
related: [kb-01-io-targeting-consolidacion-2026, kb-01-eu-political-ads-declaracion]
tags: [bluekai, oracle, combined_audiences, q1_2026, deprecation, action_required, audience_logic, line_items_paused]
---

# BlueKai removal en Combined Audiences DV360: Q1 2026 deprecation, action required, March 2026 hard cutover

**TL;DR** — A fecha **Estimated March 2026** ([Q1 2026 announcement](https://support.google.com/displayvideo/answer/16923375)), DV360 **no longer supports BlueKai audiences dentro de Combined Audiences**. **Action required**: update affected line items para remover BlueKai legacy segments del audience logic. Si el advertiser no actualiza, **el product team pausará los LIs en March 2026** (hard cutover, no soft).

## Contexto

BlueKai (adquirida por Oracle en 2014) era una DMP third-party que DV360 integró nativamente como fuente de third-party data. Con los años, DV360 ha consolidado third-party data en providers como LiveRamp, Eyeota, Neustar/TransUnion (renombrado en [Q2 2026](https://support.google.com/displayvideo/answer/17006423)). BlueKai queda como legacy data con baja adoption, y Google está eliminándolo progresivamente.

## Detalle

**El cambio** ([Q1 2026 announcement](https://support.google.com/displayvideo/answer/16923375), Estimated March 2026):

> "Display & Video 360 no longer supports BlueKai audiences within Combined Audiences in Display & Video 360. You should update the affected line items to remove these legacy segments from your audience logic to ensure continued smooth delivery. If this isn't updated by the advertiser, the product team will make updates and pause line items in March 2026."

**Puntos clave**:

- **Scope limitado**: solo afecta BlueKai **dentro de Combined Audiences**. BlueKai fuera de Combined Audiences (como standalone audience) no está mencionado en este announcement. **Asumir deprecated también** hasta confirmación.
- **Action required del advertiser**: remover los BlueKai legacy segments del audience logic de los LIs afectados.
- **Hard cutover**: si el advertiser NO actualiza, **el product team pausará los LIs en March 2026**. No es soft — la acción es unilateral.
- **"Continued smooth delivery"**暗示 que sin actualizar, los LIs pueden dejar de entregar incluso antes de la pausa forzada (por ejemplo, si la lógica de targeting no puede resolverse sin BlueKai).

**Cómo identificar LIs afectados**:
- Buscar en el advertiser todos los LIs con Combined Audiences que incluyan BlueKai segments.
- El UI de DV360 probablemente muestra una warning o un flag en estos LIs (verificar en revisiones recientes).
- En SDF/API, buscar en `AssignedTargetingOption` referencias a BlueKai IDs en Combined Audiences.

**Migración práctica**:

1. **Auditar** todos los LIs del advertiser con targeting que incluya BlueKai (no solo Combined Audiences).
2. **Identificar la replacement**:
   - Si el advertiser tenía BlueKai para demographic / interest data, evaluar alternativas en:
     - **Google audiences** (Affinity, In-Market, Demographic) — built-in, sin coste.
     - **Third-party providers** activos en DV360 (LiveRamp, TransUnion, etc.) — verificar el catálogo en el UI.
     - **First-party data** (Customer Match, [kb-03-customer-match-setup-limites](kb-03-customer-match-setup-limites)) — si los BlueKai segments eran de first-party.
3. **Reemplazar BlueKai en el LI**:
   - Vía UI: editar el LI, abrir la sección de targeting, remover el BlueKai segment, añadir el replacement.
   - Vía SDF: en el file de LI, cambiar las references de BlueKai ID por los IDs de replacement.
4. **Testear** el LI con un budget pequeño antes de escalar — verificar que el delivery y el targeting funcionan como se espera.

**Cross-reference con el cambio Q1 2026 IO-level targeting** ([kb-01-io-targeting-consolidacion-2026](../01-estructura-campana/kb-01-io-targeting-consolidacion-2026)):

- Ambos cambios son Q1 2026 announcements.
- Ambos son **removals / consolidations** de superficies legacy.
- Ambos tienen "Estimated" timing.
- La acumulación de Q1 2026 changes (IO targeting removal Feb 23, BlueKai removal Mar, PG manual deprecation Mar) hace que **Q1 2026 sea un periodo de alto riesgo** para advertisers con integraciones o setups legacy.

**BlueKai historical context**:
- BlueKai fue una de las primeras DMPs integrated en DV360 (pre-2018).
- Adquirida por Oracle en 2014.
- Con los años, DV360 migró a **first-party data + Google audiences** como preferred approach.
- **LiveRamp** es la third-party data platform con más adoption en DV360 actualmente.
- **TransUnion** (ex-Neustar, renombrado en [Q2 2026](https://support.google.com/displayvideo/answer/17006423)) es otro third-party provider activo.

## Gotchas

- **"Action required" es un foot-gun silencioso**: si el advertiser no actúa, **el LI se pausa automáticamente en March 2026**. Esto no es un soft warning — es una hard cutover. La detección de "estoy afectado" requiere auditoría manual.
- **El scope de "Combined Audiences" puede ser confuso**: BlueKai como standalone audience puede seguir funcionando. Pero si está dentro de una Combined Audience (mezclado con otros segments), la Combined Audience puede **fallar al resolverse** sin el BlueKai component.
- **"Audience logic" implica que es la lógica de targeting, no solo la lista**: si tu LI tiene `(BlueKai_segment_A OR Google_Audience_B) AND Customer_Match_C`, remover BlueKai cambia la semántica. **No es drop-in replacement**.
- **Replacement no es 1:1**: si dependías de BlueKai para un nicho específico, Google Audiences o LiveRamp pueden no tener el equivalente exacto. **Validar el alcance** antes de reemplazar.
- **API v3 vs v4 parity**: este change aplica a ambas versiones. Si tu código está en v3, también tienes que actualizar.
- **Custom Bidding con BlueKai signals**: si tenías scripts de Custom Bidding que usaban BlueKai como signal, el signal desaparece. **Acción adicional**: re-evaluar el modelo de Custom Bidding.
- **Reporting histórico**: si tienes reports con BlueKai IDs, post-cutover, esos segments reportarán 0. **Archivar reports** pre-March 2026 si los necesitas.
- **SDF bulk operations**: si tus SDF uploads referencian BlueKai IDs, fallarán post-cutover. Validar los templates de SDF antes de March 2026.
- **"Will pause line items"** es ambiguo: ¿pausa inmediata del LI, o archive? **Asumir archive** (más conservador) — el LI deja de entregar y se mueve a "archived" status.
- **No hay announcement de BlueKai removal fuera de Combined Audiences**: el announcement es específico. **Asumir que BlueKai standalone también está deprecated** por consistencia, pero no confirmado oficialmente.

## Para ampliar

- [Q1 2026 announcement](https://support.google.com/displayvideo/answer/16923375) — fuente canónica de la deprecation.
- [Q2 2026 updates](https://support.google.com/displayvideo/answer/17006423) — AdAdvisor by Neustar → TransUnion rename, contexto de third-party data providers.
- [Audience targeting topic](https://support.google.com/displayvideo/topic/2726036) — overview de audiences en DV360.
- [LiveRamp docs](https://docs.liveramp.com/) — third-party data provider alternativo.
