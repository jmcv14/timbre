#!/usr/bin/env bash
# Bash y Git. El plugin y la instalación manual usan la misma política de actualización.
set -euo pipefail
ORIGEN="$(cd "$(dirname "$0")/.." && pwd)"
P="$ORIGEN/plantilla"
modo=${1:-}
accion=${2:-}
[[ $modo == manual || $modo == plugin ]] && [[ $accion == instalar || $accion == actualizar ]] && [[ -d ${3:-} ]] || {
  echo "Uso: bash proyecto.sh manual|plugin instalar|actualizar directorio" >&2
  exit 1
}
DESTINO="$(cd "$3" && pwd -P)"
[[ $DESTINO != / ]] || { echo "Elige una carpeta de proyecto" >&2; exit 1; }
pendientes=0
version=$(sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$ORIGEN/.claude-plugin/plugin.json")
[[ -n $version ]]
if [[ $accion == actualizar ]]; then
  command -v git >/dev/null || { echo "Actualizar requiere Git" >&2; exit 1; }
  respaldo=$(mktemp -d "$DESTINO/.timbre-respaldo.XXXXXXXX")
  echo "Respaldo de archivos reemplazados: $respaldo"
fi

# Solo se reemplazan copias intactas de versiones conocidas y bajo solicitud.
copiar() {
  local de="$1" ruta="$2" a="$DESTINO/$2" dir hash
  dir="$a"
  while [[ $dir != "$DESTINO" ]]; do
    if [[ -L $dir ]]; then echo "Enlace omitido: $ruta" >&2; pendientes=1; return; fi
    dir=$(dirname "$dir")
  done
  if [[ ! -e $a ]]; then
    mkdir -p "$(dirname "$a")"
    cp "$de" "$a"
    echo "  copiado: $ruta"
  elif [[ ! -f $a ]]; then
    echo "Destino incompatible: $ruta" >&2
    pendientes=1
  elif cmp -s "$de" "$a"; then
    return 0
  elif [[ $ruta == AGENTS.md || $ruta == docs/* || $ruta == notas/* || $ruta == .claude/settings.json ]]; then
    echo "  contenido local conservado: $ruta"
  elif [[ $accion == actualizar ]]; then
    hash=$(git hash-object --no-filters -- "$a")
    if grep -Fqx "$hash  $ruta" "$ORIGEN/scripts/originales.txt"; then
      mkdir -p "$respaldo/$(dirname "$ruta")"
      cp -p "$a" "$respaldo/$ruta"
      cp "$de" "$a"
      echo "  actualizado: $ruta"
    else
      echo "  personalizado o desconocido, sin tocar: $ruta"
      echo "  compara con $de"
      pendientes=1
    fi
  else
    echo "  ya existe otra versión: $ruta. Usa actualizar para comparar."
    pendientes=1
  fi
}
echo "Instalando Timbre en $DESTINO"
if [[ $modo == manual ]]; then
for f in "$ORIGEN"/agents/*.md; do copiar "$f" ".claude/agents/$(basename "$f")"; done
fi
copiar "$P/claude/equipo.md"                 ".claude/equipo.md"
copiar "$P/claude/settings.json"             ".claude/settings.json"
copiar "$P/AGENTS.md"                        "AGENTS.md"
copiar "$P/docs/MAPA.md"                     "docs/MAPA.md"
copiar "$P/docs/mapa/_plantilla-ficha.md"    "docs/mapa/_plantilla-ficha.md"
for f in README.md decisiones.md pendientes.md; do copiar "$P/notas/$f" "notas/$f"; done
for f in 00-mapa.md _plantilla-tarjeta.md README-equipo.md; do copiar "$P/notas/equipo/$f" "notas/equipo/$f"; done
copiar "$P/notas/obsidian/equipo-timbre.css" "notas/.obsidian/snippets/equipo-timbre.css"
copiar "$P/sala-del-equipo.html"             "sala-del-equipo.html"
# Las skills quedan como /armar-mapa, /nueva-tarea, etc. (la de instalar no hace falta: este script ya instaló).
if [[ $modo == manual ]]; then
for s in "$ORIGEN"/skills/*/; do [ "$(basename "$s")" = "instalar" ] && continue; copiar "$s/SKILL.md" ".claude/skills/$(basename "$s")/SKILL.md"; done
fi
# CLAUDE.md: se crea o se le agregan las dos líneas que conectan a Timbre.
CL="$DESTINO/CLAUDE.md"
if [[ -L $CL || ( -e $CL && ! -f $CL ) ]]; then echo "CLAUDE.md incompatible" >&2; exit 1; fi
if [ ! -e "$CL" ]; then
  cp "$P/CLAUDE.md" "$CL"; echo "  copiado: CLAUDE.md"
else
  grep -qxF "@AGENTS.md" "$CL" || { printf '\n@AGENTS.md\n' >> "$CL"; echo "  agregado a CLAUDE.md: @AGENTS.md"; }
  grep -qxF "@.claude/equipo.md" "$CL" || { printf '\n@.claude/equipo.md\n' >> "$CL"; echo "  agregado a CLAUDE.md: @.claude/equipo.md"; }
fi

if (( pendientes )); then
  echo "Hay archivos pendientes. Revisa las diferencias antes de usar Timbre." >&2
  exit 2
fi
echo "Timbre $version. Reinicia Claude Code."
