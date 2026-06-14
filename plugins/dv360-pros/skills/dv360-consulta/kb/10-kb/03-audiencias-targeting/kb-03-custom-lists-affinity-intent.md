---
id: kb-03-custom-lists-affinity-intent
area: 03-audiencias-targeting
title: "Custom Lists en DV360: Custom Affinity (intereses) vs Custom Intent (purchase decision) — creación, limitaciones, forecasting"
status: verified
confidence: alta
volatility: baja
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/7583366
    type: oficial
related: [kb-03-optimized-targeting-cuando-activarlo, kb-03-customer-match-setup-limites]
tags: [custom_list, custom_affinity, custom_intent, third_party_audiences, in_market, keywords, urls, display, youtube, intent, affinity, audience_signals]
---

# Custom Lists en DV360: Custom Affinity (intereses) vs Custom Intent (purchase decision) — creación, limitaciones, forecasting

**TL;DR** — DV360 ofrece 2 tipos de **Custom Lists** (third-party-style audiences que defines tú): **Custom Affinity** (basada en **intereses / media consumption**, no en purchase intent) y **Custom Intent** (basada en **keywords, URLs, apps** de usuarios actively researching). Custom Affinity es para awareness / consideration; Custom Intent es para lower-funnel / conversions. **DV360 NO puede forecast reach** cuando usas custom lists — el reach data no refleja el alcance de los Custom Affinity/Intent segments.

## Contexto

Custom Lists son la forma nativa en DV360 de crear "third-party-style" audiences sin pasar por un data provider externo. Son la capa intermedia entre **Google Affinity/In-Market audiences** (built-in, sin customización) y **Customer Match** (first-party data, [kb-03-customer-match-setup-limites](kb-03-customer-match-setup-limites)). Útiles cuando tienes una hypothesis de audiencia específica que no encaja en los predefined segments.

## Detalle

