#!/usr/bin/env bash
set -euo pipefail
origen="$(cd "$(dirname "$0")/.." && pwd)/plugins/timbre"
accion=instalar
if [[ ${1:-} == --actualizar ]]; then accion=actualizar; shift; fi
[[ $# == 1 ]] || { echo "Uso: bash scripts/instalar.sh [--actualizar] proyecto" >&2; exit 1; }
bash "$origen/scripts/proyecto.sh" manual "$accion" "$1"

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
