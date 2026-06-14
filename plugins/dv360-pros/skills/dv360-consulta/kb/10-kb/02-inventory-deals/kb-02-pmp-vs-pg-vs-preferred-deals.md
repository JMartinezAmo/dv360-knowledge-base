---
id: kb-02-pmp-vs-pg-vs-preferred-deals
area: 02-inventory-deals
title: "Tipos de deals en DV360: Open Auction, Preferred Deal, Private Auction (PMP), Programmatic Guaranteed (PG)"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/7067656
    type: oficial
  - url: https://support.google.com/displayvideo/answer/6224774
    type: oficial
  - url: https://support.google.com/displayvideo/answer/2726009
    type: oficial
related: [kb-02-deals-troubleshooting-no-delivery, kb-07-api-v4-deprecaciones-activas, kb-02-pg-deal-deprecation-2026]
tags: [open_auction, preferred_deal, pmp, private_auction, programmatic_guaranteed, pg, deal, inventory_source, cpm, rfp]
---

# Tipos de deals en DV360: Open Auction, Preferred Deal, Private Auction (PMP), Programmatic Guaranteed (PG)

**TL;DR** — DV360 ofrece 4 mecanismos de compra de inventario: **Open Auction** (RTB estándar, sin deal), **Preferred Deal** (non-guaranteed fixed price, first-look), **Private Auction / PMP** (non-guaranteed, invited bidders en auction privada), y **Programmatic Guaranteed (PG)** (guaranteed, fixed price + fixed volume, contrato). Cada uno tiene un trade-off distinto de precio, control, riesgo de delivery, y automatización. **PG deprecó su creación manual en Q1 2026** (Deal Sync API exclusivo).

## Contexto

Elegir el tipo de deal correcto es la decisión estructural que más impacta el coste medio, el control de inventario, y la predictibilidad de delivery de una campaña. Comprar todo en open auction es lo más simple pero lo más caro y menos brand-safe; ir a PG es el opuesto. PMP y Preferred Deals son los puntos intermedios.

## Detalle

