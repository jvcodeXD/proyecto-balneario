# Plan de desarrollo — proyecto-balneario

Sistema de información para la administración y control de ambientes del Balneario Uncía,
redesarrollado desde cero con **Scrum** y un equipo de **agentes de IA** coordinados con **Orca**.

La especificación es el Proyecto de Grado (`../proyecto_grado/03_latex/proyecto/proyect.tex`).
Este plan dice **cómo** se construye lo que el documento define.

---

## 1. Principios

1. **El documento manda.** Requerimientos (Cap. II), casos de uso y reglas de negocio (Cap. III),
   arquitectura y modelo de datos (Cap. IV) y sprints (Cap. V) son la fuente de verdad.
   Si el código y el documento no coinciden:
   - reglas de negocio, flujos y excepciones → se corrige el código;
   - tablas, endpoints y detalles técnicos razonables → se actualiza el documento (lo hace el Documentador).
2. **Contrato primero.** Ninguna HU se implementa sin contrato de API escrito (OpenAPI).
   El contrato permite que backend, frontend y pruebas avancen en paralelo.
3. **Una HU, un issue, PRs pequeños.** Todo cambio entra por Pull Request revisado. Nadie hace push a `main`.
4. **Quien escribe el código no escribe sus pruebas de aceptación.** Las escribe el Tester desde los
   criterios de aceptación, no desde el código.
5. **Reglas escritas, no recordadas.** Cada error que se repite se convierte en una regla en `CLAUDE.md`
   (retrospectiva).
6. **Máximo 3 agentes activos a la vez.** El cuello de botella es la revisión humana, y así debe ser.

---

## 2. Organización de carpetas

```
balneario/                      ← carpeta de trabajo (workspace de VS Code)
├── proyecto_grado/             ← documento de tesis (no versionado en git)
├── sistema-anterior/           ← código antiguo (repo balneario-app), solo como referencia
└── proyecto-balneario/         ← REPO NUEVO
```

El sistema anterior **no se copia**. Sirve para consultar reglas ya resueltas, el formato del recibo
térmico, los datos del seed y la configuración de Docker/nginx que ya funciona.

### Estructura del repo nuevo

```
proyecto-balneario/
├── CLAUDE.md                   ← reglas comunes para todos los agentes
├── plan.md                     ← este documento
├── README.md
├── docker-compose.yml
├── docker/                     ← Dockerfile, nginx, supervisord
├── backend/
│   └── src/
│       ├── modules/            ← un módulo por componente de la Figura 23
│       │   ├── ambientes/      (ambientes, tipos y precios)
│       │   ├── eventos/
│       │   ├── usuarios/       (cuentas y autenticación)
│       │   ├── ventas/         (venta, turnos, recibo)
│       │   ├── reservas/
│       │   └── reportes/
│       │       └── <cada módulo>: *.routes.ts, *.controller.ts, *.service.ts,
│       │                          *.repository.ts, *.entity.ts, *.schema.ts (zod), __tests__/
│       ├── shared/             ← auth, roles, errores, logger, base de datos, utilidades
│       ├── database/migrations/
│       └── seed/
├── frontend/
│   └── src/
│       ├── modules/            ← mismos módulos: views/, components/, services/, store/
│       ├── shared/             ← layout, menú por rol, componentes UI, cliente HTTP
│       └── router/
├── pruebas/
│   ├── api/                    ← colección Bruno (archivos .bru, versionados)
│   └── e2e/                    ← Playwright
├── docs/
│   ├── api/openapi.yaml        ← contrato de la API (servido con Swagger UI)
│   ├── decisiones/             ← registro de decisiones técnicas (ADR)
│   └── proceso/                ← evidencia de Scrum para el Proyecto de Grado
│       ├── bitacora.md         ← registro cronológico de sesiones y decisiones
│       ├── cambios-documento.md ← diferencias a llevar al Proyecto de Grado
│       ├── equipo.md           ← roles, flujo de trabajo y DoD
│       └── sprint-N/ planning.md · review.md · retro.md
├── .claude/skills/             ← un skill por rol (ver sección 4)
└── .github/
    ├── ISSUE_TEMPLATE/historia-de-usuario.md
    ├── pull_request_template.md
    └── workflows/ci.yml        ← integración continua en cada PR
```

### Todo queda documentado en el repo

