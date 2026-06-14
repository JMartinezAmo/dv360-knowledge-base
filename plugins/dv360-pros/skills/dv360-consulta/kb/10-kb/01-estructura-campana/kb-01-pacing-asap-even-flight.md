---
id: kb-01-pacing-asap-even-flight
area: 01-estructura-campana
title: "Pacing en DV360: ASAP vs Even vs Ahead, en daily o flight, y comportamiento en PMP con inventario limitado"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/3114676
    type: oficial
  - url: https://support.google.com/displayvideo/answer/15323539
    type: oficial
related: [kb-01-jerarquia-partner-advertiser-campaign-io-li, kb-01-bid-strategy-herencia-io-li]
tags: [pacing, asap, even, ahead, flight, daily, hourly, budget, pmp, underspend, overspend]
---

# Pacing en DV360: ASAP vs Even vs Ahead, en daily o flight, y comportamiento en PMP con inventario limitado

**TL;DR** — DV360 ofrece **6 tipos de pacing** organizados en 2 ejes: **Daily (ASAP, Even)** y **Flight (ASAP, Even, Ahead)**. ASAP gasta 10× más rápido que Even dentro de la hora; Ahead pace al 120% del target prorrateado para garantir gasto total del flight. En **PMP con inventario limitado**, ASAP es la opción segura (puede underspend si Even y el inventario cae tarde); **Even** es arriesgado en este caso porque puede dejar presupuesto sin gastar. **Most restrictive flight rule** + **IO budget cap** aplican siempre.

## Contexto

Pacing determina cómo se distribuye el presupuesto a lo largo del tiempo. La elección impacta directamente la presión sobre el inventario: ASAP genera presión alta al inicio; Even distribuye uniforme; Ahead es una variante Even "con colchón". Para PMP / PG / Preferred Deals, donde el inventario tiene techo, la elección es crítica.

## Detalle

**Tipos de pacing** ([Set budgets and control your pacing](https://support.google.com/displayvideo/answer/3114676)):

| Pacing | Eje | Daily target | Hourly behavior | Caso de uso |
|--------|-----|--------------|------------------|-------------|
| **Daily ASAP** | Daily | Daily amount por advertiser | ASAP (10× "even" pacing) | Gastar daily budget rápido; targeting de inventario limitado |
| **Daily Even** | Daily | Daily amount por advertiser | Even (scaled to inventory) | Gasto diario consistente; asume inventario estable |
| **Flight ASAP** (LI level) | Flight | Entire remaining flight budget | ASAP (10× "even" pacing) | Gastar el budget del flight ASAP; no le importa el día |
| **Flight ASAP + "unlimited"** | Flight | Driven by IO settings | ASAP | Flight con budget unlimited; depende del IO |
| **Flight Even** (IO level) | Flight | Remaining flight budget ÷ days remaining | Even (scaled to inventory) | Gastar el flight uniformemente; riesgo underspend al final |
| **Flight Even** (LI level) | Flight | (Remaining flight budget ÷ hours remaining) × hours serving per day | Even | Igual pero a nivel LI |
| **Flight Ahead** | Flight | 1.2 × "Flight Even" daily target | Even (scaled to inventory) | Gastar 120% del target prorrateado; intenta garantizar el 100% del flight |

**Reglas críticas** ([3114676](https://support.google.com/displayvideo/answer/3114676)):

**1. IO budget cap = aggregate cap de LIs**
- Si IO budget = $500 y 3 LIs con $200 cada uno, el **gasto agregado no puede superar $500** aunque cada LI "tenga" $200.
- DV360 asigna proporcionalmente si el IO daily budget < suma de LI daily budgets.

**2. Most restrictive flight rule**
- El "days remaining" del IO se determina por el flight **más restrictivo** entre IO y LIs.
- Ejemplo: IO budget $1,000 con 30-day flight, contiene LI con 3-day flight → daily target = $1,000 / 3 días.
- **Recalculado diariamente** a medida que el LI entrega.

**3. Daily spent target = 120% del average**
- DV360 calcula daily spent target = budget remaining / days remaining.
- Cada día intenta gastar **hasta 120%** de ese target (lo que se llama "Flight Ahead behavior" incorporado en la mecánica).
- Si Day 1 underspend → Day 2 target se ajusta al alza (budget/days-remaining).

**4. Dayparting interaction**
- **Even-pacing LIs** afectados por dayparting: el pacing respeta los slots configured.
- **ASAP-pacing LIs** sin daily target, pero constrained por dayparting cuando aplica.

**5. Hourly pacing**
- "Even" pacing: rate at which money is spent within each hour a LI is active.
- "ASAP": 10× "even" — gasta el budget en una fracción del día.

**PMP / inventario limitado — recomendación práctica**:
- **ASAP** es la opción más segura para LIs en PMP/PG/Preferred donde el inventario tiene techo: intenta gastar lo antes posible antes de que el inventario se agote.
- **Even** puede underspend si el inventario cae tarde en el flight (la prorrateación asume disponibilidad uniforme, que no se cumple).
- **Ahead** (120% prorrateado) es un compromiso: intenta gastar 100% del flight pero aceptando un día overspend al 120%.

**Flight ASAP sigue disponible a nivel LI** ([announcement Q3 2024](https://support.google.com/displayvideo/answer/15323539)) — referencia histórica: "Flight ASAP will remain available at the line item level. Flight Ahead and Flight Even will remain at both the insertion order and line item levels."

## Gotchas

- **Recalculación diaria puede generar "stop-and-go"** si el LI alterna entre underspend y catch-up. En PMP con deals, esto puede manifestarse como fill irregular.
- **Hourly pacing = scaled to inventory**: si el inventario es muy bajo en una hora, el "Even" pacing no gasta aunque haya budget. Inversamente, si hay over-supply, el sistema no acelera más allá del "even" target.
- **IO budget cap puede "robar"** budget de LIs: si un LI tiene $200 budget y otro $200, pero el IO solo permite $300, ambos reciben ~$150 efectivos.
- **El most restrictive flight rule es contraintuitivo**: si un LI tiene flight 3 días y el IO tiene 30, el LI controla la velocidad del IO. Esto significa que un LI corto "consume" presupuesto del IO más rápido.
- **Dayparting + Even** puede sumar hasta generar **underspend** total si los slots de dayparting son pocos. Validar siempre.
- **No hay pacing "Ahead" puro a nivel de un solo día**: el 120% es la mecánica incorporada. Si quieres pacing conservador, usa Even + IO budget cap estricto.
- **El 120%** de Flight Ahead puede generar overspend contra el daily budget del IO si la mayoría del inventario está concentrada en pocas horas.

## Para ampliar

- [Set budgets and control your pacing](https://support.google.com/displayvideo/answer/3114676) — fuente canónica.
- [Trafficking updates September 2024](https://support.google.com/displayvideo/answer/15323539) — referencia a disponibilidad de pacing types por nivel.
- [Automatic budget allocation](https://support.google.com/displayvideo/answer/2956568) — feature que ajusta LI budgets automáticamente (no es pacing, pero interacciona).
