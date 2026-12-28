#!/usr/bin/env bash
# Guarda el estado de git y GitHub como evidencia en docs/proceso/evidencias/<carpeta>/.
# Uso (desde la raíz del repo): bash docs/proceso/evidencias/capturar.sh 2026-12-28-preparacion [issue]
# Si hay Google Chrome, también toma las capturas públicas de GitHub (issues, un issue de HU, la regla de main
# y los PRs) en <carpeta>/capturas/. [issue] es el número del issue a capturar (por defecto, 8).
# Solo lee: no cambia nada en el repo remoto. El estado de Trello lo genera Claude con el conector (trello.md);
# las capturas de Trello y Orca las toma el Product Owner, porque el tablero es privado.
set -euo pipefail

carpeta="${1:?Indica la carpeta, por ejemplo: 2026-12-28-preparacion}"
issue="${2:-8}"
destino="docs/proceso/evidencias/$carpeta"
repo="jvcodeXD/proyecto-balneario"
mkdir -p "$destino/capturas"
fecha="$(date '+%Y-%m-%d %H:%M %Z')"

git fetch -q --all

{
  echo "# Git — estado al $fecha"
  echo
  echo "## Remotos"
  echo
  echo '```'
  git remote -v
  echo '```'
  echo
  echo "## Ramas"
  echo
  echo '```'
  git branch -a -vv --no-color
  echo '```'
  echo
  echo "## Historial"
  echo
  echo '```'
  git log --all --graph --date=short --format='%h %ad %s' --no-color
  echo '```'
  echo
  echo "## Commits por autor"
  echo
  echo '```'
  git shortlog -sn --all
  echo '```'
} > "$destino/git.md"

{
  echo "# GitHub — estado al $fecha"
  echo
  echo "## Repositorio"
  echo
  gh repo view "$repo" --json url,visibility,defaultBranchRef \
    --jq '"- URL: \(.url)\n- Visibilidad: \(.visibility)\n- Rama principal: \(.defaultBranchRef.name)"'
  echo "- Último commit de main: $(git ls-remote origin main | cut -c1-7)"
  echo
  echo "## Reglas de la rama principal"
  echo
  reglas="$(gh api "repos/$repo/rulesets" --jq '.[].id')"
  if [ -z "$reglas" ]; then
    echo "Sin reglas."
  else
    for id in $reglas; do
      gh api "repos/$repo/rulesets/$id" \
        --jq '"- **\(.name)** (\(.enforcement)): \([.rules[].type] | join(", ")); excepciones: \(if (.bypass_actors | length) == 0 then "ninguna" else (.bypass_actors | length | tostring) end)"'
    done
  fi
  echo
  echo "## Issues"
  echo
  echo "| # | Título | Estado | Etiquetas |"
  echo "|---|---|---|---|"
  gh issue list -R "$repo" --state all --limit 500 --json number,title,state,labels \
    --jq 'sort_by(.number)[] | "| \(.number) | \(.title) | \(.state) | \([.labels[].name] | join(", ")) |"'
  echo
  echo "## Pull requests"
  echo
  echo "| # | Título | Estado | Rama |"
  echo "|---|---|---|---|"
  gh pr list -R "$repo" --state all --limit 500 --json number,title,state,headRefName \
    --jq 'sort_by(.number)[] | "| \(.number) | \(.title) | \(.state) | `\(.headRefName)` |"'
  echo
  echo "## Integración continua (últimas 20 ejecuciones)"
  echo
  echo "| Flujo | Rama | Resultado | Fecha |"
  echo "|---|---|---|---|"
  gh run list -R "$repo" --limit 20 --json workflowName,headBranch,conclusion,createdAt \
    --jq '.[] | "| \(.workflowName) | `\(.headBranch)` | \(.conclusion // "en curso") | \(.createdAt[:10]) |"'
  echo
  echo "## Etiquetas"
  echo
  echo "| Etiqueta | Descripción |"
  echo "|---|---|"
  gh label list -R "$repo" --limit 100 --json name,description \
    --jq 'sort_by(.name)[] | "| `\(.name)` | \(.description) |"'
} > "$destino/github.md"

echo "Listo: $destino/git.md y $destino/github.md"

# Capturas de GitHub: se abren sin sesión, así que solo muestran lo que ya es público.
chrome="$(command -v google-chrome || command -v chromium || true)"
if [ -z "$chrome" ]; then
  echo "Sin Google Chrome: las capturas de GitHub hay que tomarlas a mano."
  exit 0
fi
perfil="$(mktemp -d)"
trap 'rm -rf "$perfil"' EXIT
capturar() { # <archivo> <alto> <url>
  "$chrome" --headless=new --disable-gpu --no-first-run --user-data-dir="$perfil" --hide-scrollbars \
    --lang=es-ES --window-size="1400,$2" --virtual-time-budget=8000 \
    --screenshot="$destino/capturas/$1" "$3" 2>/dev/null
}
web="https://github.com/$repo"
capturar 03-github-issues.png 1700 "$web/issues"
capturar 04-github-issue.png 1400 "$web/issues/$issue"
regla="$(gh api "repos/$repo/rulesets" --jq '.[0].id // empty')"
[ -n "$regla" ] && capturar 05-github-reglas-main.png 1000 "$web/rules/$regla"
capturar 07-github-prs.png 1000 "$web/pulls?q=is%3Apr"
echo "Listo: capturas de GitHub en $destino/capturas/"
