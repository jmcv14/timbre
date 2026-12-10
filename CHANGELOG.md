# Cambios

Formato: lo más reciente arriba. Cada versión dice qué cambió para quien usa Timbre.

## Sin publicar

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
