#!/usr/bin/env bash
# Instala el equipo Timbre en un proyecto SIN usar el plugin (copia agentes y plantillas).
# Uso: bash scripts/instalar.sh /ruta/a/tu/proyecto
# Nunca sobrescribe archivos que ya existan: los salta y te avisa.
set -euo pipefail

ORIGEN="$(cd "$(dirname "$0")/.." && pwd)/plugins/timbre"
DESTINO="${1:-}"
if [ -z "$DESTINO" ] || [ ! -d "$DESTINO" ]; then
  echo "Uso: bash scripts/instalar.sh /ruta/a/tu/proyecto  (la carpeta debe existir)"
  exit 1
fi
DESTINO="$(cd "$DESTINO" && pwd)"
P="$ORIGEN/plantilla"

copiar() { # copiar <origen> <destino>
  local de="$1" a="$DESTINO/$2"
  if [ -e "$a" ]; then
    echo "  ya existe, se deja igual: $2"
  else
    mkdir -p "$(dirname "$a")"
    cp "$de" "$a"
    echo "  copiado: $2"
  fi
}

echo "Instalando Timbre en $DESTINO"
for f in "$ORIGEN"/agents/*.md; do copiar "$f" ".claude/agents/$(basename "$f")"; done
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
for s in "$ORIGEN"/skills/*/; do [ "$(basename "$s")" = "instalar" ] && continue; copiar "$s/SKILL.md" ".claude/skills/$(basename "$s")/SKILL.md"; done

# CLAUDE.md: se crea o se le agregan las dos líneas que conectan a Timbre.
CL="$DESTINO/CLAUDE.md"
if [ ! -e "$CL" ]; then
  cp "$P/CLAUDE.md" "$CL"; echo "  copiado: CLAUDE.md"
else
  grep -qxF "@AGENTS.md" "$CL" || { printf '\n@AGENTS.md\n' >> "$CL"; echo "  agregado a CLAUDE.md: @AGENTS.md"; }
  grep -qxF "@.claude/equipo.md" "$CL" || { printf '\n@.claude/equipo.md\n' >> "$CL"; echo "  agregado a CLAUDE.md: @.claude/equipo.md"; }
fi

cat <<'FIN'

Listo. Siguiente paso:
  Abre Claude Code en tu proyecto (ciérralo y ábrelo si ya estaba abierto) y escribe:  Hola Timbre
  Ella se presenta y te ofrece armar el mapa. ¿Plan Pro? Escribe /model sonnet para cuidar tu cuota.

Opcional:
  - Abre la carpeta notas/ como bóveda en Obsidian y activa el fragmento CSS «equipo-timbre».
  - Skills recomendadas (dentro de Claude Code):
      /plugin install frontend-design@claude-plugins-official
      /plugin marketplace add anthropics/skills
      /plugin install document-skills@anthropic-agent-skills
FIN
