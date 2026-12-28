# Bitácora del proceso de desarrollo

Registro cronológico de las sesiones de trabajo: qué se hizo, qué se decidió y por qué.
Cada entrada es breve; el detalle de cada decisión técnica va en `docs/decisiones/`.

---

## 2026-12-28 — Fase de preparación: planificación

**Participantes:** Product Owner, Claude.

**Contexto.** El sistema anterior funciona, pero se construyó sin patrones ni una organización
uniforme: el código está ordenado por tipo de archivo y no por módulo, y la lógica de negocio está
concentrada en servicios muy grandes. Se decide redesarrollarlo siguiendo la metodología que describe
el Proyecto de Grado (Scrum, Cap. V).

**Decisiones.**
- Redesarrollo desde cero en un repo nuevo (`proyecto-balneario`). El código anterior se movió a
  `sistema-anterior/` y solo se consulta como referencia.
- El desarrollo lo realiza un equipo de agentes de IA coordinados con Orca, cada uno en su worktree.
  Roles: Arquitecto, Dev Backend, Dev Frontend, Tester, Reviewer y Documentador. El Product Owner cumple
  también el rol de Scrum Master. Máximo 3 agentes activos a la vez.
- Cada rol se define como un skill en `.claude/skills/`, y las reglas comunes en `CLAUDE.md`.
- Contrato de API con OpenAPI/Swagger; pruebas de API con Bruno y pruebas end-to-end con Playwright.
- Repo público en GitHub (principal) y GitLab (espejo).
- Integración continua (GitHub Actions) desde el Sprint 0: cada PR se verifica de forma automática,
  sin depender de lo que reporte el agente; es gratuita en repos públicos. El despliegue continuo (CD)
  queda para una fase posterior, cuando el sistema esté completo.
- Todo el proceso se documenta en archivos `.md` dentro del repo.

**Resultado.** `plan.md` y esta bitácora.

**Siguiente.** Escribir `CLAUDE.md`, los 6 skills de rol y las plantillas de issue y PR.

---

## 2026-12-28 — Fase de preparación: reglas del equipo y roles

**Participantes:** Product Owner, Claude.

**Resultado.**
- `CLAUDE.md`: reglas comunes para todos los agentes (arquitectura por módulos, reglas de negocio clave,
  convenciones, comandos, DoD y lo que nunca se hace).
- Seis skills de rol en `.claude/skills/`: `arquitecto`, `dev-backend`, `dev-frontend`, `tester`,
  `reviewer` y `documentador`. Todos con la misma estructura (misión, entrada, carpetas permitidas,
  pasos, salida, cuándo termina, qué hacer si se bloquea) y solo se invocan a mano.

**Decisiones.**
- Las entidades y migraciones las escribe el Dev Backend; el Arquitecto describe el cambio en el issue.
- El frontend puede avanzar antes que el backend usando un servidor simulado generado desde `openapi.yaml`.
- El Reviewer solo comenta: todos los agentes publican con la misma cuenta de GitHub, que no puede
  aprobar sus propios PRs; la aprobación y el merge los hace el Product Owner.
- La especificación se extrae a `docs/especificacion/` dentro del repo: los worktrees no ven el documento
  de tesis, y el documento no se publica.

**Siguiente.** Plantillas de issue y PR, `docs/proceso/equipo.md` y `docs/especificacion/`.

---

## 2026-12-28 — Fase de preparación: especificación

**Participantes:** Product Owner, Claude.

**Resultado.** `docs/especificacion/`, extraída del Proyecto de Grado: requerimientos (RF y RNF),
28 historias de usuario con puntos y sprint, 20 casos de uso (detalle de los de prioridad Alta),
37 reglas de negocio numeradas con su origen, modelo de datos e interfaces.

**Decisiones.**
- La especificación se puede cambiar y ampliar, siempre por PR aprobado por el Product Owner y con una
  migración nueva si cambia el modelo de datos (proceso en `docs/especificacion/README.md`).
- Los vacíos encontrados no se resolvieron por suposición: quedaron como preguntas abiertas (P-01 a P-05),
  entre ellas que la confirmación de reservas y su liberación automática no tienen HU.

**Siguiente.** Responder las preguntas abiertas; plantillas de issue y PR; `docs/proceso/equipo.md`.

---

## 2026-12-28 — Fase de preparación: respuestas del Product Owner

**Participantes:** Product Owner, Claude.

**Decisiones** (detalle en `docs/especificacion/preguntas-abiertas.md`):
- **P-01:** el Operador confirma la llegada de toda reserva y cobra el saldo; a los 30 minutos sin confirmar,
  el sistema la libera solo si el adelanto es como máximo el 50 % del total.
