# Preguntas frecuentes

## Si algo falla al instalar

**Escribo `/plugin` y no aparece nada.**
Tu Claude Code está desactualizado. En la terminal escribe `claude update` y vuelve a abrirlo. Si no tienes cómo actualizar, usa la opción B del README (copiar los archivos con el script).

**Escribí «Hola Timbre» y me contestó Claude normal, sin presentarse como Timbre.**
Casi siempre es porque no cerraste Claude Code después de `/timbre:instalar`. Ciérralo, ábrelo otra vez **en la carpeta de tu proyecto** y vuelve a saludar. Si sigue igual, revisa que tu `CLAUDE.md` tenga las líneas `@AGENTS.md` y `@.claude/equipo.md`.

**`/timbre:instalar` dice que no encuentra la plantilla.**
El plugin quedó a medias. Desinstálalo con `/plugin uninstall timbre@timbre` e instálalo otra vez.

**La cuota se me acaba muy rápido.**
Escribe `/model sonnet` para que Timbre piense con un modelo más económico, y `/effort medium` si vas a hacer varias cosas pequeñas seguidas. Revisa tu consumo con `/usage`.

**Un agente falla porque mi plan no tiene `opus`.**
Dile a Timbre «mi plan no tiene opus». Desde ahí llama a Tuerca y a Candado con `sonnet`. Si instalaste con el script, también puedes cambiar `model: opus` por `model: sonnet` en `.claude/agents/backend.md` y `.claude/agents/seguridad.md`.

## Dudas generales

**¿Necesito Obsidian?**
No. Las notas son Markdown normal y Timbre las lee igual. Obsidian solo hace que las tarjetas se vean con los colores de cada agente y que la bóveda sea cómoda de navegar.

**¿Sirve para cualquier stack?**
Sí. Los agentes son por especialidad, no por tecnología. Lo propio de tu stack va en tus fichas de `docs/mapa/` (sección «Trampas»), que llena `/timbre:armar-mapa`.

**¿Por qué Timbre trabaja sola, incluso en lo grande?**
Porque llamar a un agente tiene un costo fijo: arranca de cero, lee su encargo, responde, y en cada pase se pierde algo de contexto. En la versión 1 el nivel 2 obligaba a un recorrido fijo de agentes (análisis, planes, revisión cruzada, pruebas y cierre) y en la práctica se gastaba más, los agentes se quedaban sin turnos a mitad de tarea y se duplicaba el trabajo. Desde la 2.0 Timbre lo hace ella y solo delega lo que de verdad ayuda: piezas en paralelo, una revisión de seguridad con ojos frescos, investigar en la web o en muchos archivos, marketing, textos y videos, y diseño con Fable si lo apruebas.

**Quiero que delegue más, como antes. ¿Se puede?**
Sí. Los 11 especialistas siguen instalados. Pídelo directo: «que Lupa me arme los requisitos», «que Candado revise esto», «hazlo en paralelo con Tuerca y Pixelito», «que Bichito pruebe todo». Si quieres volver siempre al recorrido completo, agrégalo como regla en `.claude/equipo.md`.

**Timbre me dijo que abramos una sesión nueva. ¿Por qué?**
Cada mensaje vuelve a leer todo el contexto, así que una sesión larga gasta mucha más cuota por pedido. Cuando ronda los 200.000 tokens, o antes de un cambio grande o un pedido sin relación, Timbre deja un traspaso corto en `notas/equipo/traspaso-AAAA-MM-DD.md` (o en la tarjeta). Abre una sesión nueva (o escribe `/clear`) y dile: «Hola Timbre, sigue con el traspaso de hoy». Ella lee el traspaso, no todo el historial.

**Actualicé a la 2.0 y Timbre se comporta igual que antes.**
El comportamiento vive en `.claude/equipo.md` de tu proyecto. Reinstala el plugin y vuelve a correr `/timbre:instalar`: al ver un `equipo.md` de la versión 1.x te pregunta si quieres actualizarlo (y guarda el tuyo como `.claude/equipo.v1.md`). Con los scripts, copia a mano `plugins/timbre/plantilla/claude/equipo.md` sobre el tuyo, guardando antes tus cambios propios. Luego cierra y abre Claude Code.

**¿Cuánto ahorra?**
Depende del proyecto. Las fuentes del ahorro son estas:
- lo que se carga en cada sesión está acotado (≤ 18 KB);
- los agentes no cargan `CLAUDE.md`;
- cada agente lee solo su paquete;
- los modelos van por dificultad;
- nadie repite una pregunta que ya está en `decisiones.md`.

Usa `/usage` una semana antes y otra después para medirlo en tu caso.

**¿Los agentes pueden hacer push o desplegar?**
No sin tu permiso explícito. Es una regla general de `.claude/equipo.md`. Tampoco usan el navegador ni controlan tu PC sin preguntar.

**¿Qué pasa si ya tengo un `CLAUDE.md` o un `AGENTS.md`?**
`/timbre:instalar` y los scripts nunca sobrescriben nada. A `CLAUDE.md` solo le agregan las dos líneas de importación. Tu `AGENTS.md` se queda como está y te ofrecen fusionarlo con la plantilla.

**Tengo otro plugin con un agente llamado `frontend`. ¿Choca?**
Claude Code los diferencia por plugin. Si hay dos con el mismo nombre, Timbre usa el nombre completo: `timbre:frontend`.

**¿Puedo usar solo algunos agentes?**
Sí. Borra los que no uses (por ejemplo `videos` y `marketing` en un proyecto interno) y quítalos de la tabla de `.claude/equipo.md`.

**¿Y si mi equipo humano también usa las notas?**
Mejor todavía. `decisiones.md` y las fichas son legibles para personas. Pon la bóveda en un repositorio privado y sincronízala con Obsidian Git.

**Encontré un error o tengo una idea.**
Abre un *issue* con la plantilla que corresponda. Si ya sabes cómo arreglarlo, un *pull request* es bienvenido. Mira [CONTRIBUTING.md](../CONTRIBUTING.md).
