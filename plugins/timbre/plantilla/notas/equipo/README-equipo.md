# Cómo funciona el equipo

Le hablas solo a **Timbre** (recepción) en Claude Code. Ella decide cuánta gente necesita tu pedido, le da a cada agente exactamente lo que necesita y te entrega un resumen.

## Los niveles

| Nivel | Ejemplos | Quién trabaja |
|---|---|---|
| **0 · Directo** | «¿Cuántos productos puede tener un usuario gratis?», «Corrige ese error de tipeo» | Solo Timbre |
| **1 · Rápido** | «El botón de guardar no se ve», «Cambia el texto del aviso», «Arregla el error del login» | Timbre directo; un agente solo si es largo o de otra especialidad |
| **2 · Completo** | «Agrega moderación al admin», «Nuevo plan de pago», «Cambiemos la tabla de usuarios» | El equipo que haga falta, con tarjeta y revisión cruzada |

Timbre te dice qué nivel eligió. Si crees que es otro, díselo: «Hazlo como nivel 2».

## Por qué no se gastan tokens de más

- **Obsidian primero.** Todos consultan [[00-mapa]] antes de tocar el proyecto. `notas/decisiones.md` se busca por palabras, nunca se lee completo. Cada área técnica tiene su ficha en `docs/mapa/`: nadie abre un mapa gigante.
- **Paquete de contexto.** Timbre le pasa a cada agente la tarjeta, las notas y los archivos exactos. El agente lee solo eso.
- **Búsqueda con límite.** Si después de 2 búsquedas no encuentran algo, preguntan en vez de seguir buscando.
- **Revisores solo cuando aplica.** Candado solo revisa datos, permisos, pagos y archivos. Baúl, solo cambios en la base de datos.
- **Respuestas cortas.** Cada agente le responde a Timbre en máximo 10 líneas. El detalle queda en la tarjeta.
- **Timbre piensa, el resto ejecuta.** Timbre usa el modelo más capaz con esfuerzo alto porque analiza y decide a quién despertar. Los agentes trabajan con esfuerzo medio: `opus` solo para Tuerca (backend) y Candado (seguridad), `haiku` para Enchufe y Claqueta, y `sonnet` para el resto.
- **Nadie adivina.** Si a un agente le falta un requisito, se detiene y se lo pide a Timbre. Ella lo busca en las notas y, si no está, te pregunta a ti. Tu respuesta queda guardada para que no te lo vuelvan a preguntar.
- **No cargan lo que no necesitan.** Los agentes no leen tu CLAUDE.md (`omitClaudeMd: true`): Timbre les pasa solo las reglas que aplican.
- **Tope de turnos.** Cada agente tiene un máximo (`maxTurns`): 8 a 12 para revisores y textos, 15 a 25 para los que programan.
- **Un solo lugar por cosa.** Detalle técnico en la ficha del área, decisión en una línea en `decisiones.md`, `AGENTS.md` solo para lo global. Nada se escribe tres veces.
- **Las notas mejoran solas.** Lo que se descubre se anota en «Para las notas» y Lupa lo pasa a Obsidian al cerrar.

## Consejos para ti

- Día de cosas pequeñas: escribe `/effort medium` para que Timbre no piense a fondo cada pregunta simple. Vuelve a `/effort high` para tareas grandes.
- Un tema nuevo, sin relación con el anterior: escribe `/clear` antes de pedirlo.
- Para ver cuánto llevas gastado: `/usage`.
- Mientras más claras estén tus notas, más barato sale cada pedido.

## Revisión semanal (5 minutos)

1. `/usage`: mira cuánto gastaste y qué consumió más.
2. Si un agente en `opus` gasta mucho y sus tareas son simples, pásalo a `sonnet` en su archivo.
3. Si un agente se queda sin turnos seguido, súbele `maxTurns` o revisa si el mapa le está dando bien las rutas.
4. `/timbre:revisar-equipo`: mide `AGENTS.md`, las fichas y `decisiones.md` y te dice qué partir o aligerar.
5. Si repites mucho un tipo de tarea (por ejemplo «agregar una pantalla»), conviértela en skill: una receta fija que el agente sigue sin razonar todo desde cero.

## Dónde ver la conversación

- **En Obsidian:** cada tarjeta de esta carpeta muestra los mensajes con el color y el ícono de cada agente. Activa el fragmento CSS `equipo-timbre` (Ajustes › Apariencia › Fragmentos CSS).
- **En la Sala del equipo:** abre `sala-del-equipo.html` en Chrome o Edge y elige la carpeta `notas/equipo`. Los personajes hablan con globos y se actualiza sola. También puede leer las tarjetas desde un repositorio de GitHub (con un token de solo lectura).

## El equipo

| Personaje | id | Rol | Modelo · esfuerzo |
|---|---|---|---|
| Timbre | `recepcion` | Recepción y coordinación (sesión principal) | el más capaz · high |
| Lupa | `analista-funcional` | Requisitos, criterios, notas y mapa | sonnet · medium |
| Pincelina | `ux-ui` | Flujos, pantallas y estados | sonnet · medium (fable para conceptos visuales) |
| Pixelito | `frontend` | App y panel web | sonnet · medium |
| Tuerca | `backend` | API y lógica de negocio | opus · medium |
| Baúl | `bbdd` | Esquema, migraciones y consultas | sonnet · medium |
| Enchufe | `servidores` | Despliegue, hosting y costos | haiku · medium |
| Candado | `seguridad` | Revisión de seguridad (no edita código) | opus · medium |
| Bichito | `qa` | Pruebas y búsqueda de errores | sonnet · medium |
| Bocina | `marketing` | Mercado, lanzamiento y métricas | sonnet · medium |
| Claqueta | `videos` | Guiones y storyboards | haiku · medium |
| Plumita | `copywriter` | Textos de tiendas, redes y avisos | sonnet · medium |

Para cambiar el modelo o el esfuerzo de un agente, edita las líneas `model:` y `effort:` de su archivo. Los de Timbre están en `.claude/settings.json`.
