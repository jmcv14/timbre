# Cambios

Formato: lo más reciente arriba. Cada versión dice qué cambió para quien usa Timbre.

## Sin publicar

## 2.2.0 · revisión y actualización de proyectos

- El riesgo prevalece sobre el tamaño. Candado recibe evidencia desde el inicio y solo puede leer. Una revisión requerida incompleta bloquea el cierre.
- Solo Timbre actualiza las tarjetas. Escrituras en paralelo con worktrees verificados o ejecución en serie.
- El protocolo de delegación se carga bajo demanda. Usa `/timbre:actualizar` o el instalador manual con `--actualizar` para migrar las copias originales con respaldo.
- Pruebas locales con `bash scripts/pruebas-timbre.sh`.

## 2.1.0 · lista probada para publicar en las tiendas

- **Nueva skill `publicar-app`:** lo aprendido publicando una app real (React Native con Expo) que pasó la revisión de Google Play y App Store a la primera. Cubre la revisión como parte del calendario, cuentas de desarrollador, permisos de Android que agregan las librerías, textos de permisos y manifiesto de privacidad en iOS, notificaciones push en los dos sistemas, acceso con Google y Apple, compras dentro de la app, capturas, eliminación de cuenta, versiones y OTA con EAS, y la prueba final antes de enviar.
- **Timbre la consulta antes de recomendar** algo sobre las tiendas. Si la pregunta no está en la lista, lo dice y lo verifica en la documentación oficial en vez de suponer.
- Para tenerla: actualiza el plugin. Si instalaste con los scripts, vuelve a correrlos (no pisan tus archivos) y copia la línea nueva de «Cómo está organizado el proyecto» de `plugins/timbre/plantilla/claude/equipo.md` a tu `.claude/equipo.md`.

## 2.0.0 · Timbre hace el trabajo; los especialistas, solo cuando conviene

**Qué cambió, en simple.** Antes, una tarea grande (nivel 2) obligaba a un recorrido fijo: Lupa analizaba, cada área hacía su plan, había una revisión cruzada (Candado, Pincelina, Bichito) y Lupa cerraba. En uso real eso salía caro: cada agente arranca de cero y en cada pase se perdía un poco de contexto, a veces dos agentes repetían trabajo, y los agentes se quedaban sin turnos a mitad de tarea y había que reanudarlos. Ahora:

- **Timbre lo hace ella, también lo grande:** entiende, planea, programa, prueba y anota en el mapa y en las decisiones al terminar. Los niveles 0 y 1 siguen igual. El nivel 2 pasa a significar «tarea grande o riesgosa»: abre una tarjeta, escribe requisitos y plan y **te pide el visto bueno** cuando toca (esquema de la base de datos, borrar datos, producción, dinero, contradecir una decisión tuya).
- **Los especialistas son opcionales.** Timbre solo delega para: piezas realmente **en paralelo**, una **revisión con ojos frescos** (Candado en seguridad, con el código y no con sus conclusiones), **investigar** en la web o en muchos archivos, **otra especialidad** (marketing, textos, videos) y **diseño con Fable** si lo apruebas. Nunca «por si acaso» ni para que alguien opine.
- **Ya no son obligatorios:** el análisis previo de Lupa, las rondas de revisión cruzada, la verificación de Bichito y el cierre de Lupa. Lupa sigue disponible si pides requisitos o documentación, Bichito para pruebas grandes y Pincelina para revisar una pantalla nueva.
- **Nueva sección «Cómo delegar bien»:** el encargo va completo en el mensaje, un commit por cada parte terminada, un tope de turnos realista, si un agente se queda sin turnos se reanuda con lo pendiente (no desde cero) y Timbre revisa lo entregado antes de dártelo por hecho.
- **Sesiones cortas para gastar menos cuota.** Cada mensaje vuelve a leer todo el contexto, así que una sesión larga sale cara. Cuando la conversación ronda los 200.000 tokens (Claude Code lo muestra o avisa que va a compactar), antes de un cambio grande o de un pedido sin relación, Timbre termina lo que hace, deja un traspaso corto (en la tarjeta o en `notas/equipo/traspaso-AAAA-MM-DD.md`) y te pide seguir en una sesión nueva: «Hola Timbre, sigue con el traspaso de hoy». Esto reemplaza al aviso suelto de `/clear`.
- **Se conserva:** memoria ordenada (`notas/decisiones.md`, fichas en `docs/mapa/`, «cada cosa en un solo lugar», Obsidian primero), español, la voz de Timbre, los niveles 0 y 1, el ahorro de tokens y la tarjeta (ahora solo para tareas grandes).
- El README, las guías, el ejemplo de tarjeta, la plantilla de tarjeta y las skills `nueva-tarea` y `cerrar-tarea` se ajustaron a este flujo. Las descripciones de Lupa y Bichito ya no dicen que siempre los llaman.

