# Mapa técnico

Cada área vive en su propio archivo en `docs/mapa/`: abre solo el que necesitas. Cuando el proyecto dice «MAPA «Sección»», es la fila de esa sección en esta tabla.

Cadena común del proyecto: <p. ej. pantalla → hook → cliente HTTP → controlador → servicio → base de datos>.

## Áreas

| Sección | Archivo | Tamaño |
|---|---|---|
| <Nombre del área> | [`mapa/<area>.md`](mapa/<area>.md) | <KB> |

## Cómo se mantiene

- Un dato técnico se anota en UN solo lugar: la ficha del área en `docs/mapa/`. `AGENTS.md` solo cambia si cambia una regla global o el índice; `notas/decisiones.md` guarda la decisión en una línea corta que apunta a la ficha.
- Área nueva: copia `mapa/_plantilla-ficha.md` con el nombre del área y agrega una fila en esta tabla.
- Al tocar un área, revisa su ficha: si no coincide con el código, manda el código y se corrige la ficha.
- Una ficha que pase de 40 KB se parte en dos.
