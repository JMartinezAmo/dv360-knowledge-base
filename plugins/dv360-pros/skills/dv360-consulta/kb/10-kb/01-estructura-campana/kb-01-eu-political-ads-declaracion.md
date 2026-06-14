---
id: kb-01-eu-political-ads-declaracion
area: 01-estructura-campana
title: "EU political ads declaration: mandatory en DV360 desde Sep 8, 2025, restrictions desde Sep 22, 2025"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16471698
    type: oficial
  - url: https://developers.google.com/display-video/api/release-notes
    type: oficial
related: [kb-07-api-v4-deprecaciones-activas]
tags: [eu_political_ads, declaration, ttpa, line_items, containsEuPoliticalAds, sep_2025]
---

# EU political ads declaration: mandatory en DV360 desde Sep 8, 2025, restrictions desde Sep 22, 2025

**TL;DR** — A fecha Sep 8, 2025, **toda nueva line item en DV360 requiere una declaration** sobre si contiene political advertising según EU Regulation 2024/900 (TTPA). A partir del Sep 22, 2025, las restrictions aplican: LIs declarados "Yes" no servirán en EU. La API v4 añadió el campo `LineItem.containsEuPoliticalAds` y el enum en el release del 2025-08-21; bulk update soportado desde entonces.

## Contexto

La EU's Transparency and Targeting of Political Advertising regulation (TTPA, Regulation 2024/900) entró en vigor en October 2025. Google optó por **restringir la entrega de political ads en EU** en toda su plataforma, en línea con TTPA. La enforcement en DV360 es via una declaration obligatoria que el advertiser debe hacer al crear o actualizar cada LI.

## Detalle

**Timeline**:

- **Posted 5 August 2025** ([announcement 16471698](https://support.google.com/displayvideo/answer/16471698)); **Updated 3 September 2025**.
- **September 8, 2025**: All LIs created after this date include options para EU political ads, con mandatory declarations usando "Yes"/"No" buttons.
- **September 22, 2025**: policy launches. Restrictions aplican automáticamente tras la declaration. LIs declarados "Yes" no servirán en EU.
- **Aplicado en paralelo**: Google Ads, Google Ad Manager, GAM 360, CM360 y SA360 aplican similar restrictions.

**Impacto en API v4** ([release notes 2025-08-21](https://developers.google.com/display-video/api/release-notes)):

- **v4 fields added**:
  - `Advertiser.containsEuPoliticalAds`
  - `advertisers.lineItems.duplicate request body.containsEuPoliticalAds`
  - `advertisers.lineItems.generateDefault request body.containsEuPoliticalAds`
  - `CustomBiddingAlgorithm.thirdPartyOptimizationPartner`
  - `LineItem.containsEuPoliticalAds`
- **v4 method updates**:
  - `advertisers.lineItems.bulkUpdate` can update `containsEuPoliticalAds` across multiple LIs at once.
- (Mismos campos y enums en v3 para parity.)

**Exención**: advertisers que satisfagan requirements pueden [apply for exemption](https://support.google.com/google-ads/contact/ads_govt_psa_carveout_ext_app_form) o apelar la policy decision.

## Gotchas

- **"Yes" implica que el LI no sirve en EU, no que se rechace el LI**. Es decir, el LI puede seguir activo pero su reach efectivo se reduce al excluir EU. Auditar LIs declarados "Yes" para entender el impacto real en delivery.
- **Self-declaration es responsabilidad del advertiser**: si declaras "No" y luego Google detecta political content, hay penalización. No es un "soft" check.
- **El campo es propagado en `duplicate` y `generateDefault`**: si duplicas un LI "Yes" sin sobreescribir, el duplicado hereda la declaration. Si quieres un duplicado "No", hay que patch explícitamente.
- **API parity v3/v4**: el campo existe en ambas versiones. Si tu código está en v3, el cambio también te afecta.
- **Cross-platform consistency**: las restrictions aplican en toda la suite Google, no solo DV360. Si tienes campañas SA360 que sirven political content, también caen.

## Para ampliar

- [September update EU political ads](https://support.google.com/displayvideo/answer/16471698) — fuente canónica.
- [API release notes 2025-08-21](https://developers.google.com/display-video/api/release-notes) — campos API.
- [EU Regulation 2024/900](https://eur-lex.europa.eu/eli/reg/2024/900/oj) — texto legal de TTPA.
