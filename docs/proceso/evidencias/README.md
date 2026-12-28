# Evidencias del proceso

Estado de las herramientas en cada hito (cierre de la preparación y de cada sprint), para respaldar en el
Proyecto de Grado lo que cuenta la bitácora. Cada hito tiene su carpeta `AAAA-MM-DD-<hito>/`:

| Archivo | Qué guarda | Cómo se genera |
|---|---|---|
| `git.md` | Remotos, ramas, historial y commits por autor | `bash docs/proceso/evidencias/capturar.sh <carpeta>` |
| `github.md` | Repositorio, reglas de `main`, issues, PRs, CI y etiquetas; coincidencia con GitLab | El mismo script |
| `trello.md` | Tarjetas por lista, puntos y etiquetas del tablero | Claude, con el conector de Trello |
| `capturas/` | Capturas de pantalla, para usar como figuras del documento | Las toma el Product Owner |

Los archivos `.md` son la fuente exacta; las capturas, la imagen para el documento. Una evidencia no se
corrige después: si algo cambió, va en la carpeta del hito siguiente.

## Capturas de cada hito

Nombre: `NN-herramienta-que-muestra.png`, en el orden en que aparecerían en el documento.

| Captura | Qué debe verse |
|---|---|
| `01-trello-tablero.png` | El tablero completo, con las cinco listas |
| `02-trello-tarjeta.png` | Una tarjeta abierta: historia, puntos, etiquetas y enlace al issue |
| `03-github-issues.png` | La lista de issues con sus etiquetas |
| `04-github-issue.png` | Un issue de HU abierto (criterios de aceptación y partes) |
| `05-github-reglas-main.png` | Settings → Rules: la regla que protege `main` |
| `06-gitlab-espejo.png` | El repositorio en GitLab con el mismo último commit |
| `07-orca-agentes.png` | Orca con los worktrees de los agentes abiertos |

Desde el Sprint 1 se suman: un PR con la revisión del Reviewer, el check de CI en verde, Swagger UI y el
reporte de Bruno y Playwright.

## Cuidado al capturar

El repositorio es público: antes de guardar una captura, revisa que no muestre claves, tokens, correos
que no deban publicarse ni pestañas ajenas al proyecto.