| Qué | Dónde | Qué documenta |
|---|---|---|
| Plan | `plan.md` | Cómo se organiza el desarrollo |
| Reglas del equipo | `CLAUDE.md` | Arquitectura, convenciones, DoD; su historial en git muestra lo que cambió en cada retrospectiva |
| Roles | `.claude/skills/<rol>/SKILL.md` | Qué hace cada rol, qué puede tocar, cuándo termina |
| Proceso | `docs/proceso/` | Bitácora, equipo, planning/review/retro de cada sprint |
| Evidencias | `docs/proceso/evidencias/` | Estado de git, GitHub y Trello, y capturas de pantalla, en cada hito |
| Decisiones técnicas | `docs/decisiones/ADR-NNN-*.md` | Qué se decidió, por qué y qué alternativas se descartaron |
| Contrato de API | `docs/api/openapi.yaml` | Cada endpoint, visible en Swagger UI |
| Trabajo diario | Issues y PRs en GitHub | Tareas, revisiones y correcciones de cada HU |
| Estado de cada HU | Tablero en Trello | En qué etapa está cada HU; su historial de movimientos sirve de evidencia del Daily Scrum |

Lo que deciden el Product Owner y Claude fuera del trabajo de los agentes (este plan, la bitácora, las evidencias)
se acumula en **una rama por hito** (`docs/preparacion`, `docs/sprint-0`, …) y entra a `main` en **un solo PR** al
cerrar el hito. Así el historial de `main` muestra sobre todo el desarrollo.

---

## 3. Stack

Es el stack que comprometió el documento (sección 14 e Cap. IV), más tres herramientas de calidad.

| Capa | Herramienta |
|---|---|
| Backend | Node.js 22 + Express + TypeScript, TypeORM con **migraciones**, PostgreSQL, zod |
| Frontend | Vue 3 + Vuetify 3 + Pinia + Vue Router, TypeScript |
| Contrato y documentación de API | **OpenAPI 3** (`docs/api/openapi.yaml`) servido con **Swagger UI** en `/api/docs` |
| Pruebas unitarias | **Jest** (backend) |
| Pruebas de API / integración | **Bruno** (colección en `pruebas/api`, ejecutada con `bru run`) |
| Pruebas end-to-end | **Playwright** (`pruebas/e2e`) |
| Calidad | ESLint, Prettier, `tsc --noEmit` |
| Despliegue | Docker + Docker Compose + nginx |
| CI | GitHub Actions desde el Sprint 0: lint, typecheck, Jest, Bruno y Playwright en cada PR |
| CD | Despliegue automático, en una fase posterior (ver sección 6) |

**Swagger y Bruno no chocan, se complementan:**
- **Swagger/OpenAPI** es el contrato: describe cada endpoint y lo documenta en una página navegable.
  El Arquitecto lo escribe y los developers lo cumplen.
- **Bruno** es el cliente que **prueba** la API real: cada request tiene aserciones (status, cuerpo,
  reglas de negocio). Puede importar el `openapi.yaml` para generar las requests base, y sus colecciones
  son archivos de texto que se versionan y se ejecutan desde la terminal.

Swagger dice "así debe ser" y Bruno comprueba que "así es".

---

## 4. Equipo y roles

Todos los roles son **Developers** en términos de Scrum (Schwaber y Sutherland, 2020), organizados
por especialidad. El usuario cumple los roles de **Product Owner** y **Scrum Master**.

| Rol | Skill | Responsabilidad | Prohibido |
|---|---|---|---|
| **Product Owner / Scrum Master** (persona) | — | Prioriza, abre el sprint, aprueba contratos, revisa y hace merge de cada PR, conduce review y retro | — |
| **Arquitecto** | `/arquitecto` | Al inicio de cada sprint: escribe el contrato OpenAPI, describe en el issue los cambios al modelo de datos y los criterios de aceptación de cada HU (la entidad y la migración las escribe el Dev Backend) | Implementar funcionalidad |
| **Dev Backend** | `/dev-backend` | Implementa endpoints, servicios y reglas de negocio según el contrato; escribe las pruebas unitarias Jest de su código | Tocar `frontend/` o `pruebas/`; modificar pruebas del Tester para que pasen |
| **Dev Frontend** | `/dev-frontend` | Implementa vistas, componentes y stores según el contrato y el diseño de interfaces (Cap. IV, 4.4) | Tocar `backend/` o `pruebas/` |
| **Tester** | `/tester` | Pruebas de API con Bruno (**antes** de la implementación, desde el contrato) y pruebas e2e con Playwright (**después** del frontend), backend y frontend; pruebas de aceptación de fin de sprint; reporta defectos como issues | Tocar código de producción |
| **Reviewer** | `/reviewer` | Revisa cada PR contra `CLAUDE.md`, el contrato y la DoD; comenta en GitHub | Editar código (solo lectura + `gh`) |
| **Documentador** | `/documentador` | Al cerrar cada sprint: actualiza `docs/proceso/sprint-N/`, README y propone los cambios al Proyecto de Grado (tablas del Cap. V, endpoints, pruebas) | Cambiar código o pruebas |

