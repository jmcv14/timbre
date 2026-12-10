---
name: armar-mapa
description: Recorre el proyecto una sola vez y llena el mapa del equipo Timbre - AGENTS.md (stack, carpetas, índice), una ficha por área en docs/mapa/ y notas/equipo/00-mapa.md. Úsala justo después de /timbre:instalar o cuando el mapa esté muy desactualizado.
disable-model-invocation: true
argument-hint: "[área opcional para armar solo esa ficha]"
---

# Armar el mapa

Objetivo: que cualquier agente encuentre lo que necesita leyendo **un índice corto y una ficha**, sin recorrer carpetas. Se hace una sola vez; después cada tarea lo mantiene.

Si te pasan un área como argumento, arma o actualiza solo esa ficha y su fila en el índice.

## Pasos

1. **Lee sin gastar de más.**
   - Lista las carpetas del proyecto, solo los nombres y dos niveles.
   - Abre los archivos que dicen el stack (`package.json`, `*.csproj`, `pyproject.toml`, `go.mod`, `Gemfile`, `pubspec.yaml`, etc.) y el README.
   - Nunca leas carpetas completas ni archivos generados (`node_modules`, `dist`, `bin`, `obj`, builds).
2. **Propón las áreas** al usuario antes de escribir: una lista de 5 a 20 áreas funcionales (por ejemplo «Cuenta y sesión», «Pagos», «Búsqueda», «Panel de admin»), cada una con 2 o 3 carpetas o archivos clave. Pregunta si falta o sobra alguna.
3. **Con su visto bueno, por cada área:**
   - crea `docs/mapa/<area>.md` a partir de `docs/mapa/_plantilla-ficha.md`;
   - llena «Archivos» y «Cómo funciona» con lo que viste en el código, de forma breve y verificable;
   - deja «Reglas de producto» y «Trampas» con lo que sepas seguro, o vacías.
4. **Actualiza `docs/MAPA.md`:** la cadena común del proyecto y una fila por área con su archivo y tamaño.
5. **Llena `AGENTS.md`:**
   - el nombre y la descripción del proyecto, la zona horaria, el stack con los comandos reales, las carpetas y el índice (una línea por área con su ficha y 2 o 3 archivos clave);
   - tamaño máximo 18 KB.
6. **Llena `notas/equipo/00-mapa.md`:** la tabla de código y la tabla de temas (tema → ficha → notas → agente principal).
7. **Resume en español simple:**
   - qué áreas quedaron;
   - qué falta que el usuario complete (reglas de negocio, decisiones anteriores);
   - que desde ahora le hable a Timbre para todo.

## Reglas

- Habla siempre en español, también en los mensajes cortos mientras trabajas.
- Nunca inventes reglas de negocio ni decisiones: si no las viste escritas, pregúntalas o déjalas como `<por completar>`.
- Nada de secretos, llaves, contraseñas ni datos personales en las fichas o las notas.
- No hagas commit ni push.
