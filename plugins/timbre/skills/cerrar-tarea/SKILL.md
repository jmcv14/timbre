---
name: cerrar-tarea
description: Lista de cierre del equipo Timbre - anota cada cosa en UN solo lugar (ficha del área, una línea en decisiones, AGENTS.md solo si es global), pasa "Para las notas" a Obsidian, revisa límites de tamaño y cierra la tarjeta. Úsala al terminar cualquier tarea que haya cambiado código, flujos o reglas.
argument-hint: "[ruta de la tarjeta, si es nivel 2]"
---

# Cerrar una tarea

Antes de cerrar verifica el riesgo real y las pruebas. Si corresponde Candado exige APROBADA para el estado final, con base, HEAD y rutas cubiertas. Si falta, cambió el código, hay críticos o quedaron pruebas necesarias pendientes, marca bloqueada y detente.

Cada cosa se anota en **un solo lugar**. Recorre esta lista en orden y salta lo que no aplique.

1. **Detalle técnico → ficha del área** (`docs/mapa/<area>.md`).
   - Anota lo que cambió: archivos, flujo, regla de producto del área o trampa nueva.
   - Corrige lo que ya no sea cierto.
   - Si no hay ficha para el área, créala desde `docs/mapa/_plantilla-ficha.md` y agrega su fila en `docs/MAPA.md`.
2. **Decisión del usuario → una línea arriba en `notas/decisiones.md`.**
   - Formato: `- AAAA-MM-DD | **Decidido** o **Propuesta** (cita corta del usuario) | qué se decidió → ficha`.
   - Unos 300 caracteres como máximo. No repitas el detalle de la ficha.
3. **`AGENTS.md` solo si** cambió una regla global, una trampa que afecta a varias áreas o el índice (área nueva, archivo clave movido).
4. **Tarjeta (si es nivel 2):**
   - pasa cada línea de «Para las notas» a la nota o ficha que corresponda;
   - actualiza `notas/equipo/00-mapa.md` si algo cambió de lugar;
   - pon **Estado:** cerrada.
5. **Límites:**
   - mide `AGENTS.md`: si pasa de 18 KB, mueve lo de un área a su ficha;
   - mide la ficha que tocaste: si pasa de 40 KB, pártela.
6. **Cierra tu respuesta** con `Mapa: actualizado (qué cambió)` o `Mapa: sin cambios`.

Nunca escribas en las notas secretos, llaves, contraseñas ni datos personales.

## Reglas

- Habla siempre en español, también en los mensajes cortos mientras trabajas.
