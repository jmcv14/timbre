---
name: instalar
description: Instala el equipo Timbre en el proyecto actual. Copia las plantillas (CLAUDE.md, AGENTS.md, .claude/equipo.md, docs/MAPA.md, la bóveda notas/ y la Sala del equipo) sin pisar nada que ya exista. Úsala una sola vez por proyecto.
disable-model-invocation: true
argument-hint: "[carpeta del proyecto, por defecto la actual]"
---

# Instalar el equipo Timbre

Vas a dejar listo el equipo Timbre en el proyecto del usuario. Los 11 agentes ya vienen en el plugin; lo que falta es copiar las plantillas que definen a Timbre (la recepción), el mapa técnico y la bóveda de notas.

## Dónde están las plantillas

En la carpeta `plantilla/` del plugin: dos niveles arriba de la carpeta base de esta skill (`<carpeta base>/../../plantilla`). Si no la encuentras, detente y dile al usuario que reinstale el plugin.

Destino: la carpeta que te pasen como argumento o, si no hay argumento, la carpeta de trabajo actual.

## Pasos

1. **Revisa qué existe ya** en el destino: `CLAUDE.md`, `AGENTS.md`, `.claude/equipo.md`, `.claude/settings.json`, `docs/MAPA.md`, `docs/mapa/`, `notas/`. Nunca borres ni sobrescribas un archivo del usuario.
2. **Copia** (solo si el destino no existe):

   | Desde `plantilla/` | Hacia el proyecto |
   |---|---|
   | `AGENTS.md` | `AGENTS.md` |
   | `claude/equipo.md` | `.claude/equipo.md` |
   | `claude/settings.json` | `.claude/settings.json` |
   | `docs/MAPA.md` | `docs/MAPA.md` |
   | `docs/mapa/_plantilla-ficha.md` | `docs/mapa/_plantilla-ficha.md` |
   | `notas/README.md`, `notas/decisiones.md`, `notas/pendientes.md` | `notas/` |
   | `notas/equipo/00-mapa.md`, `notas/equipo/_plantilla-tarjeta.md`, `notas/equipo/README-equipo.md` | `notas/equipo/` |
   | `notas/obsidian/equipo-timbre.css` | `notas/.obsidian/snippets/equipo-timbre.css` |
   | `sala-del-equipo.html` | `sala-del-equipo.html` |

   **Excepción, actualizar a Timbre 2.0:** si `.claude/equipo.md` ya existe pero no contiene el título «Cómo delegar bien», es de una versión anterior (1.x). No lo reemplaces solo: cuéntale al usuario que la 2.0 cambió cómo trabaja Timbre (hace ella el trabajo y delega solo cuando conviene) y pregúntale si quiere actualizarlo. Con su sí, guarda el actual como `.claude/equipo.v1.md` (no se carga, queda de respaldo), copia el nuevo y avísale que si había personalizado algo (nombres, reglas propias del proyecto) lo recupere del respaldo. Si dice que no, déjalo igual.

3. **CLAUDE.md:**
   - Si no existe, copia `plantilla/CLAUDE.md`.
   - Si ya existe, no lo reemplaces: agrega al final solo las líneas que falten, `@AGENTS.md` y `@.claude/equipo.md`, cada una en su propia línea.
4. **Si `AGENTS.md` ya existía:** no lo toques. Dile al usuario que su `AGENTS.md` actual se queda como está y que la plantilla de referencia quedó en `<carpeta base>/../../plantilla/AGENTS.md`. Ofrécele fusionarlas después, con su visto bueno.
5. **Si `.claude/settings.json` ya existía:** no lo toques. Cuéntale que Timbre funciona mejor con `"model": "opus"` y `"effortLevel": "high"`, y que esas dos claves las puede agregar él.
6. **Resume en español simple y corto.** Lo importante primero:
   - en una línea, qué se copió y qué ya existía (sin listar archivo por archivo);
   - **el siguiente paso, destacado:** «Cierra Claude Code, ábrelo otra vez en esta carpeta y escribe: Hola Timbre». Ella se presenta y ofrece armar el mapa;
   - si tiene el plan Pro: `/model sonnet` para cuidar la cuota.

   Después, en una sección «Opcional»:
   - abrir `notas/` como bóveda en Obsidian y activar el fragmento CSS `equipo-timbre` (Ajustes › Apariencia › Fragmentos CSS);
   - las **skills recomendadas**, con sus comandos:

     ```text
     /plugin install frontend-design@claude-plugins-official
     /plugin marketplace add anthropics/skills
     /plugin install document-skills@anthropic-agent-skills
     ```

     Detalles en la guía `guias/skills-recomendadas.md` del repositorio de Timbre.

## Reglas

- Habla siempre en español, también en los mensajes cortos mientras trabajas.
- No inventes contenido del proyecto en las plantillas: los campos `<entre ángulos>` los llena `/timbre:armar-mapa` o el usuario.
- No hagas commit ni push.
- No uses el navegador ni controles el PC.
