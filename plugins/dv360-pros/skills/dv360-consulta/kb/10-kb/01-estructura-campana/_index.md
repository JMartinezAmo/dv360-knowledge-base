# Índice — 01 Estructura de Campaña y Operativa Core
## Notas

| id | Título | Resumen | Status | last_verified |
|----|--------|---------|--------|---------------|
| kb-01-io-targeting-consolidacion-2026 | Consolidación IO/Campaign-level targeting | Targeting & inventory source settings consolidated a Partner + LI only; Campaign/IO removidos effective 2026-02-23 en UI, API y SDF. Anunciado Q1 2025, ejecutado Q1 2026. | verified | 2026-06-12 |
| kb-01-eu-political-ads-declaracion | EU political ads declaration | Toda nueva LI en DV360 requiere declaration Yes/No sobre political content per EU TTPA. Mandatory desde Sep 8, 2025; restrictions efectivas Sep 22, 2025. Campo API `LineItem.containsEuPoliticalAds`. | verified | 2026-06-12 |
| kb-01-jerarquia-partner-advertiser-campaign-io-li | Jerarquía DV360: Partner > Advertiser > Campaign > IO > LI | Estructura 5 niveles. LI gana sobre IO sobre Campaign (override). IO budget = cap agregado de LIs. Most restrictive flight rule. Targeting consolidado a Partner + LI solo post Feb 2026. | verified | 2026-06-12 |
| kb-01-bid-strategy-herencia-io-li | Bid strategy: herencia IO→LI | Bid strategy configurada en LI; IO's objective limita opciones (Brand/Clicks/Conversion/Custom/IO without objective). Automated vs manual. Incompatibilidades con optimized targeting (bug fix Feb 17 2026). | verified | 2026-06-12 |
| kb-01-pacing-asap-even-flight | Pacing: ASAP vs Even vs Ahead, daily vs flight | 6 pacing types. ASAP 10× Even, Ahead 120% prorrateado. En PMP con inventario limitado, ASAP es la opción segura. IO budget cap + most restrictive flight rule. | verified | 2026-06-12 |
| kb-01-frecuencia-caps-jerarquia | Frequency caps: jerarquía + comportamiento por inventory type | Caps a Campaign/IO/LI. Most restrictive wins. YouTube one-way counter. PG deals "best effort" en campaign cap. Lifetime cap deprecado Feb 2025 (max 30 días). | verified | 2026-06-12 |
