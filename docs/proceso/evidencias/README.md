# Evidencias del proceso

Estado de las herramientas en cada hito (cierre de la preparación y de cada sprint), para respaldar en el
Proyecto de Grado lo que cuenta la bitácora. Cada hito tiene su carpeta `AAAA-MM-DD-<hito>/`:

| Archivo | Qué guarda | Cómo se genera |
|---|---|---|
| `git.md` | Remotos, ramas, historial y commits por autor | `bash docs/proceso/evidencias/capturar.sh <carpeta>` |
| `github.md` | Repositorio, reglas de `main`, issues, PRs, CI y etiquetas | El mismo script |
| `trello.json` | Exportación del tablero: listas, etiquetas, tarjetas (con descripción, etiquetas y comentarios) e historial de movimientos | El Product Owner la descarga de Trello cuando Claude se lo indica; Claude le quita los datos personales |
| `trello.md` | Resumen de `trello.json`: tarjetas por lista, puntos y etiquetas | Claude, a partir de `trello.json` |
| `capturas/` | Capturas de pantalla, para usar como figuras del documento | Las toma el Product Owner |

Los archivos `.md` y `.json` son la fuente exacta; las capturas, la imagen para el documento. Una evidencia no se
corrige después: si algo cambió, va en la carpeta del hito siguiente.

### Exportar el tablero de Trello

La exportación solo se descarga con la sesión del Product Owner, así que Claude le avisa cuándo hacerla:

| Hito | Cuándo exportar |
|---|---|
| Cierre de la preparación | Antes de la Sprint Planning del Sprint 0 |
| Sprint Planning | Al terminar, con las HU ya en *Sprint actual* |
| Cierre del sprint | Después de la Review y la Retrospectiva, antes de mover tarjetas del sprint siguiente |

1. En el tablero: menú (⋯) → *Imprimir, exportar y compartir* → *Exportar como JSON*.
2. Guarda el archivo descargado en la carpeta del hito como `trello-exportacion.json` (no se versiona tal cual).
3. Claude le quita los datos personales de los miembros (nombres, usuarios, fotos, correos) y lo deja como
   `trello.json`, del que genera `trello.md`.

Si no hay exportación, Claude arma `trello.json` con el conector de Trello (así se hizo en la preparación).
Con `trello.json`, Claude puede volver a crear el tablero con el conector (listas, etiquetas y tarjetas en su
lista) o dibujarlo como figura. El historial no se recrea, pero queda guardado en el archivo.

## Capturas de cada hito

Nombre: `NN-herramienta-que-muestra.png`, en el orden en que aparecerían en el documento.

| Captura | Qué debe verse |
|---|---|
| `01-trello-tablero.png` | El tablero completo, con las cinco listas |
| `02-trello-tarjeta.png` | Una tarjeta abierta: historia, puntos, etiquetas y enlace al issue |
| `03-orca-agentes.png` | Orca con los worktrees de los agentes abiertos |

Desde el Sprint 1 se suman: un PR con la revisión del Reviewer, el check de CI en verde, Swagger UI y el
reporte de Bruno y Playwright.

## Cuidado al capturar

El repositorio es público: antes de guardar una captura, revisa que no muestre claves, tokens, correos
que no deban publicarse ni pestañas ajenas al proyecto.
