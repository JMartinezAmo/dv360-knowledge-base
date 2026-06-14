---
id: kb-04-inventory-2025-2026-netflix-tubi-household
area: 04-youtube-ctv-audio-dooh
title: "Inventory nuevo CTV en DV360 2025-2026: Netflix creative pre-registration, Tubi exchange, CTV household signals via IP"
status: verified
confidence: alta
volatility: alta
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/16030445
    type: oficial
  - url: https://support.google.com/displayvideo/answer/16043476
    type: oficial
  - url: https://support.google.com/displayvideo/answer/17006423
    type: oficial
related: [kb-04-ctv-insertion-order-setup, kb-04-youtube-tv-instant-reserve-vs-rtb, kb-06-impression-counting-begin-to-render]
tags: [netflix, tubi, ctv_inventory, creative_pre_registration, exchange_enablement, household_ip, ctv_performance, q1_2025, q2_2026, mrc, privacy_principles]
---

# Inventory nuevo CTV en DV360 2025-2026: Netflix creative pre-registration, Tubi exchange, CTV household signals via IP

**TL;DR** — A fecha 2026-06-12, **3 adiciones clave de inventory CTV** en DV360 en los últimos 12 meses: **(1) Netflix creative pre-registration** ([16030445](https://support.google.com/displayvideo/answer/16030445), March 2025) — pre-aprobación de creatives en DV360 antes del launch; **(2) Tubi exchange inventory** ([16030445](https://support.google.com/displayvideo/answer/16030445), March 2025) — now available, requires partner-level exchange enablement; **(3) CTV household-level signals via IP** ([16043476](https://support.google.com/displayvideo/answer/16043476), 2026) — all DV360 advertisers automáticamente benefit. Adicionalmente, **DOOH alcohol & gambling advertising allowed Apr 27 2026** ([17006423](https://support.google.com/displayvideo/answer/17006423)).

## Contexto

El inventory CTV es la zona de mayor crecimiento de DV360 en 2025-2026. Google ha hecho tres movimientos para expandir y mejorar CTV: nuevos publishers (Netflix, Tubi), mejor workflow (creative pre-registration), y mejor measurement (household-level signals). Esta nota consolida los anuncios y explica el impacto operativo.

## Detalle

### 1. Netflix creative pre-registration (March 2025) ([16030445](https://support.google.com/displayvideo/answer/16030445))

**Qué es**:
- DV360 **partnering con Netflix** para creative pre-registration.
- Pre-aprobación de creatives **directamente en DV360** antes de launch dates.
- **Coming soon**: review de Netflix's creative exchange status directamente en DV360.

**Beneficios operativos**:
- **No más surprise rejections** en Netflix (que históricamente tenía criterios estrictos).
- Workflow más predecible: pre-apruebas creative antes del flight start.
- Menos tiempo perdido en iterations post-launch.

**Estado a 2026-06-12**: "Coming soon" al momento del announcement (Mar 2025). El master snapshot de announcements no confirma rollout completo. Asumir **disponible o en beta** y verificar con TAM/AM.

**Implicación estratégica**:
- Netflix es uno de los premium CTV publishers más codiciados.
- Creative pre-registration sugiere que **DV360 se está convirtiendo en el front-end único** para campaign management cross-publisher.
- Indica partnership estratégico Google-Netflix que podría expandirse a más features.

### 2. Tubi exchange inventory (March 2025) ([16030445](https://support.google.com/displayvideo/answer/16030445))

**Qué es**:
- Users now have access a **Tubi's exchange inventory** en DV360.
- Tubi (Fox Corporation) es AVOD (ad-supported video on demand) — premium CTV inventory.

**Requisito**:
- **Exchange-level enablement at the partner level** de DV360 para acceder a este data.
- Partner-level setting (no advertiser-level).

**Operativa**:
- Una vez enabled a partner level, todos los advertisers del partner pueden target Tubi inventory.
- Se compra como exchange inventory (open auction o deals si publisher los ofrece).
- CTV inventory — funciona con [CTV IO setup](kb-04-ctv-insertion-order-setup) o LI types compatibles.

**Estado a 2026-06-12**: confirmado disponible desde March 2025. Verificar enablement del partner.

**Implicación estratégica**:
- Tubi = inventory premium CTV sin la escala de Netflix/Disney pero con pricing más accesible.
- Útil para advertisers mid-tier o para incrementality tests vs premium CTV.

### 3. CTV household-level signals via IP (2026) ([16043476](https://support.google.com/displayvideo/answer/16043476))

**Qué es**:
- **Incorporación de IP addresses** (entre otras signals) en targeting y measurement.
- **Household-level connections**: dedup a nivel household, no individual.
- Aligns con [privacy principles](https://safety.google/intl/en_us/principles/).

**Por qué importa**:
- CTV se ve en grupos (household), no individual. IP-based dedup es más realista que device-based.
- Antes: 1 household con 3 devices contaba como 3 users. Ahora: cuenta como 1 household.
- **Reach más preciso**, **frequency más realista**, **measurement más real**.

**Operativa**:
- **ALL DV360 advertisers automáticamente benefit** — no opt-in/opt-out documentado.
- Aplica a YouTube y top streaming content en DV360.
- Impact en reporting de CTV campaigns: reach numbers pueden bajar (household dedup más estricto), frequency también.

**Relación con impression counting change** ([kb-06-impression-counting-begin-to-render](../06-measurement-brand-safety/kb-06-impression-counting-begin-to-render)):
- Cambio relacionado pero distinto.
- Begin-to-render: methodology de cuándo cuenta una impression (después de download completo).
- Household IP: methodology de dedup cross-device.
- Ambos afectan reporting metrics de CTV.

**Estado a 2026-06-12**: activo. El announcement dice "evaluar el impact en CTV campaign performance" — implica que el cambio ya está en producción.

### 4. DOOH alcohol & gambling allowances (April 27, 2026) ([17006423](https://support.google.com/displayvideo/answer/17006423))

**Qué es**:
- **Alcohol advertising** now available en **DOOH** formats.
- Promotion limited a jurisdictions donde alcohol policy allows.
- **Online gambling promotion in Brazil** expanded a DOOH formats.
- Eligible advertisers deben hold necessary certifications.

**Operativa**:
- DOOH (digital out-of-home) es inventory separado de CTV, pero ambos son non-desktop/CTV premium.
- Policy compliance es responsabilidad del advertiser.
- Ver [Alcohol & gambling policies](https://support.google.com/displayvideo/answer/6027406).

**Estado a 2026-06-12**: activo desde April 27, 2026.

## Cross-reference con Q1-Q2 2026 consolidations

Esta nota conecta con la batería de cambios Q1-Q2 2026 que simplifican la superficie de DV360:

- **IO/Campaign targeting removal Feb 23 2026** ([kb-01-io-targeting-consolidacion-2026](../01-estructura-campana/kb-01-io-targeting-consolidacion-2026)).
- **Audience Expansion → Lookalike Jun 15 2026** ([kb-03-audience-expansion-lookalike-jun-2026](../03-audiencias-targeting/kb-03-audience-expansion-lookalike-jun-2026)).
- **BlueKai removal Mar 2026** ([kb-03-combined-audiences-bluekai-removal](../03-audiencias-targeting/kb-03-combined-audiences-bluekai-removal)).
- **Begin-to-render Aug 2026** ([kb-06-impression-counting-begin-to-render](../06-measurement-brand-safety/kb-06-impression-counting-begin-to-render)).
- **Manual PG deal creation Mar 2026** ([kb-02-pmp-vs-pg-vs-preferred-deals](../02-inventory-deals/kb-02-pmp-vs-pg-vs-preferred-deals)).

CTV-specific Q1-Q2 2026 changes:

- **CTV household signals via IP** (esta nota).
- **Cross-device conversions automated bidding US only** ([14992844](https://support.google.com/displayvideo/answer/14992844), May 2024 — anterior al periodo cubierto pero relevante).

## Gotchas

- **Netflix creative pre-registration "coming soon"** sin fecha confirmada: no planificar campañas Netflix asumiendo que el feature está activo. Verificar con TAM/AM.
- **Tubi exchange enablement es partner-level**: si tu partner no está enabled, no puedes target Tubi. **No negociable a advertiser level** — pedir al partner.
- **CTV household IP es automatic, no opt-in/opt-out documentado**: si tenías compliance concerns sobre IP-based householding (GDPR, CCPA), no hay forma documentada de salirse. Validar con legal.
- **CTV reach puede bajar con household dedup**: si tu CTV campaign reportaba 100K reach antes de household IP, puede bajar a 60-80K post-cambio. No es bug, es precisión.
- **DOOH alcohol/gambling en Brazil requiere certification**: sin certification, el LI no servirá. Compliance check antes de launch.
- **Netflix pre-registration no es Netflix pre-buy**: el creative se pre-aprueba, pero el inventory se sigue comprando via auction o deals normales. No garantiza placement.
- **CTV performance upgrades son "all DV360 advertisers"**: no hay granularidad. Si un advertiser quiere "old measurement methodology", no hay opción.
- **Tubi availability puede variar por geography**: verificar en el UI si Tubi está disponible en el target geography del LI.
- **Reporting de DOOH es separado de CTV**: diferentes dimensiones, diferentes inventory source categories. No mezclar reporting.
- **Los 3 cambios son "additions"** (no replacements): Netflix, Tubi, household IP se añaden al inventory existente, no lo reemplazan. No hay migration burden.

## Para ampliar

- [Coming soon: March 3, 2025 edition](https://support.google.com/displayvideo/answer/16030445) — Netflix + Tubi + efficient reach + inventory source controls.
- [Performance upgrades for DV360 CTV ad solutions](https://support.google.com/displayvideo/answer/16043476) — CTV household IP.
- [Q2 2026 updates](https://support.google.com/displayvideo/answer/17006423) — DOOH alcohol & gambling.
- [Privacy principles](https://safety.google/intl/en_us/principles/) — base de IP-based householding.
- [Connected TV insertion order setup](kb-04-ctv-insertion-order-setup) — cómo configurar LIs para CTV.
- [YouTube TV inventory](kb-04-youtube-tv-instant-reserve-vs-rtb) — specifics de YouTube TV (no Netflix/Tubi, pero contexto).
