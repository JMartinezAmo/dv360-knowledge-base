---
id: kb-05-lifetime-frequency-cap-deprecation-feb-2025
area: 05-bidding-optimizacion
title: "Lifetime frequency cap deprecation Feb 28, 2025: max 30 días, DV360 auto-reduce caps existentes"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/15874746
    type: oficial
related: [kb-01-frecuencia-caps-jerarquia, kb-05-bid-multiplier-fixed-bidding-deprecation, kb-01-pacing-asap-even-flight]
tags: [frequency_cap, lifetime, deprecation, feb_2025, 30_days, auto_reduce, evergreen, action_required, q1_2025]
---

# Lifetime frequency cap deprecation Feb 28, 2025: max 30 días, DV360 auto-reduce caps existentes

**TL;DR** — A fecha **Feb 28, 2025** ([Q1 2025 reporting announcement](https://support.google.com/displayvideo/answer/15874746)), los **Lifetime frequency caps están deprecated** en DV360. **Maximum 30 días** para todos los inventory types (incluyendo YouTube). **DV360 automáticamente reduce** los caps existentes de los advertisers si no se ajustan manualmente antes del Feb 28. Aplica a Campaign, IO, y LI level frequency caps. Conecta con [kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia).

## Contexto

"Frequency cap" en DV360 tiene dos dimensiones: el número de impressions por usuario por período, y la duración del período. Antes de Feb 2025, se podía configurar "lifetime" (sin fin temporal — el cap se mantenía hasta el final de la historia del usuario). Esto generaba caps absurdos en campaigns evergreen y complicaba la consistencia cross-publisher. La deprecation de lifetime caps simplifica el modelo a un máximo de 30 días.

## Detalle

**El cambio** ([15874746](https://support.google.com/displayvideo/answer/15874746), Estimated Feb 28, 2025):

- **Lifetime frequency caps deprecated**.
- **Maximum 30 días** across all inventory types, **including YouTube**.
- **Action required before Feb 28, 2025**: adjust frequency settings at the campaign, insertion order, and line item levels.
- **After Feb 28, 2025**: Display & Video 360 will **automatically reduce** affected advertiser frequency caps.

**Niveles afectados**:
- Campaign-level frequency caps.
- Insertion Order-level frequency caps.
- Line Item-level frequency caps.

**Operativa del auto-reduce**:
- DV360 detecta advertisers con caps >30 días.
- Reduce automáticamente al cap equivalente más cercano ≤30 días.
- **No avisa** antes de reducir (silencioso).
- **No preserva** la intención original (e.g., un cap "lifetime 5 impressions" puede pasar a "30 days 5 impressions" — pero si el cap era "lifetime 1 impression", puede pasar a "30 days 1 impression" que es **más restrictivo**).

**Por qué importa**:

- **Campaigns evergreen**: cualquier LI con cap "lifetime" se reduce a 30 días. Después de 30 días desde la primera impression, **el cap se resetea** y el usuario puede volver a ver ads. Esto cambia el delivery pattern a largo plazo.
- **Reporting**: comparativas pre/post Feb 28, 2025 en frecuencia promedio pueden mostrar cambios por la nueva window, no por cambio de behavior del usuario.
- **Frequency caps cross-IO**: si tu cap era "lifetime X" en el campaign level, afecta a todos los IOs. Después del auto-reduce, el cap es "30 days X" — más restrictivo que el original si X es alto.

**Connection con YouTube one-way frequency counter** ([kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)):

- YouTube one-way counter incrementa con cada impression YouTube & partners.
- Pre-Feb 2025: counter era effectively "lifetime" si el cap era lifetime.
- Post-Feb 2025: counter resetea cada 30 días (con el cap).
- **Practical effect**: usuarios pueden recibir más impressions YouTube (cap resetea) vs pre-cambio (cap lifetime acumulaba).

**Connection con PG deals "best effort" en campaign cap** ([kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)):

- PG deals con campaign cap = "best effort" (prioriza contrato).
- Si el campaign cap era "lifetime" pre-Feb 2025 y se reduce a 30 días, **PG deals pueden tener más flexibility** post-reduce (cap resetea cada 30 días, dando más room para fulfillment).

**Cross-reference con otras Q1 2025 deprecations** ([kb-05-bid-multiplier-fixed-bidding-deprecation](kb-05-bid-multiplier-fixed-bidding-deprecation)):

- Bid Multiplier for Fixed Bidding May 2025.
- YouTube Trueview IAR deprecation Mar 1, 2025.
- YouTube PG/GRP/Gmail reports May 2025.
- Data-driven creatives, Audio Mixer Mar 26, 2025.
- Manual tag wrapping Mar 31, 2025.
- ACS Mar 25, 2025.

## Gotchas

- **El auto-reduce es silencioso**: DV360 no avisa que redujo el cap. Si tu cap era "lifetime 5" y se reduce a "30 days 5", el serving puede cambiar sin error visible. **Monitorear** post-Feb 28, 2025.
- **El cap auto-reduce es "downward only"**: nunca aumenta. Si tu cap era "lifetime 1" se reduce a "30 days 1" (equivalente). Si era "lifetime 100", se reduce a "30 days 100" (también equivalente). No hay creatividad en el mapping.
- **Evergreen campaigns son las más afectadas**: cualquier campaign activo pre-Feb 28, 2025 con lifetime cap se reduce. Esto cambia el reach/frequency dynamics a largo plazo.
- **El 30-day window es estricto**: si necesitas un cap de 60 días, no hay forma legítima. **Custom workaround**: combination de caps en niveles diferentes (e.g., campaign 30 + LI 10 = effective más restrictivo).
- **Frequency cap reaching tracking**: si tienes dashboards que rastrean "lifetime cap hits", **actualízalos** a "30-day rolling cap hits". Métrica anterior no aplica.
- **Q1 2025 announcement listó la deprecation Estimated Feb 28, 2025, pero la ejecución real fue**: el announcement dijo "Estimated", la ejecución fue Feb 28. La fecha es firme.
- **Lifetime cap deprecation aplica también a CTV y mobile app inventory**: no es solo YouTube. Aplica a todos los inventory types.
- **Customer Match audience lifetime duration es diferente** ([kb-03-customer-match-setup-limites](../03-audiencias-targeting/kb-03-customer-match-setup-limites)): la membership duration de Customer Match es 540 días, no confundir con frequency cap lifetime. La deprecation NO afecta membership de CM lists.
- **Custom Bidding models** con pause 30+ días resetean training data ([kb-05-bid-multiplier-fixed-bidding-deprecation](kb-05-bid-multiplier-fixed-bidding-deprecation)): si tu custom bidding model depende de impression data que cruza el cap window, el reset puede afectar performance.
- **Frequency cap es per-user**: post-cambio, "30 days" significa rolling 30 days desde la impression actual. No es "el mes natural" — es rolling window.

## Para ampliar

- [Q1 2025 reporting updates](https://support.google.com/displayvideo/answer/15874746) — fuente canónica de la deprecation.
- [Manage frequency with frequency caps](https://support.google.com/displayvideo/answer/2696786) — referencia completa de frequency caps.
- [Frequency caps jerárquicos](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia) — nota completa con jerarquía.
- [Bid multiplier deprecation](kb-05-bid-multiplier-fixed-bidding-deprecation) — Q1 2025 cleanup pattern.
- [Pacing ASAP vs Even](../01-estructura-campana/kb-01-pacing-asap-even-flight) — interacción con frequency caps.