**Los 2 tipos** ([Custom list targeting](https://support.google.com/displayvideo/answer/7583366)):

| Tipo | Basado en | Caso de uso | Channel |
|------|-----------|-------------|---------|
| **Custom Affinity** | **Intereses** del audience (media que consumen, productos/servicios que les interesan) | Awareness, consideration, brand-building | Display, Video, Audio, YouTube & partners |
| **Custom Intent** | **Keywords, URLs, apps** de usuarios actively researching (purchase decision) | Lower-funnel, conversions, specific product/service targeting | Display, Video, YouTube |

**Custom Affinity** ([7583366](https://support.google.com/displayvideo/answer/7583366)):

- Defines el audience por los **intereses** que tienen (e.g., "people interested in cooking", "people who read tech blogs").
- DV360 intelligently define el audience **without unnecessarily limiting the scale** de las campaigns.
- Set up en el LI: en targeting section, "Custom lists" → Create → Custom affinity → build el segment con keywords/URLs/apps.

**Custom Intent**:

- **Display, Video**: usar Custom Intent audience con **in-market keywords y URLs** relacionados con products/services que el ideal audience está researching across sites y apps.
- **YouTube**: usar Custom Intent audience de **users que han searcheado ciertos terms en Google**. Funciona vía search signals.
- Es un signal de **active purchase research**, no de interest pasivo.

**Limitaciones críticas**:

- **No forecasting**: DV360 **no puede forecast reach** del audience targeting cuando usas custom lists.
- **Potential reach data won't reflect** el reach de los Custom Affinity o Custom Intent segments targeted.
- **Practical implication**: pre-launch, no sabes cuánto inventory va a tener tu LI. **Tienes que lanzar y medir**.

**Setup workflow**:

1. En el LI → targeting section → "Custom lists".
2. Click **Create** → elegir **Custom affinity** o **Custom intent** según el caso.
3. Configurar el segment con los signals (keywords, URLs, apps, intereses).
4. Aplicar al LI como audiencia.
5. **Save** el LI.

**Combinación con otras signals**:

- Custom Lists se pueden combinar con otras audiences (first-party, Google audiences) en targeting.
- En **Optimized Targeting** ([kb-03-optimized-targeting-cuando-activarlo](kb-03-optimized-targeting-cuando-activarlo)) son **soft signal inputs** (guidance), no hard constraints.
- En **targeting manual puro** son **hard constraints** (solo se sirve a esos users).

**Custom Intent specifics por channel**:

- **Custom Intent (Display, Video)**: in-market keywords + URLs.
- **Custom Intent (YouTube)**: basado en Google search terms del usuario.
- (No Custom Intent para Audio o CTV — solo Display, Video, YouTube.)

**Custom Affinity vs Google Affinity**:
- Google Affinity: predefined segments (e.g., "Cooking Enthusiast", "Tech Mavens").
- Custom Affinity: tú defines los intereses con keywords/URLs/apps.
- Custom Affinity es más flexible pero menos data-rich que Google Affinity (que usa signals de Google properties).

**Custom Intent vs Google In-Market**:
- Google In-Market: predefined in-market categories (e.g., "Travel > Hotels", "Auto > SUVs").
- Custom Intent: tú defines los signals.
- Custom Intent es más flexible; In-Market es más battle-tested.

**Connection con BlueKai removal** ([kb-03-combined-audiences-bluekai-removal](kb-03-combined-audiences-bluekai-removal)):
- BlueKai third-party data era una alternativa a Custom Lists.
- Post-March 2026, BlueKai ya no funciona. Custom Lists pueden ser un **substituto parcial** (no 1:1) para casos de uso third-party.

## Gotchas

- **El "no forecasting" es el gotcha principal**: si necesitas predecir inventario antes de lanzar, custom lists no te dejan. **Workaround**: lanzar un LI piloto con budget bajo y medir reach real antes de escalar.
- **Custom Intent no es Custom Affinity renombrado**: confunden mucho. Affinity = intereses pasivos, Intent = active research. Errar aquí resulta en targeting de personas equivocadas.
- **Custom Intent (YouTube) usa search signals de Google**, no browsing signals. Es decir, el user tiene que haber searcheado en Google, no necesariamente consumido YouTube. Diferencia sutil pero importante para reach expectations.
- **Custom Lists no son durable audiences**: se recomputan en cada targeting pass. No es una lista persistente como Customer Match. Esto significa que el "tamaño" del audience puede fluctuar.
- **No hay reporting granular por custom list segment individual**: reporting muestra "Custom List" como agregado, no los keywords/URLs individuales que la componen.
- **Custom Lists son third-party style pero sin third-party data**: tú defines los signals, pero no tienes acceso a third-party data real (DMP, etc.). Para eso, usar LiveRamp o similar.
- **En Optimized Targeting**, custom lists son **soft signals**: el sistema puede dejar de servir a un signal si no convierte. Si tu signal es crítico, no confíes solo en OT — combina con manual targeting.
- **Custom Lists requieren clear naming**: cuando creas varios, naming confuso genera errores. Convención recomendada: `CA_<topic>` para Custom Affinity, `CI_<topic>` para Custom Intent.
- **Maximum de keywords/URLs por segment**: hay un límite (no documentado explícitamente en el extracto accesible) por Custom List. Si excedes, el segment puede no crearse. **Validar en UI**.

## Para ampliar

- [Custom list targeting](https://support.google.com/displayvideo/answer/7583366) — fuente canónica.
- [Audience targeting topic](https://support.google.com/displayvideo/topic/2726036) — overview de audiences en DV360.
- [Optimized targeting](https://support.google.com/displayvideo/answer/12060859) — interaction con Custom Lists como soft signals.
- [Customer Match](kb-03-customer-match-setup-limites) — alternativa first-party data.
- [BlueKai removal](kb-03-combined-audiences-bluekai-removal) — alternativa third-party legacy en sunset.
