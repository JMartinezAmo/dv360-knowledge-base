---
id: kb-01-frecuencia-caps-jerarquia
area: 01-estructura-campana
title: "Frequency caps en DV360: jerarquía Campaign/IO/LI, comportamiento por inventory type, y límite de 30 días (post-Feb 2025 deprecation)"
status: verified
confidence: alta
volatility: media
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/2696786
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15874746
    type: oficial
related: [kb-01-jerarquia-partner-advertiser-campaign-io-li, kb-07-api-v4-deprecaciones-activas]
tags: [frequency_cap, caps, jerarquia, campaign, insertion_order, line_item, youtube, ctv, lifetime_cap, 30_days]
---

# Frequency caps en DV360: jerarquía Campaign/IO/LI, comportamiento por inventory type, y límite de 30 días (post-Feb 2025 deprecation)

**TL;DR** — Frequency caps en DV360 se pueden aplicar a **Campaign, IO, y LI**. La regla es **"most restrictive wins at any level"** — si cualquier nivel toca su cap, el serving se detiene. **Desde Feb 28 2025**, los **lifetime frequency caps fueron deprecados**; el máximo es **30 días** para todos los inventory types (incluyendo YouTube). YouTube usa un **one-way frequency counter** (todo LI YouTube & partners incrementa el contador para todas las entidades superiores). CTV y mobile apps funcionan cross-device si pasan device IDs en la bid request.

## Contexto

Frequency caps son la herramienta principal de brand safety / user experience: limitan cuántas veces un usuario ve el anuncio en una ventana temporal. Entender la jerarquía y el comportamiento por inventory type es crítico para que la campaña entregue como se espera — un cap mal calibrado puede dejar toda una campaña sin servir.

## Detalle

