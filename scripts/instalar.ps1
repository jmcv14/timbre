# Instala el equipo Timbre en un proyecto SIN usar el plugin (copia agentes y plantillas).
# Uso:  powershell -ExecutionPolicy Bypass -File scripts\instalar.ps1 -Destino "C:\ruta\a\tu\proyecto"
# Nunca sobrescribe archivos que ya existan: los salta y te avisa.
param([Parameter(Mandatory = $true)][string]$Destino)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path $Destino -PathType Container)) { Write-Host "La carpeta $Destino no existe."; exit 1 }
$Destino = (Resolve-Path $Destino).Path
$Origen = Join-Path (Split-Path $PSScriptRoot -Parent) 'plugins\timbre'
$P = Join-Path $Origen 'plantilla'

function Copiar([string]$De, [string]$A) {
  $dst = Join-Path $Destino $A
  if (Test-Path $dst) { Write-Host "  ya existe, se deja igual: $A"; return }
  New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
  Copy-Item $De $dst
  Write-Host "  copiado: $A"
}

Write-Host "Instalando Timbre en $Destino"
Get-ChildItem (Join-Path $Origen 'agents') -Filter *.md | ForEach-Object { Copiar $_.FullName ".claude\agents\$($_.Name)" }
Copiar (Join-Path $P 'claude\equipo.md')                 '.claude\equipo.md'
Copiar (Join-Path $P 'claude\settings.json')             '.claude\settings.json'
Copiar (Join-Path $P 'AGENTS.md')                        'AGENTS.md'
Copiar (Join-Path $P 'docs\MAPA.md')                     'docs\MAPA.md'
Copiar (Join-Path $P 'docs\mapa\_plantilla-ficha.md')    'docs\mapa\_plantilla-ficha.md'
foreach ($f in 'README.md', 'decisiones.md', 'pendientes.md') { Copiar (Join-Path $P "notas\$f") "notas\$f" }
foreach ($f in '00-mapa.md', '_plantilla-tarjeta.md', 'README-equipo.md') { Copiar (Join-Path $P "notas\equipo\$f") "notas\equipo\$f" }
Copiar (Join-Path $P 'notas\obsidian\equipo-timbre.css') 'notas\.obsidian\snippets\equipo-timbre.css'
Copiar (Join-Path $P 'sala-del-equipo.html')             'sala-del-equipo.html'
# Las skills quedan como /armar-mapa, /nueva-tarea, etc. (la de instalar no hace falta: este script ya instaló).
Get-ChildItem (Join-Path $Origen 'skills') -Directory | Where-Object { $_.Name -ne 'instalar' } | ForEach-Object { Copiar (Join-Path $_.FullName 'SKILL.md') ".claude\skills\$($_.Name)\SKILL.md" }

# CLAUDE.md: se crea o se le agregan las dos líneas que conectan a Timbre.
$cl = Join-Path $Destino 'CLAUDE.md'
if (-not (Test-Path $cl)) {
  Copy-Item (Join-Path $P 'CLAUDE.md') $cl; Write-Host '  copiado: CLAUDE.md'
} else {
  $lineas = Get-Content $cl -Encoding UTF8
  foreach ($imp in '@AGENTS.md', '@.claude/equipo.md') {
    if ($lineas -notcontains $imp) { Add-Content $cl "`n$imp" -Encoding UTF8; Write-Host "  agregado a CLAUDE.md: $imp" }
  }
}

Write-Host ''
Write-Host 'Listo. Siguiente paso:'
Write-Host '  Abre Claude Code en tu proyecto (ciérralo y ábrelo si ya estaba abierto) y escribe:  Hola Timbre'
Write-Host '  Ella se presenta y te ofrece armar el mapa. ¿Plan Pro? Escribe /model sonnet para cuidar tu cuota.'
Write-Host ''
Write-Host 'Opcional:'
Write-Host '  - Abre la carpeta notas\ como bóveda en Obsidian y activa el fragmento CSS «equipo-timbre».'
Write-Host '  - Skills recomendadas (dentro de Claude Code):'
Write-Host '      /plugin install frontend-design@claude-plugins-official'
Write-Host '      /plugin marketplace add anthropics/skills'
Write-Host '      /plugin install document-skills@anthropic-agent-skills'
