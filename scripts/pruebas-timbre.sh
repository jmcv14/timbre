#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
p="$tmp/con espacios"
t="$PWD/plugins/timbre"
mkdir "$p" "$tmp/plugin"
echo local > "$p/CLAUDE.md"
for i in 1 2; do bash scripts/instalar.sh "$p" >/dev/null; done
grep -qx local "$p/CLAUDE.md"
[[ $(grep -c '^@' "$p/CLAUDE.md") == 2 ]]
[[ -f "$p/.claude/skills/delegar/SKILL.md" ]]
bash "$t/scripts/proyecto.sh" plugin instalar "$tmp/plugin" >/dev/null
[[ ! -d "$tmp/plugin/.claude/agents" ]]
cmp "$p/.claude/equipo.md" "$tmp/plugin/.claude/equipo.md"
echo 'OK instalación manual, plugin e idempotencia'

# Simula una versión conocida en una copia aislada del instalador.
cp -R "$t" "$tmp/copia"
echo original > "$p/.claude/equipo.md"
echo "$(git hash-object "$p/.claude/equipo.md")  .claude/equipo.md" >> "$tmp/copia/scripts/originales.txt"
echo personalizado > "$p/.claude/agents/backend.md"
echo nota > "$p/notas/decisiones.md"
rc=0
bash "$tmp/copia/scripts/proyecto.sh" manual actualizar "$p" >/dev/null 2>&1 || rc=$?
[[ $rc == 2 ]]
cmp "$p/.claude/equipo.md" "$t/plantilla/claude/equipo.md"
grep -qx original "$p"/.timbre-respaldo.*/.claude/equipo.md
grep -qx personalizado "$p/.claude/agents/backend.md"
grep -qx nota "$p/notas/decisiones.md"
echo 'OK actualización, respaldo y personalizaciones'

grep -qx 'tools: Read, Grep, Glob' "$t/agents/seguridad.md"
grep -q 'APROBADA' "$t/skills/cerrar-tarea/SKILL.md"
for a in "$t"/agents/*.md; do grep -q 'Solo Timbre edita la tarjeta' "$a"; done
echo 'OK permisos declarados y coordinación'

git init -q "$tmp/git"
cd "$tmp/git"
git config user.name Timbre
git config user.email test@example.org
git config commit.gpgsign false
echo inicial > fichero
git add fichero
git commit -qm inicio
BASE_SHA=$(git rev-parse HEAD)
echo confirmado > fichero
git commit -qam cambio
[[ -z $(git diff) ]]
echo preparado > fichero
git add fichero
echo pendiente > fichero
echo nuevo > "archivo nuevo"
git diff --no-ext-diff --no-textconv "$BASE_SHA" HEAD -- | grep '^+confirmado$'
git diff --no-ext-diff --no-textconv --cached -- | grep '^+preparado$'
git diff --no-ext-diff --no-textconv -- | grep '^+pendiente$'
git ls-files --others --exclude-standard -z | tr '\0' '\n' | grep '^archivo nuevo$'
echo 'OK cuatro capas Git'