**Jerarquía** ([Manage frequency with frequency caps](https://support.google.com/displayvideo/answer/2696786)):
- **Campaign-level**: caps aplicables a todos los IOs y LIs del campaign. **Cross-IO**: working entre múltiples IOs.
- **IO-level**: caps aplicables a todos los LIs del IO.
- **LI-level**: cap específico del LI.
- **Regla**: "serving will stop once the first cap at any level (campaign, insertion order, or line item) is reached". Es decir, **el más restrictivo gana** en cada momento.

**Set up**:
- Campaign frequency cap → campaign settings.
- IO/LI frequency cap → tab "Details".
- Se aplican cross-inventory type: web, app, CTV, mobile, desktop, specific publishers.

**Cross-inventory-type measurement**:
- DV360 usa **modeling + available identifiers** para aplicar caps cross-inventory:
  - Publisher provided IDs (PPID).
  - Exchange provided IDs (EPID).
  - Identifiers for Advertising (IFA).

**Comportamiento por inventory type** ([2696786](https://support.google.com/displayvideo/answer/2696786)):

| Inventory Type | Cómo funciona el cap |
|----------------|----------------------|
| **YouTube & partners auction / Non-Guaranteed Instant Deals** | **Fully respected** at LI/IO/Campaign levels. System prioriza frequency constraints sobre delivery volume. LI stops serving when cap met. Impressions de OTROS LIs YouTube & partners cuentan hacia el cap. |
| **YouTube Programmatic Guaranteed (Instant Deals)** | LI y IO caps: fully respected (cuenta en forecasting/reservation). **Campaign caps: "best effort"** — el sistema prioriza cumplir el contrato de reservation; si el cap se cumple, puede continuar sirviendo para cumplir el spend/volume requirement. |
| **Mobile apps** | Cross-app en el mismo device iOS/Android si device ID o PPID está en la bid request. |
| **Audio** | Funciona si device ID o PPID está en la bid request. |
| **Connected TV** | Cross-CTV-app en el mismo device si IFA (PPID, EPID/SSPID, SESSIONID) está en la bid request. Alineado con [IAB OTT IFA Guidelines](https://iabtechlab.com/wp-content/uploads/2018/12/OTT-IFA-guidelines.final_Dec2018.pdf). **Si IFA no está disponible, las impressions se excluyen** del LI que usa cap. |
| **Programmatic Guaranteed (general)** | Puede pasar en impressions una vez que el cap del campaign se cumple. Prioriza cumplir el spend del deal, luego optimiza hacia el cap. |
| **Mix Guaranteed + Non-Guaranteed** | Cuando se alcanza el cap del campaign, el LI **non-guaranteed/auction para inmediatamente**; el LI **guaranteed se optimiza a parar** solo si el contract se puede cumplir sin esas impressions. |

**Share of Voice / Sponsorships / Masthead**:
- **Sponsorships (shared ownership)**: solo permite daily frequency caps con **min value 3 per day**.
- **Sponsorships (full ownership)**: no permite frequency caps.
- **Masthead (CPH)**: caps de niveles superiores **no se aplican** (compras 100% de impressions de Masthead en una hora específica). Puedes opt-in a LI-level cap, pero esto **aumenta tu CPM efectivo**.

**One-way frequency counter (YouTube)**:
- "Every impression served by any YouTube & partners LI **increments** the frequency counter for all higher-level entities".
- En la práctica: si un usuario ve un anuncio en LI A, ese "veces" cuenta para el cap del IO, del Campaign, y de cualquier otro LI YouTube & partners.

**Lifetime cap deprecation (Feb 28 2025)** ([Q1 2025 reporting](https://support.google.com/displayvideo/answer/15874746)):
- **Lifetime frequency caps deprecated**.
- **Maximum 30 days** para todos los inventory types (incluyendo YouTube).
- DV360 **auto-reduce** los caps de advertisers afectados si no se ajustan manualmente antes de Feb 28, 2025.

**Added Reach Measurement**:
- Cuando se set un cap de campaign, se puede medir el número de additional users reached **gracias al cap** (i.e., usuarios que no habrían visto el ad sin el cap). Feature llamada "Added Reach Measurement for campaigns".

## Gotchas

- **Cross-IO caps a nivel campaign son poderosos pero peligrosos**: un cap de campaign puede hacer que un IO con menos presupuesto deje de servir antes de lo esperado, "robando" impressions a otro IO con más budget.
- **PG deal + campaign cap = "best effort"**: si el deal es grande y el cap del campaign es agresivo, el deal puede no cumplir su spend target. **No es bug**, es diseño — el contrato tiene prioridad. **Mitigación**: usar cap de LI o IO en lugar de campaign para deals grandes.
- **YouTube one-way counter**: si tienes 2 LIs YouTube en el mismo IO con caps LI-level de 5/día cada uno, el usuario solo verá 5/día en total (no 10). Esto es contraintuitivo — un LI con cap 5 "gasta" impressions del otro LI.
- **CTV sin IFA = impressions se excluyen**: en CTV, si el environment no pasa IFA en la bid request (ej. algunos publishers CTV menores), el LI con cap simplemente no sirve. Validar con publishers críticos.
- **Lifetime cap deprecation tiene un cutoff implícito**: si un LI con lifetime cap >30d está activo, DV360 lo reduce automáticamente. Verificar manualmente que la reducción no rompe campañas evergreen.
- **Masthead cap opt-in sube CPM**: el cap a nivel LI para Masthead es un trade-off de reach vs frequency control. El "CPM efectivo" sube porque reduces el fill garantizado.
- **Cross-device en CTV no funciona** sin device ID: un usuario en 2 TVs diferentes cuenta como 2. Esto es intencional (household-level vs individual-level), pero confunde a advertisers que asumen cross-device dedup.
- **Dayparting + frequency cap**: se aplican ambos, en paralelo. Si el cap es 5/día y dayparting corta el delivery a 4 horas/día, el cap real efectivo puede ser menor a 5 (porque el usuario solo ve en esas 4 horas).

## Para ampliar

- [Manage frequency with frequency caps](https://support.google.com/displayvideo/answer/2696786) — fuente canónica con tabla detallada por inventory type.
- [Q1 2025 reporting](https://support.google.com/displayvideo/answer/15874746) — lifetime cap deprecation announcement.
- [Added Reach Measurement for campaigns](https://support.google.com/displayvideo/answer/2696786) — sección dentro de la doc principal.
- [IAB OTT IFA Guidelines](https://iabtechlab.com/wp-content/uploads/2018/12/OTT-IFA-guidelines.final_Dec2018.pdf) — estándar CTV IFA.
