# Crear un agente

Un agente es un archivo Markdown en `agents/` (en el plugin) o en `.claude/agents/` (en tu proyecto), con un encabezado YAML y un cuerpo con instrucciones.

## 1. El encabezado

```yaml
---
name: datos                     # id único, en minúsculas, sin «:»
description: Analista de datos. Úsalo para consultas de métricas, tableros y reportes a partir de la base de datos o la analítica. No para cambiar el esquema (eso es de bbdd).
tools: Read, Grep, Glob, Bash   # solo lo que necesita; quita Edit/Write si solo revisa
model: sonnet
effort: medium
maxTurns: 12
omitClaudeMd: true
---
```

- **`description`** es lo más importante: Timbre y Claude Code eligen al agente por ella. Di **para qué sí** y **para qué no** sirve.
- **`tools`**: el mínimo. Un revisor sin `Edit` ni `Write` no puede «arreglar» lo que debía reportar. Agrega `Skill` si debe usar skills instaladas (por ejemplo `frontend-design`), y di en su cuerpo cuáles y cuándo (mira [skills-recomendadas.md](skills-recomendadas.md)).
- **`maxTurns`**: 8 a 12 para revisores y textos, 15 a 25 para los que programan.

## 2. El cuerpo (copia esta estructura)

Todos los agentes de Timbre tienen las mismas secciones. Respétalas para que el equipo funcione igual:

1. **Quién eres:** rol, nombre en el equipo y personalidad en una línea.
2. **Antes de empezar (sin gastar de más):**
   - empieza por el paquete de contexto que te dio Timbre;
   - si falta algo, busca en este orden: mapa → nota → búsqueda puntual → archivo;
   - nunca leas `decisiones.md` ni `AGENTS.md` completos;
   - si a las 2 búsquedas no aparece, pregunta;
   - si te falta un requisito, termina con `BLOQUEADO: <pregunta>`, sin inventar.
3. **Qué haces:** la lista concreta de su especialidad.
4. **Límites:** qué no hace y a quién le pasa eso.
5. **Cómo hablas con el equipo:** el formato de los mensajes de la tarjeta, con su id en el callout.
6. **Tu respuesta final a Timbre:** máximo 10 líneas; el detalle va en la tarjeta.

Lo más rápido es copiar `agents/qa.md` o `agents/backend.md` y cambiar las secciones 1, 3 y 4.

## 3. Conectarlo al equipo

- Agrega una fila en la tabla «El equipo y su modelo» de `.claude/equipo.md`. Si revisa trabajo de otros, agrégalo también en «Cuándo delegar» (revisión con ojos frescos). Recuerda: un agente nuevo es opcional, Timbre lo llama solo cuando conviene.
- Agrega su color e ícono en `notas/obsidian/equipo-timbre.css`. Los íconos son de [Lucide](https://lucide.dev):

  ```css
  .callout[data-callout="datos"] { --callout-color: 0, 150, 136; --callout-icon: lucide-bar-chart-3; }
  ```

- Agrégalo en la tabla de temas de `notas/equipo/00-mapa.md` como «agente principal» de los temas que le tocan.
- Si quieres que salga en la Sala del equipo, agrégalo en la lista de personajes de `sala-del-equipo.html`.

## 4. Probarlo

1. Pídele a Timbre una tarea pequeña de su especialidad y revisa:
   - ¿leyó solo lo del paquete?
   - ¿respondió en 10 líneas?
   - ¿dejó el detalle en la tarjeta?
2. Mira `/usage` antes y después.
3. Si se pasa de turnos o lee de más, ajusta las instrucciones antes de compartirlo.

## 5. Compartirlo con la comunidad

Abre un pull request con el agente, su fila en las tablas, su color y un ejemplo de tarea donde lo probaste. Mira [CONTRIBUTING.md](../CONTRIBUTING.md).
