# Cómo contribuir a Timbre

¡Gracias por querer ayudar! Timbre es de la comunidad de desarrolladores hispanohablantes y crece con lo que cada uno aprende usándolo.

## Qué puedes aportar

| Aporte | Dónde | Ejemplo |
|---|---|---|
| **Mejorar un agente** | `plugins/timbre/agents/` | Que Bichito pruebe accesibilidad; que Baúl sepa de un motor de base de datos nuevo |
| **Agente nuevo** | `plugins/timbre/agents/` | Datos, móvil nativo, documentación técnica, soporte |
| **Skill nueva** | `plugins/timbre/skills/<nombre>/SKILL.md` | Una receta que repites mucho: «agregar una pantalla», «preparar un lanzamiento» |
| **Plantillas** | `plugins/timbre/plantilla/` | Mejor ficha de área, mejor tarjeta |
| **Guías y ejemplos** | `guias/`, `ejemplos/` | Una tarjeta real de tu proyecto (sin datos privados) |
| **Variantes del idioma** | `guias/personalizar.md` | Cómo ajustarlo a español de México, Argentina, España… |
| **Errores** | *Issues* | Algo que no funcionó al instalar o al usarlo |

## Reglas de la casa

1. **Español claro y simple.**
   - Frases cortas, voz activa.
   - Tutea.
   - Sin jerga innecesaria.
   - Si usas un término en inglés (*commit*, *pull request*), que sea el que todo el mundo usa.
2. **Barato en tokens.** Todo cambio a un agente debe mantener o bajar lo que lee y escribe. Si un agente nuevo lee de más, no entra.
3. **Un solo lugar por cosa.** No dupliques reglas entre agentes, guías y plantillas. Si algo aplica a todos, va en `plantilla/claude/equipo.md`.
4. **Nada de datos privados.**
   - Ejemplos con proyectos y nombres inventados.
   - Sin rutas de tu PC.
   - Sin llaves, tokens ni correos.
5. **Probado de verdad.** Cuenta en el *pull request* en qué proyecto lo probaste (sin datos privados), qué pediste y qué gastó (`/usage`).
6. **Estructura común de los agentes.** Respeta las secciones de [guias/crear-un-agente.md](guias/crear-un-agente.md).

## Paso a paso

1. Haz un *fork* del repositorio y crea una rama: `git checkout -b mejora/bichito-accesibilidad`.
2. Haz tu cambio.
   - Si es un agente, prueba el plugin en local:

     ```text
     /plugin marketplace add ./ruta/a/tu/fork
     /plugin install timbre@timbre
     ```

   - Si tienes la CLI, valida el plugin con `claude plugin validate ./plugins/timbre`.
3. Si tu cambio se nota para el usuario, agrega una línea en `CHANGELOG.md`, en «Sin publicar».
4. Abre el *pull request* con la plantilla. Uno por tema: es más fácil de revisar.

## Cómo se decide

- Las propuestas grandes (agente nuevo, cambio del flujo de niveles) empiezan como *issue* de tipo «Idea». Así se discuten antes de que alguien invierta horas.
- Se acepta lo que mantiene a Timbre **simple, barato y en español**. Si algo es muy específico de un stack, mejor como ejemplo de ficha o como skill aparte.

## Código de conducta

Al participar aceptas el [Código de conducta](CODE_OF_CONDUCT.md). En corto: respeto, paciencia con quien empieza y críticas al trabajo, nunca a la persona.