- **P-02:** horario de atención configurable por el Administrador; no se vende ni reserva fuera de él.
- **P-03:** la tarifa es por hora; mínimo 1 hora, máximo configurable (3 horas por defecto).
- **P-04:** el ambiente tiene un estado "En mantenimiento".
- **P-05:** el Operador registra reservas presenciales con adelanto; la devolución sigue la regla del
  proceso actual (solo si se cancela antes del inicio).

**Resultado.** Especificación actualizada: 4 HU nuevas (HU-29 a HU-32), 4 RF nuevos, 4 CU nuevos, reglas
RN-02, 03, 06a, 12, 27, 28, 28a, 28b, 37 y 38, y tabla `configuracion`. Se abrió
`docs/proceso/cambios-documento.md` con lo que hay que llevar al Proyecto de Grado.

**Siguiente.** Plantillas de issue y PR, `docs/proceso/equipo.md`, `git init` y repos en GitHub y GitLab.

---

## 2026-12-28 — Fase de preparación: modelos, Orca, plantillas y repositorio

**Participantes:** Product Owner, Claude.

**Decisiones.**
- Todos los agentes son Claude Code. Modelo por rol: Opus para Arquitecto y Reviewer; Sonnet para
  Dev Frontend, Tester y Documentador; el Dev Backend usa el modelo de la sesión (Sonnet por defecto,
  Opus para el Sprint 0 y el núcleo de dominio del Sprint 2).
- Orca con permisos en modo **Manual**: ningún agente se lanza con permisos sin confirmación.
- Otros agentes (Gemini CLI, Antigravity, OpenCode) quedan para evaluar desde el Sprint 2, como segundo
  Reviewer; no como developers, para no mezclar estilos de código.
- Se detectó que Orca no documenta cómo evita choques de puertos entre worktrees: el Sprint 0 incluye
  puertos y base de datos configurables por `.env` en cada worktree.
- Nota: el comando `orca` del sistema es el lector de pantalla de GNOME, no la herramienta de agentes;
  Orca ADE se instala aparte.

**Resultado.** Plantillas de issue (historia de usuario, defecto) y de PR; `docs/proceso/equipo.md`;
`.gitignore`, `README.md` y repositorio git local inicializado en `main`.

**Siguiente.** Primer commit; crear los repos públicos en GitHub y GitLab; etiquetas, tablero y las 32 HU
como issues.

---

## 2026-12-28 — Fase de preparación: tablero en Trello

**Participantes:** Product Owner, Claude.

**Decisión.** El tablero Scrum principal pasa a ser **Trello**, en lugar de GitHub Projects. Los agentes
lo usan con el conector de Trello de claude.ai, que ya está conectado a la cuenta. GitHub sigue siendo donde
se trabaja: issues, PRs, revisiones e integración continua. El tablero solo muestra en qué etapa va cada HU.