**Los 4 tipos** ([Inventory source targeting](https://support.google.com/displayvideo/answer/2726009), [Manage deals](https://support.google.com/displayvideo/answer/6224774), [Programmatic Guaranteed](https://support.google.com/displayvideo/answer/7067656)):

| Tipo | Guaranteed | Pricing | Acceso | Negociación | Inventario reservado |
|------|-----------|---------|--------|-------------|----------------------|
| **Open Auction** | No | Bid dinámico (second-price auction-like) | Cualquier LI en el exchange | No hay negociación | No |
| **Preferred Deal** | No | **Fixed price** por el publisher | Cualquier buyer con acceso al deal | No: el precio es fijo, first-come | No |
| **Private Auction / PMP** | No | Bid dinámico, pero **solo invited bidders** | Restringido (el publisher invita) | No: el publisher define la auction privada | No |
| **Programmatic Guaranteed (PG)** | **Sí** | **Fixed price + fixed volume/contract** | 1:1 entre buyer y publisher | **Sí**: RFP / proposal / counter-proposal / renegotiation | **Sí** (el publisher reserva) |

**Por tipo de LI / source setting**:
- Open auction: targeting = "Public Inventory" → exchange (open auction) o sub-exchange.
- Deals: targeting = "Deals and Packages" → el LI debe añadir el deal explícitamente al targeting.
- Si no se setea ningún inventory source targeting, el LI targeta **open auction en todos los enabled exchanges por default**. **Deals NO se targetan por default** — hay que añadirlos explícitamente.

**Programmatic Guaranteed (PG) — deep dive** ([7067656](https://support.google.com/displayvideo/answer/7067656)):

- **Enabling**: aceptar lower tier fee del Partner + habilitar Marketplace, o contactar DV360 support.
- **Negociación**:
  - **Publisher sends proposal** al buyer, o **buyer sends RFP** al publisher.
  - Proposals contienen inventory + proposed price. Se rebotan hasta acuerdo.
  - Workflow: send → review → counter-propose → accept.
  - **Renegotiate** post-firma si hace falta cambiar términos.
- **Configuration** (post-aceptación): en **Inventory > My Inventory > Action Required > Configure**. Automáticamente crea el **PG insertion order** en los advertisers seleccionados.
- **Advance inventory securing**: se puede aceptar el deal meses antes (incluso sin creative listo). Configurar 1-2 días antes del launch para evitar issues.
- **Contracted quantity**:
  - **Publishers controlan el pacing** (no el buyer).
  - Puede exceder el contracted quantity ligeramente (counting delays / simultaneous requests at cap).
  - **Solo el contracted amount aparece en la invoice del buyer**.
- **Pacing** controlado por el publisher; el buyer no puede acelerarlo.
- **Creative formats**: revisar [supported creative formats](https://support.google.com/authorizedbuyers/answer/3011898).
- **Audience targeting en PG deals**: ayuda a narrow who sees the ads (no es como LI targeting completo, pero permite exclusiones y first-party audiences).

**PG deprecation Q1 2026** (conecta con [kb-07-api-v4-deprecaciones-activas](../07-api-sdf-automatizacion/kb-07-api-v4-deprecaciones-activas)):
- **Manual creation deprecada** (Estimated March 2026). Deal Sync API es exclusivo.
- Existing manually-created PG deals unaffected.

**Preferred Deals vs PMP — diferencia operacional**:
- **Preferred Deal**: cualquier buyer puede comprar al fixed price; first-come first-served. Más simple, menos competition, pero precio fijo (no negocias).
- **PMP / Private Auction**: solo invited bidders compiten en auction privada. Precio es dinámico (cambia según bids), competition es limitada. Útil para publishers que quieren acceso exclusivo a un pool de buyers.
- **PMP vs Open Auction**: PMP suele tener **floor prices más altos** (publisher puede fijar floor mínimo) y **inventory más curado** (no todo el open inventory del exchange).

**Apps mediation partners** (mención específica del announcement 2726009):
- Custom integrations con third-party app mediation partners dan más inventory y signals.
- Targeted via Public Inventory en partner/IO/LI settings.
- Reporting: asssess performance por partner.

**Grouping / Inventory packages** ([6224774](https://support.google.com/displayvideo/answer/6224774)):
- **Deal groups**: agrupan deals para easier management y bulk targeting.
- **Inventory packages**: paquetes de inventory curados, targeted via "Deals and Packages".
- Reporting: usar dimension "Inventory source groups" para medir impacto del grupo.

## Gotchas

- **Si no se añade el deal al targeting, el LI no lo ve**: a diferencia de open auction, los deals son **opt-in explícito**. Un LI en una campaña que "debería" usar un PMP deal simplemente no lo hace si el deal no está en su inventory source targeting.
- **PG contract tiene prioridad sobre campaign frequency cap** (best effort): si el cap del campaign es agresivo, el deal PG puede no cumplir el spend target. No es bug, es diseño ([kb-01-frecuencia-caps-jerarquia](../01-estructura-campana/kb-01-frecuencia-caps-jerarquia)).
- **Preferred Deal "first-come" es first-bid**: si varios LIs compiten por el mismo Preferred Deal, gana el LI con mejor bid strategy. **No hay inventario reservado**.
- **Manual PG creation deprecation**: si trabajas con publishers que no tienen API integration, **el deal se queda en limbo**. Validar con cada publisher crítico.
- **PMP en Q3 2025 = CCO deprecation**: Cross Campaign Optimization se deprecó Sep 1, 2025. PG deals ya no se pueden añadir a multiple LIs. Si necesitas el mismo PG en 2 LIs, ahora son 2 PG deals separados.
- **Floor prices en PMP son del publisher**: el buyer no controla el floor. Si el bid strategy calcula un bid inferior al floor, el LI no compra. La opción "prioritize deals over open auction" (en automated bid strategy) eleva el bid al floor — pero **no garantiza compra del 100%** ([kb-01-bid-strategy-herencia-io-li](../01-estructura-campana/kb-01-bid-strategy-herencia-io-li)).
- **"Unknown or Unpermissioned Inventory Source"** en reporting: aparece cuando inventory source info no está disponible. No es un error — es un segmento del reporting.
- **Sub-exchanges no disponibles para todos los exchanges**: el targeting granular por sub-exchange solo aplica a exchanges que DV360 ha categorizado. La mayoría de long-tail exchanges no.
- **PG invoice = solo contracted amount**: si el deal entrega 110% del contracted por counting delays, el buyer paga solo el 100% contracted. El publisher asume el delta.

## Para ampliar

- [Inventory source targeting](https://support.google.com/displayvideo/answer/2726009) — fuente canónica con mecánica de targeting.
- [Manage your deals](https://support.google.com/displayvideo/answer/6224774) — operativa post-aceptación.
- [Programmatic Guaranteed deals](https://support.google.com/displayvideo/answer/7067656) — PG canónico con workflow completo.
- [YouTube Programmatic Guaranteed via instant deals](https://support.google.com/displayvideo/answer/10273315) — PG específico YouTube (Instant Reserve).
- [YouTube Programmatic Non-Guaranteed instant deals](https://support.google.com/displayvideo/answer/16204771) — non-guaranteed específico YouTube.
