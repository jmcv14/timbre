# Skills recomendadas

Timbre funciona sin nada más, pero algunos agentes rinden mejor con skills oficiales de Anthropic. No vienen copiadas en este repositorio porque no son nuestras ni todas tienen la misma licencia, así que se instalan desde sus catálogos oficiales con uno o dos comandos.

Los agentes las usan **solo si están instaladas**. Si no aparecen entre sus skills, trabajan igual.

## 1. Diseño de interfaces · `frontend-design`

Le da a Pincelina (UX) y a Pixelito (frontend) criterio para pantallas que no parezcan hechas en serie: tipografía, color, composición y jerarquía.

```text
/plugin install frontend-design@claude-plugins-official
```

El catálogo oficial (`claude-plugins-official`) viene activo por defecto en Claude Code. Si no lo tienes:

```text
/plugin marketplace add anthropics/claude-plugins-official
```

## 2. Documentos · Word, PDF, PowerPoint y Excel

Para que Plumita (textos) y Bocina (marketing) entreguen un brief, una presentación o una tabla como archivo listo para enviar.

```text
/plugin marketplace add anthropics/skills
/plugin install document-skills@anthropic-agent-skills
```

Trae `docx`, `pdf`, `pptx` y `xlsx`.

## 3. Extras útiles · `example-skills` (opcional)

```text
/plugin install example-skills@anthropic-agent-skills
```

Del mismo catálogo `anthropics/skills`. Los que más le sirven al equipo:

| Skill | Para qué | Quién la usa |
|---|---|---|
| `webapp-testing` | Probar una página web en el navegador | Bichito (QA), Pixelito |
| `skill-creator` | Convertir una tarea que repites en una skill propia | Tú, en la revisión semanal |
| `canvas-design`, `theme-factory` | Piezas gráficas y temas visuales | Pincelina, Bocina |
| `mcp-builder` | Construir un servidor MCP | Tuerca (backend) |

`example-skills` también trae `frontend-design`. **Instala solo una de las dos** (la del paso 1 o esta) para no tenerla repetida.

## Qué agente usa qué

| Agente | Skills que aprovecha |
|---|---|
| 🎨 Pincelina | `frontend-design` |
| 📱 Pixelito | `frontend-design`, `webapp-testing` |
| 🐞 Bichito | `webapp-testing` |
| ✒️ Plumita | `docx`, `pdf`, `pptx` |
| 📣 Bocina | `pptx`, `docx`, `xlsx` |

Para que un agente pueda usar skills, su lista `tools:` incluye `Skill`. Si agregas un agente propio que deba usarlas, recuerda ponerlo.

## Sobre las licencias

- Las skills de `anthropics/skills` son de Anthropic. Su README dice que son para demostración y aprendizaje, y muchas son Apache 2.0, pero no todas.
- Antes de copiarlas o modificarlas en tu propio repositorio, revisa el archivo `LICENSE.txt` de cada una.
- Timbre solo te da los comandos para instalarlas desde su fuente.

## Skills de tu cuenta de Claude

Si usas Claude desde una cuenta de empresa o equipo, puede que ya tengas skills activas sin instalar nada (de documentos, de investigación, etc.). Los agentes las ven igual que las de un plugin. Escribe `/skills` para ver cuáles tienes.