**Resultado.**
- Tablero `proyecto-balneario` (<https://trello.com/b/378w97pk/proyecto-balneario>) con las listas Backlog,
  Sprint actual, En curso, En revisión y Terminado.
- Etiquetas `epica:1` a `epica:6`, `sprint:0` a `sprint:4` y `prioridad:alta|media|baja`, iguales a las de GitHub.
- 32 tarjetas en Backlog (HU-01 a HU-32), ordenadas por sprint. Cada una tiene la historia, los puntos,
  la prioridad, el sprint, la épica, el caso de uso y el enlace a su issue (issue `#N` = `HU-NN`).
- Reglas para mover las tarjetas en `CLAUDE.md` (sección 2, "Tablero"). El Product Owner mueve las tarjetas
  a Sprint actual y a Terminado. El primer rol que empieza una parte de la HU la mueve a En curso, y el que
  abre el último PR que faltaba la mueve a En revisión. El Arquitecto, el Reviewer y el Documentador no
  mueven tarjetas.
- Pasos agregados en los skills de Dev Backend, Dev Frontend y Tester. El Documentador usa el historial
  del tablero como evidencia del Daily Scrum. `plan.md` y `docs/proceso/equipo.md` actualizados.

- Se borró el tablero de GitHub Projects #1 (los issues no cambian). Trello se agregó al panel de servicios
  como acceso directo.

**Siguiente.** Verificar que las sesiones de agente en Orca tengan acceso al conector de Trello.

---

## 2026-12-28 — Fase de preparación: protección de `main` y evidencias

**Participantes:** Product Owner, Claude.

**Decisiones.**
- `main` se protege en GitHub con una regla: todo cambio entra por Pull Request y no se permite `--force`
  ni borrar la rama. No se exigen aprobaciones: todos los agentes publican con la cuenta del Product Owner,
  que no puede aprobar sus propios PRs; la revisión la hace el Reviewer con comentarios y el merge, el
  Product Owner. Desde ahora, también los cambios del Product Owner entran por PR.
- Cada hito deja evidencias en `docs/proceso/evidencias/AAAA-MM-DD-<hito>/`: el estado de git, GitHub y
  GitLab (script `capturar.sh`), el del tablero de Trello (`trello.md`) y capturas de pantalla para el
  documento. El Documentador las genera al cierre de cada sprint.
- Se descartó el CLI de Trello: el conector de claude.ai cubre todo lo necesario.

**Resultado.** Puntos 5 y 6 del plan confirmados (repo público en GitHub con espejo en GitLab, 32 issues).
Regla de `main` creada. Evidencias del cierre de la preparación en
`docs/proceso/evidencias/2026-12-28-preparacion/`.

**Siguiente.** Capturas de pantalla del cierre de la preparación; configurar Orca y probar el conector de
Trello en una sesión de agente; decidir si el contrato OpenAPI se escribe a mano; Sprint 0.

---

## 2026-12-28 — Fase de preparación: solo GitHub

**Participantes:** Product Owner, Claude.

**Decisión.** Se deja de usar el espejo en GitLab: el repositorio es solo GitHub. Enviar cada cambio a los
dos remotos complicaba los push (GitLab pedía otra autenticación) sin aportar nada al proceso. El repositorio
de GitLab queda en el commit `8529188` y ya no se actualiza.

**Resultado.** `git push` va solo a GitHub. Se quitaron las menciones a GitLab de `plan.md`,
`docs/proceso/equipo.md` y las evidencias. Las entradas anteriores de esta bitácora se mantienen como estaban.


## 2026-12-28 — Fase de preparación: exportación del tablero en lugar de capturas

**Participantes:** Product Owner, Claude.

**Decisión.** El estado de Trello se respalda con la exportación JSON del tablero, no con capturas de pantalla.
La exportación trae listas, etiquetas, tarjetas e historial de movimientos, y permite volver a crear el tablero
o dibujarlo como figura. Tampoco se toman capturas de GitHub: `github.md` ya guarda ese estado. La exportación
solo se descarga con la sesión del Product Owner, así que Claude le avisa en cada hito cuándo hacerla.

**Resultado.** `docs/proceso/evidencias/2026-12-28-preparacion/trello.json`: exportación oficial descargada por el
Product Owner, sin los datos personales de los miembros ni las direcciones de correo de las tarjetas (con ellas
cualquiera podría crear tarjetas en el tablero). La descarga sin limpiar no se versiona. El README de evidencias
y el skill del documentador explican cuándo exportar y cómo limpiar el archivo.

## 2026-12-28 — Fase de preparación: Orca configurado

**Participantes:** Product Owner, Claude.

**Resultado.** Se agregó `proyecto-balneario` como proyecto en Orca, con Claude Code como agente por defecto y
los permisos de los agentes en **Manual**. En un espacio de prueba, creado desde `main`, un agente buscó la
tarjeta HU-01 con el conector de Trello y respondió que está en *Backlog*, sin moverla: las sesiones de agente
tienen acceso al tablero. El espacio de prueba se borró después.

**Siguiente.** Sprint 0: el Arquitecto prepara el contrato y la base técnica (`/arquitecto sprint-0`, rama
`contrato/sprint-0`).

## 2026-12-28 — Fase de preparación: contrato a mano y un PR por hito

**Participantes:** Product Owner, Claude.

**Decisiones.**
- El contrato `docs/api/openapi.yaml` lo escribe el Arquitecto a mano, antes del código, en lugar de generarlo
  desde el backend. El frontend (con el servidor simulado) y las pruebas de API pueden empezar sin esperar al
  backend.
- Lo que deciden el Product Owner y Claude fuera del trabajo de los agentes (plan, bitácora, evidencias) se
  acumula en una rama por hito y entra a `main` en un solo PR al cerrarlo. Durante la preparación se había abierto
  un PR por decisión (#33 a #36), y el historial de `main` se llenaba de cambios de planificación.

**Resultado.** `plan.md`: las dos decisiones en la tabla de decisiones tomadas; el contrato deja de ser una
decisión abierta. Esta rama (`docs/preparacion`) es la primera que sigue la nueva forma.
