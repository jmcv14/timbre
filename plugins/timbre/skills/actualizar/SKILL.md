---
name: actualizar
description: Migra plantillas de Timbre respetando personalizaciones del proyecto.
disable-model-invocation: true
---

Usa el plugin ya actualizado. Para instalaciones manuales ejecuta desde la copia nueva del repositorio `bash scripts/instalar.sh --actualizar "<destino absoluto>"`. En modo plugin ejecuta desde el directorio de esta skill `bash ../../scripts/proyecto.sh plugin actualizar "<destino absoluto>"`. No ejecutes ambos. Si faltan Bash o Git, compara manualmente la plantilla `claude/equipo.md` con `.claude/equipo.md` y propone una fusión sin sobrescribir.

Informa del respaldo local y no lo incluyas en commits. Código 2 significa migración parcial. Muestra las diferencias de cada archivo pendiente, conserva las decisiones locales y pide permiso antes de fusionar personalizaciones. No declares éxito si quedan reglas incompatibles. Ante otros fallos detente y comunica el error. Reinicia Claude Code al terminar.
