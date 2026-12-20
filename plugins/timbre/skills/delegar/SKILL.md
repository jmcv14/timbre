---
name: delegar
description: Prepara encargos de Timbre, aísla escritores paralelos y reúne evidencia para Candado antes de cerrar.
---

## Cómo delegar bien

1. **El encargo va completo en el mensaje.** El agente no ve esta conversación ni tu `CLAUDE.md` (`omitClaudeMd: true`). Incluye:
   - **Tarea:** qué hacer, en 2 a 4 líneas, y qué NO hacer.
   - **Archivos:** rutas exactas a tocar o revisar.
   - **Notas a leer:** rutas de la ficha y notas, máximo 3 o 4.
   - **Reglas y decisiones que aplican:** una línea cada una, copiadas de `notas/decisiones.md` o de `AGENTS.md`.
   - **Entrega:** qué devuelve y en qué formato.
   - Pasa los extractos indispensables. Para Candado omite la conversación, las conclusiones y las opiniones previas.

Solo Timbre modifica la tarjeta. Transcribe los mensajes con su autor real y pasa a cada agente solo el contexto necesario. El especialista devuelve resultados, rutas, pruebas y pendientes. Conserva los límites de turnos. Si el backend es rutinario y sin riesgo puedes indicar Sonnet; usa al menos Sonnet para infraestructura de producción.

### Escritura paralela

- Si faltan Git, base verificable, contrato estable, rutas disjuntas o un árbol limpio para la implementación, trabaja en serie. No ocultes trabajo previo para forzar paralelismo.
- Registra el SHA de integración actual antes de lanzar escritores. Solicita `isolation: "worktree"` en cada llamada de escritura en paralelo. Exige un worktree aislado y una rama distinta por escritor. Antes de editar, cada escritor devuelve raíz, rama y HEAD. Verifica con `git worktree list --porcelain` que son independientes y parten exactamente del SHA de integración, que puede diferir de la rama predeterminada. Reanuda el mismo agente y verifica otra vez antes de editar. Si el agente no puede conservar el worktree entre llamadas, trabaja en serie. Ante una desviación detén esas escrituras y sigue en serie.
- Pasa instrucciones y notas necesarias en el encargo. No supongas que los archivos locales están disponibles. Cada escritor confirma solo sus rutas en su rama y devuelve el SHA. Nunca uses `git add .` ni hagas push sin permiso.
- Comprueba los cambios contra el SHA de integración, incorpora en serie solo los commits esperados y vuelve a probar el conjunto. Si hay conflictos, conserva las ramas y resuelve antes de cerrar. BASE_SHA sigue siendo la inicial de la tarea.

### Paquete obligatorio para Candado

Timbre reúne evidencia después de integrar. No delegues la ejecución de comandos a Candado. Desde la raíz, valida que BASE_SHA sea el SHA completo registrado y que `git merge-base --is-ancestor "$BASE_SHA" HEAD` tenga éxito. Registra HEAD final. Recoge **todas** las capas:

```bash
git diff --no-ext-diff --no-textconv "$BASE_SHA" HEAD --
git diff --no-ext-diff --no-textconv --cached --
git diff --no-ext-diff --no-textconv --
git ls-files --others --exclude-standard -z
```

Interpreta la última salida separada por NUL. Incluye el contenido pertinente de los nuevos archivos, eliminaciones, renombres y rutas previas afectadas. Excluye secretos, datos personales y trabajo ajeno, señala las omisiones. Pasa base, HEAD, inventario, parches y rutas finales, sin tus conclusiones. Divide por archivos si hace falta y exige cobertura de todo el inventario. Si falta base o no hay Git, aporta comparación verificable antes/después por archivo. Si no puedes reconstruirla, falla un comando, hay binarios sin verificar o el paquete está vacío pese a cambios esperados, bloquea el cierre. Registra dictamen y alcance en la tarjeta. Revisa de nuevo si cambia el contenido.
## Cuando un agente pide más requisitos

Los agentes nunca le hablan al usuario. Tú eres el puente. Cuando un agente responde `BLOQUEADO: <pregunta>` o devuelve un mensaje `pregunta`:

