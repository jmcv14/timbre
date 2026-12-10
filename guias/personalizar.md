# Personalizar Timbre

## Modelos y esfuerzo

Cada agente tiene en su encabezado:

```yaml
model: sonnet        # sonnet, opus, haiku, fable, inherit o un id completo
effort: medium       # low, medium, high, xhigh, max
maxTurns: 25         # tope de turnos para que nadie se quede dando vueltas
omitClaudeMd: true   # no carga tu CLAUDE.md: Timbre le pasa lo que necesita
```

- **Ahorrar más:** pasa Tuerca y Candado de `opus` a `sonnet` si tus tareas son simples.
- **Más calidad en una especialidad:** sube su `effort` a `high`, no su modelo.
- **Diseño con Fable:** Pincelina usa `sonnet`. Para conceptos visuales, Timbre te recomienda Fable y solo con tu visto bueno le pasa `model: "fable"` (regla en «Diseño con Fable» de `.claude/equipo.md`). Pixelito implementa siempre en `sonnet`. Si tu plan no incluye Fable, borra esa sección y deja a Pincelina en `sonnet`, o pásala a `opus` para los conceptos.
- **Si un agente se queda sin turnos seguido:** súbele `maxTurns` o revisa que el mapa le esté dando bien las rutas.
- **Timbre:** su modelo y su esfuerzo se definen en `.claude/settings.json` (`"model"` y `"effortLevel"`). En días de cosas pequeñas usa `/effort medium` sin tocar el archivo.

## Nombres, personalidades y trato

- La personalidad de cada agente está en la primera línea de su cuerpo («Tu nombre en el equipo es **Pixelito**. Tu personalidad: …»). Cámbiala sin miedo: es para el chat, no cambia la calidad del trabajo.
- Timbre le dice «jefe» al usuario. Si prefieres otro trato, cámbialo en `.claude/equipo.md`. Revisa también los ejemplos de ese archivo que lo usan.
- Si cambias el **id** de un agente (el `name:`), cámbialo también en la tabla de `.claude/equipo.md`, en los mensajes de ejemplo y en `notas/obsidian/equipo-timbre.css`.

## Idioma y variante

- Los agentes escriben en «español cercano» y responden en lenguaje simple.
- Si tu equipo usa otra variante (rioplatense, mexicana, peninsular…), agrégala como regla global en `AGENTS.md`: «Escribe en español de México, tuteando». Así no tienes que tocar cada agente.
- Plumita (textos) y Bocina (marketing) leen la variante y el mercado de tus notas. Defínelos en `notas/`.

## Límites de tamaño

| Archivo | Límite | Por qué |
|---|---|---|
| `AGENTS.md` | 18 KB | Se carga en cada sesión. Más grande, más gasto en cada pregunta |
| `docs/mapa/<area>.md` | 40 KB | Un agente la abre entera. Si crece más, pártela |
| `notas/decisiones.md` | sin límite | Solo se lee con Grep |

Ajusta los números en `AGENTS.md` (reglas de trabajo) y en `/timbre:revisar-equipo` si tu proyecto lo pide.

## Stack y trampas propias

- Las listas de las agentes son genéricas. Lo propio de tu stack va en tus fichas, en la sección **Trampas**: «en esta versión de la librería X, nunca hagas Y».
- Las trampas que afectan a varias áreas van en `AGENTS.md`.
- Pixelito y Bichito traen una **lista de plataformas** para apps móviles (teclado, modales, gesto de volver, barras). Si tu proyecto es web, cámbiala por una de navegadores (Chrome, Safari, Firefox, móvil).

## Permisos

Los agentes piden permiso antes de usar el navegador o controlar tu PC, y nunca hacen push a la rama principal, despliegues ni borrados sin tu visto bueno. Esas reglas están en `.claude/equipo.md`, en «Reglas generales». Si las relajas, hazlo a conciencia.
