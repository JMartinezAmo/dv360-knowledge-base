# Fetch Recipes — Cómo verificar contra cada fuente

Complemento de `registry.yaml`: cómo confirmar en vivo un dato contra cada fuente
cuando una nota está caducada o no existe. Principio general:

```
1. Ir directo al artículo/URL oficial que responde la pregunta (no crawlear el sitio).
2. Preferir la fuente más autoritativa del registry (tier 1 > tier 2 > tier 3).
3. Extraer solo el dato relevante; citar URL + fecha de hoy.
```

Reglas globales: usar la URL canónica de la fuente · contenido tras paywall → solo
síntesis breve + referencia, nunca texto íntegro · marcar `type: comunidad` como señal,
no como hecho.

## Recetas por fuente

### announcements (la más crítica)
- URL: support.google.com/displayvideo/announcements/9210754
- Contenido server-rendered. Buscar el announcement por fecha/título.
- Señales relevantes: deprecación, cambio de targeting, nueva versión SDF, cambio de
  metodología de reporting.

### api-release-notes
- developers.google.com/display-video/api/release-notes — página estática.
- Buscar entradas nuevas desde la `last_verified` de la nota de área 07 afectada.

### help-center (verificación de operativa/features)
- URL de artículo concreto: `support.google.com/displayvideo/answer/XXXX`.
- No crawlear el Help Center entero: ir al artículo identificado desde el `_index.md`
  del área o desde un announcement.
- Usar `hl=en` para la versión canónica; `hl=es` solo para verificar terminología.

### api-docs / sdf-format / bulk-tools / api-troubleshooting
- developers.google.com/display-video/... — documentación estática. Ir a la sección
  concreta (endpoint, schema SDF, guía de bulk tools, error de OAuth).

### ads-dev-blog / gmp-blog
- Anuncios técnicos (ads-developers.googleblog.com) y estratégicos
  (blog.google/products/marketingplatform/360/). Filtrar por "Display & Video 360";
  ignorar contenido solo de Google Ads.

### gms-github
- API de GitHub sobre `google-marketing-solutions`. Interés: READMEs de argon,
  starthinker, dv360-api-appsscript-samples y su actividad reciente.

### adswerve / napkyn / choreograph / programaticaly / ppc-land (práctica de traders)
- Ir al post concreto del blog. Es perspectiva de practitioner, no doctrina oficial:
  citarla como tal.

### adexchanger / programaticaly (contenido de pago)
- Parte tras paywall: de artículos premium, solo síntesis de 2-3 frases + URL. Nunca
  reproducir texto íntegro.

### transparency-center / iab-europe
- Políticas y regulación. Documentación estática; ir a la sección concreta.

### r-adops y comunidades (beeler-slack, programmatic-io)
- Comunidad: usar para validación cualitativa, no como autoridad. Buscar hilos
  concretos sobre un problema; marcar siempre `type: comunidad`, `confidence: media`.
