# dv360-pros

Plugin de Cowork: un **experto en Display & Video 360 (DV360)** con knowledge base
verificada y citada, para el equipo de adops de Oniad.

- **Nombre:** `dv360-pros`
- **Versión:** 0.1.0
- **Autor:** Oniad — Javier

## Propósito

Responder dudas operativas, técnicas y estratégicas de DV360 **sin alucinar**: toda
respuesta sale de una knowledge base verificada o de una fuente oficial verificada en
vivo, citando `kb-id` + URL + fecha, y distinguiendo documentación *oficial* de
*práctica de traders* y de *inferencia*. DV360 cambia cada mes, así que el plugin
prioriza información fechada y trazable sobre el conocimiento de memoria del modelo.

## Qué incluye

- **Skill `dv360-consulta`** — el protocolo de consulta horneado: índice → área → nota,
  check de frescura por TTL, verificación en vivo contra fuentes registradas y
  declaración explícita de huecos. Se activa sola al preguntar sobre DV360.
- **Knowledge base empaquetada** (`skills/dv360-consulta/kb/`):
  - `MASTER_INDEX.md` — punto de entrada con las áreas y notas críticas.
  - `10-kb/` — las áreas temáticas con sus ~49 notas e índices (`_index.md`).
  - `20-sources/` — `registry.yaml` (fuentes válidas para verificación en vivo) y
    `fetch-recipes.md`.
  - `00-meta/` — `conventions.md` (frontmatter, TTL, autoridad) y `taxonomy.md`
    (áreas y huecos de conocimiento).
- **`EMPIEZA-AQUI.md`** — onboarding breve para el adops.

## Cómo se instala

1. Abre `dv360-pros.plugin` en Cowork.
2. Pulsa instalar en el preview del archivo.
3. Abre un proyecto de Cowork y pregunta sobre DV360 dentro de él.

> Requisito: Cowork con **acceso web activado**, para que el sistema pueda verificar en
> vivo cuando una nota está caducada. Ver `EMPIEZA-AQUI.md`.

## Mantenimiento

La knowledge base se mantiene con un pipeline de verificación periódica (recopilación,
destilado y re-verificación por TTL). **Este plugin es una foto de consulta con fecha**:
no incluye esa maquinaria de mantenimiento. Para refrescarlo, se reempaqueta desde la
KB actualizada.
