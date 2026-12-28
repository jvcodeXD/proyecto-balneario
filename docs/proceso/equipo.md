# Organización del equipo de desarrollo

El desarrollo del sistema aplica el marco de trabajo **Scrum** (Schwaber y Sutherland, 2020). El
Product Owner cumple también el rol de Scrum Master, y el equipo de Developers está formado por
agentes de inteligencia artificial (Claude Code), organizados por especialidad y coordinados con la
herramienta **Orca**, que ejecuta cada agente en un espacio de trabajo aislado (un *git worktree*
con su propia rama).

## Roles

En Scrum todos los integrantes que construyen el incremento son *Developers*. Dentro de ese rol, el
equipo se organiza en seis especialidades, cada una definida por escrito en un archivo de instrucciones
(`.claude/skills/<rol>/SKILL.md`) que establece su misión, sus entradas, las carpetas que puede
modificar, sus pasos de trabajo y su criterio de terminación.

| Rol | Responsabilidad | Restricción principal |
|---|---|---|
| **Product Owner / Scrum Master** | Prioriza el Product Backlog, aprueba contratos y especificación, revisa e integra cada cambio, conduce la Sprint Review y la Retrospectiva | — |
| **Arquitecto** | Define el contrato de la API (OpenAPI), los cambios al modelo de datos y los criterios de aceptación de cada historia | No implementa funcionalidad |
| **Developer Backend** | Implementa la API, la lógica de negocio y la persistencia, con pruebas unitarias | Solo modifica el backend |
| **Developer Frontend** | Implementa la interfaz de usuario según el contrato y el diseño de interfaces | Solo modifica el frontend |
| **Tester** | Diseña y ejecuta las pruebas de API y end-to-end a partir de los criterios de aceptación, y las pruebas de aceptación de cada sprint | No modifica código de producción |
| **Reviewer** | Revisa cada Pull Request frente a las reglas del equipo, el contrato y la especificación | Solo lectura |
| **Documentador** | Registra el proceso de cada sprint y mantiene la coincidencia entre el sistema y el Proyecto de Grado | No modifica código ni pruebas |

Las reglas comunes a todos los roles (arquitectura, convenciones, reglas de negocio y Definición de
Terminado) se encuentran en `CLAUDE.md`. Como máximo **tres agentes trabajan en simultáneo**, de modo que
la revisión humana de cada cambio sea efectiva.

## Separación entre desarrollo y pruebas

Las pruebas de aceptación no las escribe quien implementa la funcionalidad. El Tester las diseña a partir
de los criterios de aceptación y de las reglas de negocio de la especificación, **antes** de la
implementación en el caso de la API. Así, las pruebas verifican lo que el sistema debe hacer y no lo que
el código ya hace.

## Flujo de trabajo de una historia de usuario

```
Arquitecto     → contrato OpenAPI y criterios de aceptación en el issue
Tester         → pruebas de API (Bruno), que fallan mientras no exista la implementación
Dev Backend    → implementación y pruebas unitarias (Jest) hasta que todas las pruebas pasan
Dev Frontend   → interfaz, en paralelo, a partir del contrato
Reviewer       → revisión de cada Pull Request
Product Owner  → verificación e integración a la rama principal
Tester         → pruebas end-to-end (Playwright) del caso de uso
Documentador   → registro al cierre del sprint
```

Los agentes no se comunican entre sí: se coordinan a través de GitHub. El **issue** representa la tarea,
el **Pull Request** la entrega y los **comentarios** la revisión. El estado de cada historia se ve en
un tablero de Trello, cuyas tarjetas mueve cada agente al empezar y al entregar su parte. Cada Pull Request se verifica
automáticamente con integración continua (GitHub Actions).

## Eventos de Scrum

| Evento | Aplicación | Registro |
|---|---|---|
| Sprint Planning | Selección de las historias del sprint y definición de sus contratos por el Arquitecto | `docs/proceso/sprint-N/planning.md` |
| Daily Scrum | Revisión del tablero y del estado de cada agente; resolución de bloqueos | Historial de movimientos del tablero en Trello |
| Sprint Review | Verificación del incremento sobre el sistema en ejecución y aceptación de cada historia | `docs/proceso/sprint-N/review.md` |
| Sprint Retrospective | Las lecciones del sprint se incorporan como reglas nuevas en `CLAUDE.md` o en los skills | `docs/proceso/sprint-N/retro.md` |

## Artefactos

| Artefacto | Dónde |
|---|---|
| Product Backlog | `docs/especificacion/historias-de-usuario.md` e issues de GitHub |
| Sprint Backlog | Issues del sprint y sus Pull Requests; lista `Sprint actual` del tablero en Trello |
| Incremento | Rama `main`, verificada por integración continua |

## Definición de Terminado

Una historia de usuario está terminada cuando:
1. cumple todos sus criterios de aceptación;
2. sus endpoints coinciden con el contrato de la API;
3. superan las verificaciones de estilo, tipos y todas las pruebas (unitarias, de API y end-to-end), en
   local y en integración continua;
4. sus reglas de negocio se encuentran únicamente en la capa de servicio;
5. no tiene observaciones abiertas de revisión;
6. el Product Owner la verificó y la integró.

## Herramientas

| Propósito | Herramienta |
|---|---|
| Agentes de desarrollo | Claude Code (modelos Opus y Sonnet según el rol) |
| Coordinación de agentes | Orca (un *worktree* por tarea) |
| Control de versiones | Git, GitHub (repositorio principal), GitLab (espejo) |
| Tablero Scrum | Trello (una tarjeta por historia de usuario, enlazada a su issue) |
| Contrato y documentación de la API | OpenAPI 3, Swagger UI |
| Pruebas | Jest (unitarias), Bruno (API), Playwright (end-to-end) |
| Integración continua | GitHub Actions |
