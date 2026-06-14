# Convenciones de la KB

## Frontmatter obligatorio de toda nota

```yaml
---
id: kb-05-pacing-asap-vs-even-pmp        # kb-<área>-<slug>
area: 05-bidding-optimizacion
title: "Pacing ASAP vs Even en line items PMP"
status: draft | verified | stale          # stale = TTL vencido, pendiente re-verificar
confidence: alta | media | baja
volatility: alta | media | baja           # alta=TTL 90d, media=180d, baja=365d
last_verified: 2026-06-12
sources:
  - url: https://support.google.com/displayvideo/answer/XXXX
    type: oficial                         # oficial | practitioner | comunidad
  - url: https://adswerve.com/blog/XXXX
    type: practitioner
related: [kb-02-deals-troubleshooting-no-delivery]
tags: [pacing, pmp, underspend]
---
```

## Reglas de contenido

1. **Una nota = una cuestión.** Si la nota responde dos preguntas, son dos notas.
2. **300–800 palabras** de cuerpo. Más largo → dividir. Menos → probablemente cabe en otra nota.
3. **Toda afirmación no obvia lleva cita inline**: `...puede causar underspend ([Adswerve](url), 2025-09)`.
4. **Separar autoridad**: "La documentación oficial indica..." vs "Practitioners reportan...". Nunca mezclar sin marcar.
5. **Fechar los hechos volátiles**: "A fecha 2026-06, SDF v10 es la versión actual y v6 está deprecada".
6. **Edge cases y gotchas en sección propia** (`## Gotchas`) — es donde está el valor experto.
7. **Paywall**: síntesis de 2-3 frases + referencia. Nunca texto íntegro de contenido de pago.
8. **Huecos**: si la cuestión toca conocimiento no público (ver `taxonomy.md` §huecos), la nota lo declara: *"No existe documentación pública sobre X; este conocimiento vive en [soporte Google / experiencia táctica]"*.

## Asignación de volatility por tipo de contenido

| Contenido | Volatility | TTL |
|-----------|-----------|-----|
| API endpoints, SDF versions, campos, deprecaciones anunciadas | alta | 90d |
| Flujos de UI, configuración de features, targeting, deals | media | 180d |
| Conceptos estructurales (jerarquía Partner>Advertiser>..., tipos de deal, modelo de subasta) | baja | 365d |

## Naming

- Notas: `<slug-descriptivo>.md` en minúsculas con guiones. El `id` lleva prefijo `kb-NN-`.
- Cada área tiene `_index.md`: tabla de notas con id, título, una línea de resumen, status y last_verified.
- `MASTER_INDEX.md` lista las 8 áreas con recuento de notas y las 5 notas más consultadas/críticas de cada una.

## Flujo de estados

```
draft (recién creada) ──► verified ──TTL vence──► stale ──re-verificación──► verified
```

`stale` no se borra: se re-verifica o se marca obsoleta.
