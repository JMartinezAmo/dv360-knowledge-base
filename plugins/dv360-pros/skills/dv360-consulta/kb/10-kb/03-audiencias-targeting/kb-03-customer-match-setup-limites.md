---
id: kb-03-customer-match-setup-limites
area: 03-audiencias-targeting
title: "Customer Match en DV360: setup, formato de datos, límites, 540-day membership, EEA consent"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/9539301
    type: oficial
  - url: https://support.google.com/displayvideo/answer/7370835
    type: oficial
related: [kb-03-optimized-targeting-cuando-activarlo, kb-03-combined-audiences-bluekai-removal, kb-03-custom-lists-affinity-intent]
tags: [customer_match, first_party_audience, sha256, e164, gdpr, eea_consent, 540_days, 100_members, 5gb, hashed_data]
---

# Customer Match en DV360: setup, formato de datos, límites, 540-day membership, EEA consent

**TL;DR** — Customer Match es la estrategia canónica de **first-party audiences** en DV360. Límites: **min 100 entries/30-day active users** para upload, **max 5 GB CSV file size**, **max 540 days membership duration** (lista refresh caduca), **min 100 users threshold** (Display/Gmail = 100, Search/YouTube = 100). Hashed con **SHA256 case-sensitive** (lowercase + trim spaces). Para EEA requiere consent signals explícitos. Compliance: certificación obligatoria al upload.

## Contexto

Customer Match es la pieza fundamental de targeting first-party en DV360. A diferencia de las audiencias Google pre-built (Affinity, In-Market) o las Custom Lists, Customer Match te permite subir **tus propios datos de clientes** (emails, teléfonos, device IDs) y targetarlos en DV360. Crítico para retargeting CRM-based, exclusion lists, y lookalike modeling. **Límites de privacidad y compliance** son lo más difícil de operar.

## Detalle