Si un agente encuentra que el contrato o una prueba están mal, **no lo corrige él**:
lo comenta en el issue o el PR y el Product Owner decide.

### Contenido de cada skill

Cada `SKILL.md` define lo mismo, en este orden:
1. Misión del rol en una frase.
2. Entrada: qué lee (issue de la HU, `CLAUDE.md`, contrato, secciones del documento).
3. Carpetas que puede modificar y las que no.
4. Pasos de trabajo.
5. Salida: qué entrega (commit, PR, comentario) y con qué formato.
6. Cuándo ha terminado (su parte de la DoD).
7. Qué hacer si se bloquea (comentar en el issue y detenerse, no improvisar).

### Uso de Orca

**Modelos por rol** (fijados en el encabezado de cada skill, salvo el Dev Backend):

| Rol | Modelo |
|---|---|
| Arquitecto, Reviewer | Opus |
| Dev Backend | El de la sesión: `/model sonnet` por defecto; `/model opus` para el Sprint 0 y el núcleo de dominio del Sprint 2 |
| Dev Frontend, Tester, Documentador | Sonnet |

**Configuración de Orca:**
- Settings → Agents: Claude Code como agente por defecto.
- Settings → Agents → Agent Permissions: **Manual** (no lanzar agentes con `--dangerously-skip-permissions`).
- Por ahora todos los agentes son Claude. Desde el Sprint 2 se evalúa sumar Gemini CLI como segundo
  Reviewer, con un `AGENTS.md` que remita a las mismas reglas.
- Para cada tarea: crear un workspace con el nombre de la rama (por ejemplo `hu-08/backend`), con
  **Branch from** en `main` o en la rama remota que dejó el rol anterior, y escribir el skill en la pestaña
  del agente (`/tester HU-08 api`).


- Cada sesión de agente = un worktree de Orca, en su propia rama, con `claude` iniciado y el skill invocado:
  `/dev-backend HU-08`, `/tester HU-08 api`, `/reviewer #12`.
- Los agentes **no se comunican entre sí**: se coordinan por GitHub (issue = tarea, PR = entrega,
  comentarios = revisión).
- Un worktree no puede tener la misma rama que otro, así que una rama se pasa de un rol a otro
  **en secuencia** (el Tester cierra su worktree, el Dev Backend abre uno sobre la misma rama).

---

## 5. Flujo de trabajo de una historia de usuario

```
 1. Arquitecto     → contrato OpenAPI + criterios de aceptación en el issue   (PR "contrato", merge)
 2. Tester         → rama hu-NN/backend: pruebas Bruno que fallan              (commit)
 3. Dev Backend    → misma rama: implementa + Jest hasta que todo pase         (PR)
    Dev Frontend   → rama hu-NN/frontend, en paralelo, contra el contrato      (PR)
 4. Reviewer       → revisa cada PR; el Dev corrige
 5. Product Owner  → prueba, aprueba y hace merge
 6. Tester         → rama hu-NN/e2e: pruebas Playwright del caso de uso        (PR)
 7. Documentador   → al cierre del sprint
```

### Convenciones

- **Ramas:** `contrato/sprint-N`, `hu-NN/backend`, `hu-NN/frontend`, `hu-NN/e2e`, `fix/<descripcion>`.
- **Commits:** Conventional Commits con la HU: `feat(ventas): validar solapamiento de horario (HU-08)`.
- **PR:** usa la plantilla; enlaza el issue (`Parte de #N`, y el último PR de la HU `Closes #N`).
- **Nombres del dominio en español**, iguales a los del documento: `Ambiente`, `Venta`, `Reserva`,
  `validarSolapamiento()`, `calcularMonto()`.

### Definición de Terminado (DoD)

Una HU está terminada cuando:
- [ ] cumple todos los criterios de aceptación de su issue;
- [ ] el endpoint coincide con `openapi.yaml`;
- [ ] pasan lint, typecheck, Jest, Bruno y Playwright en local (`npm run verificar` en la raíz) **y** el check de CI del PR está en verde;
- [ ] las reglas de negocio están solo en el servicio del módulo (no en controladores ni en el frontend);
- [ ] el Reviewer no tiene observaciones abiertas;
- [ ] el Product Owner la probó y aprobó.

### Tablero (Trello)

