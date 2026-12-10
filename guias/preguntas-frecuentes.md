# Preguntas frecuentes

**¿Necesito Obsidian?**
No. Las notas son Markdown normal y Timbre las lee igual. Obsidian solo hace que las tarjetas se vean con los colores de cada agente y que la bóveda sea cómoda de navegar.

**¿Sirve para cualquier stack?**
Sí. Los agentes son por especialidad, no por tecnología. Lo propio de tu stack va en tus fichas de `docs/mapa/` (sección «Trampas»), que llena `/timbre:armar-mapa`.

**¿Por qué Timbre trabaja sola en los niveles 0 y 1?**
Porque llamar a un agente tiene un costo fijo: arranca de cero, lee su paquete y responde. Para un error con causa clara sale más barato y más rápido que lo arregle quien ya tiene el contexto. El equipo completo rinde en lo grande.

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
