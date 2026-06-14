---
id: kb-05-bid-multiplier-fixed-bidding-deprecation
area: 05-bidding-optimizacion
title: "Bid multiplier for fixed bidding deprecation May 2025: migrate a custom bidding"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/15874746
    type: oficial
related: [kb-05-custom-bidding-rules-scripts-overview, kb-07-api-v4-deprecaciones-activas, kb-01-bid-strategy-herencia-io-li]
tags: [bid_multiplier, fixed_bidding, deprecation, custom_bidding, may_2025, q1_2025, automated_bidding, migration]
---

# Bid multiplier for fixed bidding deprecation May 2025: migrate a custom bidding

**TL;DR** — A fecha **May 2025** ([Q1 2025 reporting announcement](https://support.google.com/displayvideo/answer/15874746)), el **Bid Multiplier for Fixed Bidding strategies está deprecated** en DV360. La acción recomendada es **migrar a Custom Bidding** ([kb-05-custom-bidding-rules-scripts-overview](kb-05-custom-bidding-rules-scripts-overview)) para implementar bid multipliers functionality. Conecta con la deprecation de targeting/inventory source en IO/Campaign levels (ejecutada Q1 2026, [kb-01-io-targeting-consolidacion-2026](../01-estructura-campana/kb-01-io-targeting-consolidacion-2026)) y con la deprecation de lifetime frequency caps (Feb 28, 2025, [kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)) — la "limpieza de features de bajo uso" de Q1 2025.

## Contexto

DV360 ha ejecutado una limpieza sistemática de features de bajo uso en Q1 2025. La deprecation del Bid Multiplier for Fixed Bidding es parte de este barrido: el feature tenía adoption limitada y competía con Custom Bidding (más flexible, más potente). La migración es directa: usar Custom Bidding scripts para implementar la lógica equivalente.

## Detalle

**El cambio** ([15874746](https://support.google.com/displayvideo/answer/15874746)):

- **Bid Multiplier for Fixed Bidding Strategies deprecated**.
- **Estimated: May 2025**.
- **Action**: customers should start using **custom bidding** to implement bid multipliers going forward.

**Qué era el feature**:
- Bid Multiplier permitía a advertisers aplicar un multiplier (e.g., 1.5x, 2x) sobre el bid fijo en ciertos contextos (geo, audience, daypart).
- Útil cuando tenías un fixed bid base y querías pujar más en segments de mayor valor sin cambiar el bid strategy a automated.
- Era una solución "manual + simple" para lo que Custom Bidding hace con scripts.

**Por qué se deprecó**:
- Adoption limitada.
- Custom Bidding es más flexible (scripts, rules, goal-based).
- Mantener ambos aumenta surface area y confusión.
- Google prefiere consolidar en Custom Bidding.

**Migración a Custom Bidding** ([9723477](https://support.google.com/displayvideo/answer/9723477), [9728993](https://support.google.com/displayvideo/answer/9728993)):

- **Custom Bidding Goals**: weighted values con impression data. Útil para brand optimization.
- **Custom Bidding Scripts**: lógica programática en DV360 script language. Más flexible.
- **Setup workflow** ([9728993](https://support.google.com/displayvideo/answer/9728993)):
  1. Navigate to Partner o Advertiser → **Resources** → **Custom Bidding** → **New Algorithm**.
  2. Enter name para el custom bid algorithm.
  3. Escribir el script (referencia: [Custom bidding script reference](https://support.google.com/displayvideo/answer/11967043)).
  4. **Test** con sample de 10,000 impressions → revisar distribution of scores.
  5. Create. Procesa en ~20 minutos.
  6. Assign a active LI para activar.

**Limitaciones críticas de Custom Bidding** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

> "Custom bidding isn't available on YouTube, Programmatic Guaranteed, and Demand Gen inventory."

- **No YouTube**: si tu bid multiplier estaba en YouTube & partners LIs, **Custom Bidding no es drop-in replacement**. Necesitas re-evaluar la bid strategy.
- **No Programmatic Guaranteed**: PG tiene su propio pacing/reservation, no acepta Custom Bidding.
- **No Demand Gen**: Demand Gen es nuevo LI type, no tiene Custom Bidding integration.
- **Solo funciona en open auction, PMP, preferred deals, non-guaranteed inventory**.

**Training data requirements** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

| Requirement Type | Custom Bidding Goals | Custom Bidding Scripts |
|---|---|---|
| **Per advertiser** | At least 10,000 scored impressions AND minimum 500 positively scored impressions | A minimum of 500 positively scored impressions |
| **Per line item** | At least 50 positively scored impressions; impression values must be > 0 and in range of 0.000001–1,000,000; Google Analytics goals require clicks | At least 50 positively scored impressions |

**Algorithm status states** ([9723477](https://support.google.com/displayvideo/answer/9723477)):

- **Training**: model aprendiendo. ⚠️ **Assigning untrained model to live campaign will stop spending**.
- **Insufficient data**: model sin mínimo data. Pausing 30+ days resets requirements. Model takes 1-3 days to train after meeting requirements.
- **Ready**: model trained, ready to use. Must assign a active LI para prevent suspension.
- **Suspended**: model stops training with new data if **no spend for 21 days**. Reactivate assigning to active LI/IO with future budgets within 21 days.
- **Active**: model en active campaign, continuously optimizing.

**Connection con conversion alignment (April 1, 2025)** ([16041013](https://support.google.com/displayvideo/answer/16041013)):

- **Starting April 1, 2025**, conversion alignment will be enforced between custom bidding y line item settings.
- Si un IO o LI usa custom bidding with rules, DV360 will ensure conversion settings match.
- **Impact positivo en performance**, especialmente con enhanced automation.
- **Reporting impact**: tracking de conversions consistentes entre CB y LI.
- **Acción**: ensure alignment entre conversions across custom bidding y line item settings.

**Cross-reference con otras deprecations Q1 2025**:

- **Lifetime frequency cap deprecation Feb 28, 2025** ([kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)) — max 30 días.
- **Targeting & inventory source settings removal en IO/Campaign** (announced Q1 2025, executed Q1 2026, [kb-01-io-targeting-consolidacion-2026](../01-estructura-campana/kb-01-io-targeting-consolidacion-2026)).
- **YouTube Trueview IAR deprecation Mar 1, 2025**.
- **YouTube PG/GRP/Gmail reports deprecation May 2025**.
- **Data-driven creatives, Audio Mixer sunset Mar 26, 2025**.
- **Manual tag wrapping deactivation Mar 31, 2025**.
- **ACS sunset Mar 25, 2025**.

**Patrón**: Q1 2025 announcement tiene 8+ deprecations. La deprecation del Bid Multiplier es parte de un barrido mayor de features legacy / bajo uso / reemplazables.

## Gotchas

- **"Action" no es "automatic migration"**: customers deben migrar manualmente. Si no lo hacen, los LIs con Bid Multiplier fixed bidding pueden fallar en serving o perder optimization logic.
- **Custom Bidding no es drop-in replacement para YouTube & partners LIs**: si tu bid multiplier estaba en YT & partners, necesitas re-evaluar. No hay Custom Bidding en YouTube. **Workaround**: Automated Bidding (Maximize conversions, tCPA) en su lugar.
- **El modelo de Custom Bidding necesita tiempo de training**: si assignas a un LI en vivo, el model está "untrained" y **stop spending** ([9723477](https://support.google.com/displayvideo/answer/9723477)). Planear training phase antes de campaigns críticas.
- **21-day suspension rule**: si el LI/IO no tiene spend por 21 días, el model se suspende. Campaigns estacionales con gaps largos son vulnerables.
- **Pausing 30+ days resets training data**: si pausas el LI por más de 30 días, el model pierde su training history. **Acción**: mantener el LI activo o re-evaluar.
- **"Conversion alignment" (Apr 1, 2025)** puede romper workflows que tenían custom bidding con conversion X y LI con conversion Y. **Auditar** antes del April 1.
- **Custom Bidding Scripts** requieren conocimiento de la DV360 script language. No es SQL ni Python — es un DSL propietario. Planear training del equipo.
- **Test con 10,000 impressions**: el test scoring da un distribution chart, no accuracy metrics reales. **No se puede predecir production performance** con precisión.
- **Reporting de custom bidding** muestra score distribution pero no "winning rate" ni "lift vs control". Requiere análisis manual externo.

## Para ampliar

- [Q1 2025 reporting updates](https://support.google.com/displayvideo/answer/15874746) — fuente canónica de la deprecation.
- [Custom bidding overview](https://support.google.com/displayvideo/answer/9723477) — feature overview.
- [Create and use a custom bidding script](https://support.google.com/displayvideo/answer/9728993) — workflow script.
- [Conversion alignment for custom bidding](https://support.google.com/displayvideo/answer/16041013) — Apr 1, 2025 enforcement.
- [Custom bidding script reference](https://support.google.com/displayvideo/answer/11967043) — syntax del DSL.
- [Automated bid strategies](https://support.google.com/displayvideo/answer/2997422) — alternativa a custom bidding.
- [Deprecations activas API v4](../07-api-sdf-automatizacion/kb-07-api-v4-deprecaciones-activas) — contexto de deprecations.
