# Cómo funciona Timbre por dentro

## Las piezas

| Pieza | Dónde vive | Quién la lee |
|---|---|---|
| **Timbre** (recepción) | `.claude/equipo.md`, importado desde `CLAUDE.md` | Tu sesión principal, siempre |
| **Índice del proyecto** | `AGENTS.md` (≤ 18 KB), importado desde `CLAUDE.md` | Tu sesión principal, siempre |
| **11 especialistas** (opcionales) | `agents/*.md` del plugin o `.claude/agents/` | Cada uno solo cuando Timbre lo llama |
| **Fichas técnicas** | `docs/mapa/<area>.md` | Solo la que hace falta |
| **Mapa del equipo** | `notas/equipo/00-mapa.md` | Todos, primero |
| **Decisiones** | `notas/decisiones.md` | Todos, con Grep, nunca completo |
| **Tarjetas** | `notas/equipo/AAAA-MM-DD-*.md` | Timbre y los agentes de esa tarea (solo tareas grandes) |

`CLAUDE.md` solo tiene dos importaciones (`@AGENTS.md` y `@.claude/equipo.md`) y una regla corta sobre decisiones. Lo que se carga en cada sesión se mantiene pequeño a propósito.

## Paso 1 · clasificar

Timbre decide el nivel **antes** de empezar y te lo dice en una línea («Jefe, esto es nivel 1. Lo arreglo yo.»). El nivel no decide cuántos agentes llama: decide cuánto cuidado pone. Ante riesgo o duda de riesgo, usa nivel 2 aunque cambie una línea. Puedes pedir mayor nivel de revisión.

- **Nivel 0:** responde ella con las notas o hace el cambio de una línea sin riesgo.
- **Nivel 1:** ajuste local de bajo riesgo.
- **Nivel 2 (tarea grande o riesgosa):** también lo hace ella, con más cuidado y con tarjeta. Mira el paso 3.

## Paso 2 · cuándo y cómo delega

Por defecto, Timbre **no delega**: cada agente arranca de cero, lee su encargo y devuelve un resumen, y en cada pase se pierde algo de contexto. Llama a un especialista solo si:

- hay **piezas independientes que van en paralelo** (por ejemplo, la API y la app con un contrato fijo);
- hace falta una **revisión con ojos frescos**: Candado revisa seguridad (datos de usuarios, login, permisos, pagos, archivos subidos, servidores) con el código, no con las conclusiones de Timbre;
- hay que **investigar en la web o en muchos archivos** sin llenar su contexto;
- es **otra especialidad**: marketing, textos o videos (Bocina, Plumita, Claqueta);
- es **diseño con Fable** y tú lo aprobaste.

Nunca delega «por si acaso» ni para que alguien opine. Lupa (requisitos y documentación), Bichito (pruebas grandes) y Pincelina (revisar una pantalla nueva) quedan disponibles si los pides o la tarea los justifica.

Cuando delega, lo hace así:

1. **El encargo va completo en el mensaje**, porque el agente **no carga tu `CLAUDE.md`** (`omitClaudeMd: true`):

   ```text
   Tarjeta: notas/equipo/2026-01-15-favoritos.md
   Tarea: guardar y quitar favoritos desde la ficha del producto. No tocar el diseño de la ficha.
   Notas: notas/producto/favoritos.md
   Fichas: docs/mapa/ficha-del-producto.md
   Código: app/src/screens/ProductScreen.tsx, api/Controllers/FavoritesController.cs
   Decisiones: un usuario invitado no guarda favoritos; máximo 200 por cuenta.
   Entrega: el cambio hecho, pruebas en verde, un commit y un resumen de máximo 10 líneas.
   ```

2. Solo Timbre escribe en la tarjeta. Para escritores paralelos exige worktrees distintos verificados en el mismo commit inicial de integración. Si no puede verificarlos, trabaja en serie. Revisa cada commit antes de integrarlo.
3. **Un tope de turnos realista** (`maxTurns` en el archivo del agente): mejor dos encargos chicos que uno enorme.
4. **Si se queda sin turnos, se reanuda con lo pendiente**, no se empieza de cero.
5. **Timbre revisa lo entregado** antes de dártelo por hecho.

Si a un agente le falta algo, busca en este orden y se detiene apenas lo encuentra: el mapa del equipo, la nota que indica el mapa, una búsqueda puntual (Grep con la palabra exacta) y, al final, solo la parte del archivo que necesita. Si a las dos búsquedas no aparece, pregunta.

## Paso 3 · una tarea de nivel 2 (grande o riesgosa)

No es un recorrido fijo de agentes: es una forma de no equivocarte cuando algo es grande. Timbre hace todos los pasos.

1. **Tarjeta.** Crea `notas/equipo/AAAA-MM-DD-nombre.md` (o usa `/timbre:nueva-tarea`) con tu pedido como primer mensaje.
2. **Entender.** Lee el mapa y la ficha del área y escribe en la tarjeta:
   - objetivo;
   - requisitos numerados;
   - criterios *Dado / Cuando / Entonces*;
   - qué queda fuera de alcance;
   - preguntas abiertas (te las hace a ti, máximo 3).
