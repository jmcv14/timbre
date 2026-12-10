# Cómo funciona Timbre por dentro

## Las piezas

| Pieza | Dónde vive | Quién la lee |
|---|---|---|
| **Timbre** (recepción) | `.claude/equipo.md`, importado desde `CLAUDE.md` | Tu sesión principal, siempre |
| **Índice del proyecto** | `AGENTS.md` (≤ 18 KB), importado desde `CLAUDE.md` | Tu sesión principal, siempre |
| **11 agentes** | `agents/*.md` del plugin o `.claude/agents/` | Cada uno cuando Timbre lo llama |
| **Fichas técnicas** | `docs/mapa/<area>.md` | Solo la que hace falta |
| **Mapa del equipo** | `notas/equipo/00-mapa.md` | Todos, primero |
| **Decisiones** | `notas/decisiones.md` | Todos, con Grep, nunca completo |
| **Tarjetas** | `notas/equipo/AAAA-MM-DD-*.md` | Los agentes de esa tarea |

`CLAUDE.md` solo tiene dos importaciones (`@AGENTS.md` y `@.claude/equipo.md`) y una regla corta sobre decisiones. Lo que se carga en cada sesión se mantiene pequeño a propósito.

## Paso 1 · clasificar

Timbre decide el nivel **antes** de mover a nadie y te lo dice en una línea («Jefe, esto es nivel 1. Lo arreglo yo.»). Si duda entre dos niveles, elige el menor. Tú puedes corregirla («hazlo como nivel 2»).

- **Nivel 0:** responde ella con las notas o hace el cambio de una línea.
- **Nivel 1:** lo hace ella, que es el camino corto. Llama a un agente solo si el trabajo es largo o de otra especialidad (marketing, videos, textos). Candado revisa si toca datos de usuarios, permisos, pagos o dinero.
- **Nivel 2:** flujo completo con tarjeta.

## Paso 2 · el paquete de contexto

Cada vez que Timbre llama a un agente, le manda exactamente esto:

```text
Tarjeta: notas/equipo/2026-01-15-favoritos.md
Tarea: guardar y quitar favoritos desde la ficha del producto. No tocar el diseño de la ficha.
Notas: notas/producto/favoritos.md
Fichas: docs/mapa/ficha-del-producto.md
Código: app/src/screens/ProductScreen.tsx, api/Controllers/FavoritesController.cs
Decisiones: un usuario invitado no guarda favoritos; máximo 200 por cuenta.
Entrega: el cambio hecho, pruebas en verde y un mensaje «hecho» en la tarjeta.
```

Los agentes **no cargan tu `CLAUDE.md`** (`omitClaudeMd: true`), así que toda regla que necesiten tiene que ir en el paquete. Es lo que más ahorra: cada agente empieza con unos pocos KB, no con todo el proyecto.

Si a un agente le falta algo, busca en este orden y se detiene apenas lo encuentra:

1. el mapa del equipo;
2. la nota que indica el mapa;
3. una búsqueda puntual (Grep con la palabra exacta, en la carpeta concreta);
4. el archivo, y solo la parte que necesita.

Si a las dos búsquedas no aparece, pregunta.

## Paso 3 · el flujo de nivel 2

1. **Tarjeta.** Timbre crea `notas/equipo/AAAA-MM-DD-nombre.md` (o usa `/timbre:nueva-tarea`) con tu pedido como primer mensaje.
2. **Análisis.** Lupa escribe:
   - objetivo;
   - requisitos numerados;
   - criterios *Dado / Cuando / Entonces*;
   - qué queda fuera de alcance;
   - preguntas abiertas.
3. **Plan.** Solo los agentes de las áreas afectadas proponen su parte, todavía sin código.
4. **Revisión cruzada**, solo donde aplica:
   - Baúl, si cambia el esquema;
   - Candado, si hay datos de usuarios, login, permisos, pagos o archivos;
   - Pincelina, si cambia una pantalla;
   - Enchufe, si cambia el despliegue o sube un costo.

   Máximo 2 rondas. Si no se ponen de acuerdo, decides tú.
5. **Tu visto bueno**, si el cambio:
   - toca el esquema;
   - borra datos;
   - toca producción;
   - cuesta dinero;
   - o contradice algo que decidiste.
6. **Implementación.** En paralelo, solo lo que no depende entre sí.
7. **Verificación.**
   - Bichito prueba contra los criterios. Si es una app móvil, pasa la lista de plataformas: teclado, modales, gesto de volver, barras y áreas seguras.
   - Candado revisa el cambio final si aplica.
   - Un hallazgo crítico bloquea el cierre.
8. **Cierre.** Lupa anota cada cosa en un solo lugar y Timbre te da el resumen: qué cambió, qué falta, riesgos.

## Paso 4 · cuando alguien necesita una respuesta

Los agentes nunca te hablan directo. Si a uno le falta un requisito:

1. Deja un mensaje `pregunta` para `recepcion` en la tarjeta y responde `BLOQUEADO: <pregunta>`.
2. Timbre busca la respuesta en las notas y en `decisiones.md`. Si está, responde ella y no te molesta.
3. Si no está, te pregunta. Si varios agentes tienen dudas, las junta en un solo mensaje (máximo 3 preguntas).
4. Tu respuesta queda en la tarjeta y, si va a durar, en `decisiones.md`.
5. Timbre vuelve a llamar al agente con la respuesta y lo que ya había avanzado, sin empezar de cero.

## Los mensajes de la tarjeta

Son mensajes cortos tipo chat, de máximo 2 líneas, con la personalidad de cada agente. Usan el formato de *callout* de Obsidian, así cada agente sale con su color e ícono:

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
| Lo que se descubrió en una tarea | «Para las notas» de la tarjeta | Lupa lo pasa a su lugar al cerrar |

## La Sala del equipo

`sala-del-equipo.html` es una página que lee las tarjetas y muestra a los agentes como personajes que hablan con globos. Ábrela en Chrome o Edge y elige la carpeta `notas/equipo`: se actualiza sola mientras el equipo trabaja.

También puede leer las tarjetas desde un repositorio de GitHub, con un token de solo lectura. Así ves al equipo desde el celular si sincronizas la bóveda con el plugin Obsidian Git.