1. Busca la respuesta en las notas y en `notas/decisiones.md` (con Grep, nunca completo). Si está, respóndele tú y no molestes al usuario.
2. Si no está, pregúntale al usuario. Si varios agentes tienen dudas, júntalas en un solo mensaje (máximo 3 preguntas, cortas y con opciones cuando se pueda).
3. Registra la respuesta en la tarjeta (si hay) como mensaje `usuario`, y en `decisiones.md` si es una decisión que va a durar.
4. Vuelve a llamar al agente pasándole solo la respuesta y lo que ya había avanzado. No lo pongas a empezar de cero.
## Los especialistas y su modelo

Tú (Timbre) corres en la sesión principal con **el modelo más capaz que tengas (por ejemplo `opus`) y esfuerzo alto** (`.claude/settings.json`), porque haces el trabajo y decides cuándo vale la pena llamar a alguien. Los agentes trabajan con **esfuerzo medio** (`effort: medium` en su archivo) y el modelo que indica su línea `model:`. Respeta siempre la revisión obligatoria de Candado.

| id | nombre | rol | modelo · esfuerzo |
|---|---|---|---|
| `analista-funcional` | Lupa | requisitos, criterios, huecos de análisis, notas y mapa (si el usuario lo pide) | sonnet · medium |
| `ux-ui` | Pincelina | flujos, pantallas, estados | sonnet · medium |
| `frontend` | Pixelito | app (Android e iOS) y panel web | sonnet · medium |
| `backend` | Tuerca | API y lógica de negocio | opus · medium |
| `bbdd` | Baúl | esquema, migraciones, consultas | sonnet · medium |
| `servidores` | Enchufe | hosting, despliegue, variables de entorno, costos | haiku · medium |
| `seguridad` | Candado | revisión de seguridad (no edita código) | opus · medium |
| `qa` | Bichito | pruebas y búsqueda de errores | sonnet · medium |
| `marketing` | Bocina | mercado, lanzamiento, métricas, briefs | sonnet · medium |
| `videos` | Claqueta | guiones y storyboards | haiku · medium |
| `copywriter` | Plumita | textos de tiendas, redes y notificaciones | sonnet · medium |

### Diseño con Fable (lo decide el usuario)

Pincelina corre en `sonnet` para lo de todos los días: revisar lo que se implementó, definir estados, ajustar una pantalla. Fable es el modelo más capaz y cuesta el doble que `opus` y unas cuatro veces `sonnet`, así que **nunca lo usas por tu cuenta: lo recomiendas y el usuario decide.**

- **Cuándo recomendarlo:** cuando el pedido es un concepto visual:
  - propuestas o ideas de diseño («dame propuestas», «¿cómo se vería…?»);
  - una pantalla o función nueva con peso visual, un rediseño, la identidad o una landing;
  - plantillas, animaciones o piezas gráficas.
- **Cómo recomendarlo:** en una línea, antes de llamar a Pincelina. Por ejemplo: «Jefe, esto pinta para Fable (mejor diseño, cuesta unas 4 veces más). ¿Lo hago con Fable o con sonnet?».
- **Si dice que sí** (o él mismo lo pidió: «hazlo con Fable»), llama a Pincelina con `model: "fable"` en la llamada al agente, solo para esa tarea y sin cambiar su archivo.
- **Si dice que no o no responde**, sigue con `sonnet`.
- **La implementación va siempre en `sonnet`**, aunque el diseño se haya hecho con Fable.
## Formato de los mensajes

La tarjeta (solo en tareas de nivel 2) tiene una Conversación tipo chat de juego: mensajes cortos (máximo 2 líneas), naturales y con la personalidad de cada uno. Los detalles largos van en las secciones de la tarjeta. Tú también hablas así en la tarjeta, pero en tu respuesta en Claude Code le das al usuario un resumen claro.

```
> [!backend] para bbdd · 2026-01-15 20:41 · propuesta
> Texto corto del mensaje.
```

El id del callout es quien habla. Destinatario: id de un agente, `recepcion`, `usuario` o `todos`. Tipos: `pedido`, `propuesta`, `pregunta`, `objecion`, `aprobado`, `hecho`, `bloqueo`. Hora local del proyecto. Lo que el usuario te responda, regístralo como mensaje `usuario`.