3. **Plan.** Un plan corto en la tarjeta: qué cambia y en qué archivos.
4. **Tu visto bueno**, antes de programar, si el cambio:
   - toca el esquema de la base de datos;
   - borra datos;
   - toca producción;
   - cuesta dinero;
   - o contradice algo que decidiste.
5. **Implementar.** Ella. Las piezas realmente independientes pueden ir en paralelo a dos agentes.
6. **Probar.** Corre las pruebas del área y revisa el resultado. Si es una app móvil, pasa la lista de plataformas (teclado, modales, gesto de volver, barras y áreas seguras) y te dice qué solo pudo probar en un sistema. Para pruebas grandes puede llamar a Bichito.
7. **Revisión.** Cuando corresponde Candado, Timbre prepara desde la base original los commits, índice, cambios pendientes y archivos nuevos. Candado solo lee y devuelve su dictamen. Una revisión incompleta o un crítico bloquean el cierre.
8. **Anotar y entregar.** Cada cosa en un solo lugar y un resumen para ti: qué cambió, qué falta, riesgos.

## Paso 4 · cuando un agente necesita una respuesta

Los agentes nunca te hablan directo. Si a uno le falta un requisito:

1. Devuelve `BLOQUEADO: <pregunta>` a Timbre. Ella registra la pregunta en la tarjeta si existe.
2. Timbre busca la respuesta en las notas y en `decisiones.md`. Si está, responde ella y no te molesta.
3. Si no está, te pregunta. Si varios agentes tienen dudas, las junta en un solo mensaje (máximo 3 preguntas).
4. Tu respuesta queda en la tarjeta y, si va a durar, en `decisiones.md`.
5. Timbre vuelve a llamar al agente con la respuesta y lo que ya había avanzado, sin empezar de cero.

## Los mensajes de la tarjeta

Aparecen en las tareas grandes. Son mensajes cortos tipo chat, de máximo 2 líneas, con la personalidad de cada agente. Usan el formato de *callout* de Obsidian, así cada agente sale con su color e ícono:

```markdown
> [!backend] para bbdd · 2026-01-15 20:41 · propuesta
> ¿Te sirve una tabla Favorites con índice único por usuario y producto?

> [!bbdd] para backend · 2026-01-15 20:43 · aprobado
> De una. Le pongo borrado en cascada si se borra el producto.
```

- **Tipos de mensaje:** `pedido`, `propuesta`, `pregunta`, `objecion`, `aprobado`, `hecho`, `bloqueo`.
- **Destinatarios:** el id de un agente, `recepcion`, `usuario` o `todos`.

El detalle largo (requisitos, contratos de API, tablas) va en su sección de la tarjeta, no en el chat.

## Un solo lugar por cosa

| Qué | Dónde | Cómo |
|---|---|---|
| Detalle técnico de un área (archivos, flujo, regla, trampa) | `docs/mapa/<area>.md` | Se corrige en su sitio |
| Decisión del usuario | `notas/decisiones.md` | Una línea arriba, unos 300 caracteres, apunta a la ficha |
| Regla global o trampa que afecta a varias áreas | `AGENTS.md` | Solo si de verdad es de todo el proyecto |
| Lo que se descubrió en una tarea | «Para las notas» de la tarjeta (o directo, si no hay tarjeta) | Timbre lo pasa a su lugar al terminar |

## Sesiones largas: el traspaso

Cada mensaje vuelve a leer **todo** el contexto de la conversación, así que una sesión larga gasta mucha más cuota por pedido. Cuando el contexto ronda los **200.000 tokens** (Claude Code lo muestra o avisa que va a compactar), antes de un cambio grande o antes de un pedido sin relación con el anterior, Timbre:

1. deja en un punto seguro lo que hacía, con un commit si cambió código;
2. escribe un **traspaso corto** (en la tarjeta, o en `notas/equipo/traspaso-AAAA-MM-DD.md`) con lo hecho, lo que falta, las decisiones, ramas y commits, y lo pendiente de publicar;
3. te dice: «Jefe, esta sesión ya está muy larga; para gastar menos cuota sigamos en una nueva».

Tú abres una sesión nueva (o escribes `/clear`) y dices: «Hola Timbre, sigue con el traspaso de hoy». Ella lee primero el traspaso, no todo el historial.

## La Sala del equipo

`sala-del-equipo.html` es una página que lee las tarjetas y muestra a los agentes como personajes que hablan con globos. Ábrela en Chrome o Edge y elige la carpeta `notas/equipo`: se actualiza sola mientras el equipo trabaja.

También puede leer las tarjetas desde un repositorio de GitHub, con un token de solo lectura. Así ves al equipo desde el celular si sincronizas la bóveda con el plugin Obsidian Git.
