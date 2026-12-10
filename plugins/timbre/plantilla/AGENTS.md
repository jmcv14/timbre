## Reglas de trabajo para la IA (leer antes de cada tarea)

- **Antes de empezar:** usa este archivo como punto de partida; ve al índice y abre solo la ficha del área en `docs/mapa/`. Si la ficha no coincide con el código real, confía en el código y corrige la ficha.
- **Control del PC:** pide permiso antes de usar el navegador, mover el mouse, escribir en una ventana o manejar la interfaz del equipo del usuario.
- **Al terminar CADA tarea (obligatorio): cada cosa se anota en UN solo lugar.** El detalle técnico (archivos, flujo, regla de producto o trampa de un área) va en la ficha del área en `docs/mapa/`. Una decisión del usuario va en `notas/decisiones.md` como una línea corta que apunta a la ficha, sin repetir el detalle. Este archivo solo cambia si cambia una regla global, una trampa que afecta a varias áreas o el índice. Cierra siempre tu respuesta con `"Mapa: actualizado (qué cambió)"` o `"Mapa: sin cambios"`.
- **Todas las plataformas por igual:** si el proyecto corre en varias plataformas (Android e iOS, varios navegadores), todo arreglo se piensa para todas con un solo camino de código; si algo solo se pudo probar en una, se dice.
- **Límites:** `AGENTS.md` ≤ 18 KB (se carga en cada sesión; mídelo por tamaño, no por líneas). Una ficha de `docs/mapa/` ≤ 40 KB: si crece más, pártela. Nada temporal de una sola tarea (hashes de commit, fechas de despliegue) en este archivo.

# <Nombre del proyecto>

<Una o dos frases: qué es, para quién, en qué país o mercado. Zona horaria del proyecto: <p. ej. America/Bogota>.>

## Stack y comandos

- **<Parte 1, p. ej. app móvil>:** <tecnologías y versiones>. Comandos: `<instalar>`, `<correr>`, `<probar>`, `<revisar tipos>`.
- **<Parte 2, p. ej. API>:** <tecnologías y versiones>. Comandos: `<compilar>`, `<probar>`, `<correr>`.

## Carpetas

- `<carpeta>/`: <qué hay adentro, en una línea>.
- `docs/`: `MAPA.md` (índice) y `mapa/` (una ficha por área). `notas/`: bóveda de Obsidian de negocio y producto.

## Índice

Cada área tiene su ficha en `docs/mapa/` (tabla completa en `docs/MAPA.md`). Abre solo la ficha que necesitas: ahí están el detalle, las reglas de producto y las trampas de esa área.

- **<Área>:** `<area>.md` · `<archivo clave>`, `<archivo clave>`.
- **Decisiones:** `notas/decisiones.md` (con Grep, nunca completo) · **Producto y negocio:** `notas/` (índice `notas/README.md`).

## Componentes compartidos

- <Componentes que se reutilizan en varias áreas y cómo usarlos. Una línea cada uno.>

## Reglas

- Ramas: <rama principal de cada repo y desde dónde se despliega>.
- Antes de cambiar un flujo, aplica el cambio en todos los lugares que comparten esa lógica.
- <Reglas de producto que aplican a TODO el proyecto: voz, privacidad, idioma, qué nunca hacer. Las de una sola área van en su ficha.>

## Trampas

- <Errores que ya pasaron y afectan a varias áreas: qué pasó, cómo evitarlo. Las de una sola área van en su ficha.>

## Notas del proyecto

La bóveda de Obsidian es `notas/`. Antes de trabajar, busca en `notas/decisiones.md` y lee las notas relacionadas; `notas/README.md` es el índice. Registra decisiones y propuestas nuevas arriba en `notas/decisiones.md` con fecha y estado (Decidido / Propuesta).
