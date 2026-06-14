# dv360-knowledge-base

Knowledge base **verificada y citada** de Display & Video 360 (DV360), empaquetada como
**plugin de Cowork / Claude Code** para el equipo de adops de Oniad.

El plugin convierte la KB en un experto que **no responde de memoria**: toda respuesta
sale de una nota verificada o de una fuente oficial comprobada en vivo, citando
`kb-id` + URL + fecha y distinguiendo documentación *oficial* de *práctica de traders*
y de *inferencia*. DV360 cambia cada mes, así que prioriza información fechada y
trazable sobre el conocimiento estático del modelo.

## Cómo instalarlo

### Opción A — Cowork (recomendado para el equipo)

1. Descarga **[`dist/dv360-pros.plugin`](dist/dv360-pros.plugin)** (botón *Download raw file*).
2. Ábrelo en Cowork y pulsa **instalar** en el preview del archivo.
3. Abre un proyecto de Cowork y pregunta sobre DV360 dentro de él.

Guía de onboarding para el adops: [`plugins/dv360-pros/EMPIEZA-AQUI.md`](plugins/dv360-pros/EMPIEZA-AQUI.md).

> Requisito: Cowork con **acceso web activado**, para que el sistema verifique en vivo
> cuando una nota está caducada.

### Opción B — Claude Code CLI / pestaña Code

```bash
/plugin marketplace add JMartinezAmo/dv360-knowledge-base
/plugin install dv360-pros@dv360-knowledge-base
```

## Qué incluye

- **Skill `dv360-consulta`** — el protocolo de consulta horneado (índice → área → nota,
  check de frescura por TTL, verificación en vivo contra fuentes registradas y
  declaración explícita de huecos). Se activa sola al preguntar sobre DV360.
- **Knowledge base** (48 notas verificadas en 9 áreas) — navegable bajo
  [`plugins/dv360-pros/skills/dv360-consulta/kb/`](plugins/dv360-pros/skills/dv360-consulta/kb/):
  - `MASTER_INDEX.md` — punto de entrada con áreas y notas críticas.
  - `10-kb/` — las 8 áreas temáticas + práctica de traders, con sus índices.
  - `20-sources/` — catálogo de fuentes para verificación en vivo.
  - `00-meta/` — convenciones (frontmatter, TTL, autoridad) y taxonomía (áreas y huecos).

## Estructura del repo

```
dv360-knowledge-base/
├── .claude-plugin/marketplace.json   # catálogo del marketplace (Opción B)
├── plugins/dv360-pros/               # el plugin (skill + KB)
├── dist/dv360-pros.plugin            # artefacto instalable (Opción A)
└── scripts/build-plugin.sh           # regenera dist/ desde plugins/dv360-pros/
```

Para regenerar el `.plugin` tras editar la KB: `./scripts/build-plugin.sh`.

## Mantenimiento

Esta es una **foto de consulta con fecha** (KB verificada a junio 2026). La KB se
refresca con un pipeline de verificación periódica; el plugin no incluye esa maquinaria.
Para publicar una versión nueva: actualiza la KB en `plugins/dv360-pros/`, sube la
`version` en `plugin.json` y `marketplace.json`, ejecuta `scripts/build-plugin.sh` y
commitea.

## Cobertura

Estructura de campañas (partner/advertiser/IO/line item), pacing, frequency caps,
bid strategies, custom bidding, deals (PMP/PG/Preferred), optimized targeting,
audiencias, Customer Match, YouTube/CTV/audio/DOOH, Demand Gen, brand safety,
viewability, Active View, IAR, SDF (versiones y migración), API v4, cuotas, OAuth,
integraciones GMP (CM360, GA4, SA360, Floodlight), deprecaciones y release notes.
