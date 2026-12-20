---
name: nueva-tarea
description: Crea la tarjeta de una tarea grande o riesgosa (nivel 2) en notas/equipo/ con la plantilla del equipo Timbre y el pedido del usuario como primer mensaje. Timbre la usa al empezar una tarea grande; el usuario también puede llamarla.
argument-hint: "<nombre corto de la tarea>: <pedido del usuario>"
---

# Nueva tarjeta de tarea

1. Nombre del archivo: `notas/equipo/AAAA-MM-DD-<nombre-corto>.md`.
   - Fecha de hoy en la zona horaria del proyecto (la dice `AGENTS.md`).
   - Nombre corto en minúsculas y con guiones.
   - Si ya existe, agrega `-2`.
2. Contenido: copia `notas/equipo/_plantilla-tarjeta.md`.
   - Si no existe en el proyecto, usa la estructura de abajo.
   - Registra la BASE_SHA original y las rutas con cambios previos, o indica que falta base. Pon **Nivel:** 2 y **Estado:** entender.
3. Primer mensaje en **Conversación**, con el pedido sin secretos ni datos personales:

   ```
   > [!usuario] para recepcion · AAAA-MM-DD HH:MM · pedido
   > <pedido del usuario>
   ```

4. Responde con la ruta de la tarjeta y el siguiente paso: Timbre escribe los requisitos y criterios de aceptación en la tarjeta y luego el plan.

Estructura mínima (si falta la plantilla): `# Tarea: <nombre>`, **Nivel**, **Estado**, y las secciones `## Conversación`, `## Requisitos y criterios de aceptación`, `## Plan`, `## Hecho`, `## Para las notas`, `## Pendiente y riesgos`.

## Reglas

- Habla siempre en español, también en los mensajes cortos mientras trabajas.
