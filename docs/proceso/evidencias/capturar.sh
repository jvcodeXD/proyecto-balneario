#!/usr/bin/env bash
# Guarda el estado de git, GitHub y GitLab como evidencia en docs/proceso/evidencias/<carpeta>/.
# Uso (desde la raíz del repo): bash docs/proceso/evidencias/capturar.sh 2026-12-28-preparacion
# Solo lee: no cambia nada en el repo remoto. El estado de Trello lo genera Claude con el conector (trello.md).
set -euo pipefail

carpeta="${1:?Indica la carpeta, por ejemplo: 2026-12-28-preparacion}"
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
  echo "# GitHub y GitLab — estado al $fecha"
  echo
  echo "## Repositorio"
  echo
  gh repo view "$repo" --json url,visibility,defaultBranchRef \
    --jq '"- URL: \(.url)\n- Visibilidad: \(.visibility)\n- Rama principal: \(.defaultBranchRef.name)"'
  echo "- Espejo en GitLab: último commit de main $(git ls-remote gitlab main | cut -c1-7) (GitHub: $(git ls-remote origin main | cut -c1-7))"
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