**Setup workflow** ([Customer Match audience](https://support.google.com/displayvideo/answer/9539301)):

1. En un Advertiser → dropdown **All Audiences** desde el tab **Audiences**.
2. Click **New Audience**.
3. Seleccionar **Customer Match** y crear la lista introduciendo el data type.
4. Después de crear la audience, ir a **Line Item Details** en un LI nuevo o existente.
5. En targeting section → click **Add Targeting** > **Audience List**.
6. De la sección "First-party and partner audiences", seleccionar la lista **Customer Match** (nueva o existente).
7. Click **Apply** y **Save** el LI.

**Límites técnicos**:

| Límite | Valor | Notas |
|--------|-------|-------|
| **Min entries/rows** | 100 30-day active users | Para upload inicial |
| **Max CSV file size** | 5 GB | Por archivo |
| **Min user threshold** | 100 (Display, Gmail, Search, YouTube) | Para que la lista sea eligible |
| **Max membership duration** | 540 días | Lista refresh caduca |
| **Hashing** | SHA256 (case-sensitive) | Lowercase + trim antes de hash |

**Tipos de datos aceptados** (con formato específico):

| Data Type | Requisitos | Ejemplo |
|-----------|-----------|---------|
| **Email** | Incluir domain name (gmail.com, hotmail.co.jp). Lowercase. Remove extra spaces. | `example@email.com` |
| **Phone** | **E.164 format**. Incluir country code. | `1 (234) 567-8910`, `81-12-3456-7891`, `02 1234 5678` |
| **First Name** | Sin prefixes (Mrs., Dr.). Accents allowed. Lowercase. Trim spaces. | `john`, `zoë` |
| **Last Name** | Sin suffixes (Jr., Sr.). Accents allowed. Lowercase. Trim spaces. | `smith`, `pérez` |
| **Country** | **Don't hash**. ISO two-letter [country codes](https://developers.google.com/adwords/api/docs/appendix/codes-formats#country-codes). Incluir siempre. | `US`, `SG` |
| **Zip** | **Don't hash**. US: 5-digit o 5+4. Internacional: códigos postales sin extensions. | `94303`, `94303-5300`, `WC2H 8LG` |
| **Mobile Device ID** | Single column "Mobile Device ID". File solo con este tipo. | (raw device ID) |

**Hashing** ([9539301](https://support.google.com/displayvideo/answer/9539301)):
- DV360 **hashea plain text** con **SHA256 industry-standard**.
- Hashing es **case-sensitive** e incluye spaces.
- **Acción obligatoria**: lowercase todos los chars + remove extra spaces antes/después de cada entry.
- Si subes un file ya hashed, DV360 espera el formato consistente.
- Country y Zip: **NO se hashean** (van en plain text).

**Membership duration — 540 días**:
- Listas **added o refreshed hace >540 días NO son elegibles**.
- Para mantener elegible, una lista debe tener **≥100 members** added o updated en los últimos 540 días.
- **Recomendación**: refresh regular vía sync continuo con third-party CRMs o manual uploads.

**Consent signals (GDPR / EEA)** ([9539301](https://support.google.com/displayvideo/answer/9539301)):
- Adherirse al [EU user consent policy](https://www.google.com/about/company/user-consent-policy/) para ad personalization.
- Para usuarios en **EEA**, debes pasar **granted consent signals** a Google para usar Customer Match en ad personalization.
- Si consent no está granted, **el user NO debe** ser añadido a la Customer Match list o servido un ad targetando la lista.
- Compliance es responsabilidad del advertiser, no de DV360.

**Certification requirement al upload**:
- Checkbox obligatorio: **"Company certifies that it has complied with data use in personalized ads on Google Search, Gmail, and YouTube"**.
- Sin este check, el upload no procede.

**Updating Customer Match audiences**:
- **Append** de nuevos phone numbers, street addresses, emails, device IDs a una lista existente.
- Editando los Customer Match list members.
- **Strong recommendation**: update regular para targetear los most valuable customers.

**Limitations operativas**:
- **Forecasting y reporting limitations**: Forecasting e Inventory Availability reports **no están disponibles** para Customer Match audiences.
- (Más limitaciones en el doc canónico, no detalladas en el extracto accesible.)

**Connection con otros features**:
- Customer Match es un input válido para **Optimized Targeting** como **soft signal input** ([kb-03-optimized-targeting-cuando-activarlo](kb-03-optimized-targeting-cuando-activarlo)).
- Customer Match funciona en **YouTube Programmatic Non-Guaranteed instant deals** pero **NO en YouTube Programmatic Guaranteed instant deals** ([kb-02-youtube-instant-deals-pg-vs-nonguaranteed](../02-inventory-deals/kb-02-youtube-instant-deals-pg-vs-nonguaranteed)) — esa es una distinción operativa clave.
- Customer Match **NO es Compatible con Audience Expansion** en YouTube (deprecated Jun 2026, [kb-03-audience-expansion-lookalike-jun-2026](kb-03-audience-expansion-lookalike-jun-2026)).
- Customer Match es **first-party data** que se combina con **third-party audiences** (Custom Affinity, In-Market) en targeting signals.

## Gotchas

- **El 540-day expiration es silencioso**: una lista con members de hace 541 días se vuelve ineligible sin aviso. Si tu CRM sync falla, tu targeting se rompe sin error. **Mitigación**: monitoring + alertas.
- **El threshold de 100 users es por lista, no por campaña**: si tienes una lista con 99 usuarios, no es eligible para servir en ningún LI. **Nunca** se sirve a listas <100.
- **SHA256 case-sensitive**: si subes emails con mixed case, **el match rate cae dramáticamente**. Lowercase SIEMPRE antes de hash.
- **E.164 para teléfonos**: este formato `+CC XXX XXX XXX` con `+` y country code. **NO** `XXX-XXXX` US-format — match rate muy bajo.
- **Country no se hashea**: error común. Si subes countries hasheados, el match rate cae a 0.
- **Device ID match tiene latencia**: device IDs pueden tardar hasta 24-48h en propagarse completamente.
- **EEA consent** es un foot-gun legal: si no tienes consent signals explícitos, **no uses Customer Match para targeting en EEA**. Riesgo regulatory alto.
- **Reporting de Customer Match es limitado**: si necesitas reporting granular (impressions, clicks por lista), está disponible; pero **forecasting pre-launch no funciona**.
- **Certificación es por upload, no por advertiser**: cada upload requiere el checkbox. No es "acepto una vez y vale para siempre".
- **Customer Match no funciona con PG Instant Deals YouTube**: esto es contraintuitivo porque muchos advertisers asumen "first-party data es first-class en YouTube". PG YouTube solo permite Core targeting. Usar PNG YouTube instant deals si necesitas Customer Match en YouTube.
- **CCPA/CPRA en California** tienen requirements específicos adicionales al EEA consent. Verificar con legal.

## Para ampliar

- [Customer Match audience](https://support.google.com/displayvideo/answer/9539301) — fuente canónica con formato de datos exhaustivo.
- [How Google Marketing Platform uses Customer Match data](https://support.google.com/displayvideo/answer/7370835) — detalle del hashing y uso.
- [Customer Match policies](https://support.google.com/adspolicy/answer/6299717) — compliance.
- [EU user consent policy](https://www.google.com/about/company/user-consent-policy/) — GDPR.
- [Audience expansion for YouTube](https://support.google.com/displayvideo/answer/13439762) — relacionado: Customer Match lists deben ser refresh en 540 días para usar audience expansion.
