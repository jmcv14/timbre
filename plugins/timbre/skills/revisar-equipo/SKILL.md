---
name: revisar-equipo
description: Chequeo de salud del equipo Timbre - mide AGENTS.md, las fichas de docs/mapa y notas/decisiones.md, busca reglas repetidas en varios lugares, fichas sin fila en el índice y tarjetas abiertas, y propone qué aligerar. Úsala una vez por semana.
disable-model-invocation: true
---

# Revisión del equipo (5 minutos)

Solo lees y propones. No cambies nada sin el visto bueno del usuario.

1. **Tamaños:**
   - `AGENTS.md`: límite 18 KB. Si se pasa, propone qué viñetas de un área mover a su ficha.
   - Cada `docs/mapa/*.md`: límite 40 KB. Si una se pasa, propone cómo partirla.
   - `notas/decisiones.md`: solo informa el tamaño. Se lee con Grep, así que puede crecer.
2. **Índice:**
   - fichas en `docs/mapa/` sin fila en `docs/MAPA.md`;
   - filas que apuntan a archivos que no existen.
3. **Duplicados:** busca frases largas (más de 80 caracteres) que aparezcan a la vez en `AGENTS.md` y en una ficha. Propone dejarlas en un solo lugar.
4. **Tarjetas abiertas:** tarjetas de `notas/equipo/` con **Estado** distinto de `cerrada` y más de 7 días.
5. **Mapa del equipo:** campos `<por completar>` en `notas/equipo/00-mapa.md`.
6. **Agentes:** recuérdale al usuario mirar `/usage`:
   - si un agente en `opus` hace tareas simples, que lo pase a `sonnet`;
   - si alguno se queda sin turnos seguido, que le suba `maxTurns`.

Entrega una tabla corta: hallazgo → archivo → propuesta. Termina preguntando qué quiere aplicar.

## Reglas

- Habla siempre en español, también en los mensajes cortos mientras trabajas.