**Cómo actualizar.** El comportamiento de Timbre vive en `.claude/equipo.md` de tu proyecto. Actualiza el plugin (reinstálalo desde `/plugin`) y vuelve a correr `/timbre:instalar`: al ver un `equipo.md` de la versión 1.x te pregunta si quieres actualizarlo y, si dices que sí, guarda el tuyo como `.claude/equipo.v1.md` de respaldo. Después cierra y abre Claude Code. Si instalaste con los scripts, copia a mano `plugins/timbre/plantilla/claude/equipo.md` sobre tu `.claude/equipo.md` (guardando antes tus cambios propios). Tus notas, fichas y decisiones no se tocan.

**Si quieres delegar más como antes**, díselo: «que Lupa me arme los requisitos», «que Candado revise esto», «hazlo en paralelo con Tuerca y Pixelito», «que Bichito pruebe todo». Los 11 agentes siguen instalados y con su misma especialidad y modelo.

## 1.2.1 · ajustes tras la primera prueba real

- README: qué hace cada comando y cómo instalar desde la app de escritorio (el primer comando abre una ventana y ya instala).
- Las skills hablan siempre en español, también en los mensajes de avance.

## 1.2.0 · más fácil de empezar

- «Empieza en 1 minuto» al inicio del README: tres comandos, cerrar y abrir Claude Code, y escribir «Hola Timbre».
- La primera vez, Timbre se presenta en pocas líneas y ofrece armar el mapa. Ya no hace falta saber de `/timbre:armar-mapa`.
- `/timbre:instalar` y los scripts terminan con un solo paso claro; Obsidian y las skills quedan como opcionales.
- Consejos para el plan Pro (`/model sonnet`) y para planes sin `opus` (Timbre llama a Tuerca y Candado con `sonnet`).
- Preguntas frecuentes: nueva sección «Si algo falla al instalar».

## 1.1.1 · Fable lo decide el usuario

- Fable lo decide el usuario: Timbre lo recomienda para conceptos visuales y solo lo usa con su visto bueno. Pixelito implementa siempre en `sonnet`.

## 1.1.0 · diseño con Fable y skills recomendadas

- Diseño con Fable: Pincelina usa `sonnet` y Timbre la llama con `fable` solo para conceptos visuales (propuestas, rediseños, pantallas nuevas).
- Skills recomendadas: guía con los comandos oficiales (diseño y documentos). Pincelina, Pixelito, Bichito, Plumita y Bocina pueden usar skills (`Skill` en sus herramientas) cuando están instaladas.

## 1.0.0 · primera versión pública

- Timbre en recepción con niveles 0, 1 y 2, paquete de contexto y un solo lugar por cosa.
- 11 agentes: Lupa (requisitos), Pincelina (UX), Pixelito (frontend), Tuerca (backend), Baúl (base de datos), Enchufe (servidores), Candado (seguridad), Bichito (QA), Bocina (marketing), Claqueta (videos) y Plumita (textos).
- Skills: `instalar`, `armar-mapa`, `nueva-tarea`, `cerrar-tarea` y `revisar-equipo`.
- Plantillas:
  - `CLAUDE.md`, `AGENTS.md` (≤ 18 KB) y un mapa por fichas (`docs/mapa/`);
  - una bóveda de Obsidian con decisiones, pendientes, el mapa del equipo y la tarjeta;
  - los colores por agente;
  - la Sala del equipo.
- Instalación como plugin o con los scripts `instalar.sh` e `instalar.ps1`.
- Lista de plataformas (Android e iOS) para Pixelito y Bichito.