Tablero `proyecto-balneario` en Trello (<https://trello.com/b/378w97pk/proyecto-balneario>), con una tarjeta
por HU que enlaza a su issue (issue `#N` = `HU-NN`). Los agentes lo usan con el conector de Trello de claude.ai.

- Listas: `Backlog` → `Sprint actual` → `En curso` → `En revisión` → `Terminado`.
- Etiquetas del tablero: `epica:N`, `sprint:N`, `prioridad:alta|media|baja`, iguales a las del issue.
- Quién mueve cada tarjeta y cuándo: `CLAUDE.md`, sección 2 ("Tablero"). El Product Owner pasa las HU
  a `Sprint actual` en la planning y a `Terminado` al aceptarlas; los agentes las pasan a `En curso` y a
  `En revisión` desde su skill.

Etiquetas de GitHub (issues y PRs): `epica:N`, `sprint:N`, `rol:<rol>`, `prioridad:alta|media|baja`,
`tipo:historia|defecto|tarea`.

---

## 6. Fases y sprints

### Fase de preparación (Product Owner + Claude, sin agentes)

1. Mover el código antiguo a `sistema-anterior/` y crear `proyecto-balneario/`. ✔
2. Escribir `CLAUDE.md` (arquitectura, convenciones, DoD, reglas de negocio de la Tabla 1). ✔
3. Escribir los 6 skills de rol en `.claude/skills/`. ✔
4. ✔ Crear plantillas de issue (historia de usuario, defecto) y de PR.
5. ✔ Crear el repo `proyecto-balneario` **público** en GitHub (issues, PRs, etiquetas). El espejo en GitLab
   se dejó de usar el 2026-12-28: el repositorio es solo GitHub.
6. ✔ Cargar las 32 HU del Product Backlog como issues (28 del documento + 4 agregadas por el Product Owner).
7. ✔ Redactar `docs/proceso/equipo.md` (roles, flujo, DoD) como evidencia para la tesis.
8. ✔ Extraer la especificación del Proyecto de Grado a `docs/especificacion/` (requerimientos, HU, casos de uso,
   reglas de negocio, modelo de datos, diseño de interfaces), para que el repo sea autosuficiente: los worktrees
   de Orca no ven la carpeta `proyecto_grado/`, y el documento no se publica.
9. ✔ Responder las preguntas abiertas de `docs/especificacion/preguntas-abiertas.md` antes del Sprint 1.
10. ✔ Crear el tablero en Trello con las 32 HU en `Backlog`, y ajustar `CLAUDE.md` y los skills para
    que los agentes muevan las tarjetas.
11. ✔ Proteger `main` en GitHub: todo cambio entra por PR y no se permite `--force`.
12. ✔ Guardar las evidencias del cierre de la preparación en `docs/proceso/evidencias/`.
13. ✔ Configurar Orca (Claude Code como agente por defecto, permisos en **Manual**) y comprobar que una
    sesión de agente lee el tablero de Trello con el conector.

### Sprint 0 — Base técnica

Secuencial, con un solo agente a la vez. Es la base de todo lo demás y se revisa a fondo.

| Orden | Rol | Entrega |
|---|---|---|
| 1 | Arquitecto | Monorepo, estructura de carpetas, ESLint/Prettier/TS, `openapi.yaml` inicial, ADR-001 (arquitectura) |
| 2 | Dev Backend | Express base, `shared/` (errores, logger, auth, roles), TypeORM + entidades del modelo de datos (Cap. IV, 4.2) + primera migración, seed, Swagger UI, login |
| 3 | Dev Frontend | Vue + Vuetify, layout, menú por rol, login, cliente HTTP, guardas de ruta |
| 4 | Tester | Bruno configurado (login y roles), Playwright configurado (login de cada rol) |
| 5 | Dev Backend | Docker Compose para levantar todo en local; script `npm run verificar`; `ci.yml` de GitHub Actions que ejecuta lo mismo con un PostgreSQL de servicio |
| 6 | Dev Backend | **Trabajo en paralelo sin choques:** puertos del backend y del frontend y nombre de la base de datos tomados del `.env` de cada worktree; `orca.yaml` (setup con `npm install`, `wait-for-setup`) y `.worktreeinclude` para copiar el `.env` |

### Sprints 1 a 4 — los del documento (Cap. V, Tabla 8)

Máximo 3 agentes activos. El Arquitecto trabaja al inicio del sprint y el Reviewer y el Documentador
en los huecos.

| Sprint | Épicas | Inicio (secuencial) | En paralelo (máx. 3) |
|---|---|---|---|
| **1** | 1 Ambientes y Precios, 2 Cuentas | Arquitecto: contratos de ambientes, precios, eventos y usuarios | Dev Back + Dev Front + Tester sobre HU-01/02 → HU-29 → HU-03 → HU-04/05 |
| **2** | 3 Venta y Asignación, 5 Supervisión de Tiempos | Arquitecto: contrato de ventas y turnos. Dev Backend: **núcleo de dominio** `validarSolapamiento()` y `calcularMonto()`, con Jest cubriendo toda la Tabla 1 | HU-06–09 venta → HU-10 recibo → HU-18–23 vista del Tocador |
| **3** | 4 Reportes y Análisis | Arquitecto: contrato de reportes | HU-11/12 → HU-13 → HU-14 → HU-15 → HU-16 → HU-17 gráficos |
| **4** | 6 Reservas en Línea | Arquitecto: contrato de reservas | HU-24 → HU-25/26 (reutiliza el núcleo) → HU-27/28 → HU-30 → HU-31 → HU-32 → **pruebas de aceptación finales** (Tester) |

### Fase posterior — CD y despliegue

Cuando el sistema esté completo: servidor, dominio, variables de producción y despliegue automático
con Docker desde `main`. Se planifica en su momento con su propio ADR.

### Eventos de Scrum

| Evento | Cómo se hace | Evidencia |
|---|---|---|
| Sprint Planning | PO + Claude eligen las HU, el Arquitecto escribe los contratos | `docs/proceso/sprint-N/planning.md` |
| Daily Scrum | PO revisa el tablero de Trello y Orca, desbloquea agentes | historial de movimientos del tablero |
| Sprint Review | PO prueba el sistema levantado y acepta o rechaza cada HU | `review.md` |
| Retrospectiva | Lo que falló se vuelve regla en `CLAUDE.md` o en un skill | `retro.md` + commits a `CLAUDE.md` |

---

## 7. Cómo se documenta en el Proyecto de Grado

El trabajo deja evidencia en el repo (issues, PRs, CI, `docs/proceso/`), y el Documentador la vuelca
al documento. Correspondencia con las secciones que ya existen:

| Sección del documento | Qué se agrega |
|---|---|
| 14. Ingeniería del Proyecto | Bruno en lugar de Postman/Insomnia; Playwright; OpenAPI/Swagger |
| 5.1 Plan de desarrollo ágil | Nueva subsección: organización del equipo de Developers por especialidad, flujo de una HU y DoD |
| 5.1.3 Sprint backlogs | Tareas reales por HU, tomadas de los issues |
| 5.2.1 / 5.2.2 Backend y Frontend | Estructura modular (coincide con la Figura 23), contrato OpenAPI |
| 5.2.3 Control de versiones (Git) | Ramas, Pull Requests, revisión, integración continua en cada PR; repositorio en GitHub |
| Anexos | `CLAUDE.md`, skills de rol y extractos de la bitácora |
| 5.3.1 Pruebas unitarias | Jest sobre las reglas de negocio |
| 5.3.2 Pruebas de integración | Bruno sobre la API |
| 5.3.3 Pruebas funcionales | Playwright sobre los casos de uso |

La redacción en el documento sigue la regla de siempre: se describe el sistema y el proceso como hechos
consumados, sin lenguaje de "pendiente".

---

## 8. Decisiones

### Tomadas

| Fecha | Decisión |
|---|---|
| 2026-12-28 | Redesarrollo desde cero en un repo nuevo; el código antiguo queda en `sistema-anterior/` como referencia |
| 2026-12-28 | Equipo de 6 roles como skills; máximo 3 agentes activos a la vez |
| 2026-12-28 | OpenAPI/Swagger como contrato y Bruno + Playwright como pruebas |
| 2026-12-28 | Repo público en GitHub (principal) y GitLab (espejo) — reemplazada el mismo día: solo GitHub |
| 2026-12-28 | Solo GitHub: mantener el espejo en GitLab complicaba los push sin aportar nada |
| 2026-12-28 | CI con GitHub Actions desde el Sprint 0 (verifica cada PR de forma independiente al agente); CD en una fase posterior |
| 2026-12-28 | Todo el proceso se documenta en `.md` dentro del repo |
| 2026-12-28 | Tablero Scrum en Trello (conector de claude.ai) en lugar de GitHub Projects; GitHub sigue siendo la fuente de issues y PRs |
| 2026-12-28 | El contrato OpenAPI se escribe a mano (contrato primero), no se genera desde el código: así el frontend y las pruebas empiezan antes que el backend |
| 2026-12-28 | Un PR por hito para los documentos del Product Owner y Claude, en lugar de uno por decisión |

### Abiertas

1. **Declaración del uso de IA:** consultar con el tutor cómo se declara en el documento el uso de agentes
   de IA como equipo de desarrollo.
