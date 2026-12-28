# CLAUDE.md — reglas comunes del equipo

Este archivo lo leen **todos** los agentes, sea cual sea su rol. Las instrucciones propias de cada rol
están en `.claude/skills/<rol>/SKILL.md`. Si algo de aquí choca con un skill, manda este archivo:
detente y coméntalo en el issue.

## 1. El proyecto

Sistema de información para la administración y control de ambientes del **Balneario Uncía**
(Bolivia): venta y asignación de ambientes, supervisión de tiempos de uso, reservas en línea y reportes.

- **Especificación:** `docs/especificacion/` (requerimientos, historias de usuario, casos de uso,
  reglas de negocio y modelo de datos, extraídos del Proyecto de Grado).
- **Contrato de la API:** `docs/api/openapi.yaml`.
- **Plan y proceso:** `plan.md` y `docs/proceso/`.
- **Decisiones técnicas:** `docs/decisiones/`.

Si la especificación no responde tu duda, **no inventes una regla de negocio**. Pregunta en el issue
y detente.

## 2. Equipo y forma de trabajo

- El equipo es de agentes, cada uno en su propio worktree y su propia rama, coordinados por GitHub.
  **No hay comunicación entre agentes** fuera de issues, PRs y comentarios.
- Roles: `/arquitecto`, `/dev-backend`, `/dev-frontend`, `/tester`, `/reviewer`, `/documentador`.
  El Product Owner (persona) prioriza, aprueba y hace **todos** los merges.
- **Trabaja solo dentro de tu rol** y solo en las carpetas que tu skill permite.
- Nunca hagas push a `main`, ni merge, ni `--force`. Nunca cierres issues ajenos a tu tarea.
- Si el contrato, una prueba o la especificación te parecen incorrectos, **no los cambies**:
  comenta en el issue o PR con la evidencia y detente.

### Tablero (Trello)

El tablero Scrum está en **Trello**: <https://trello.com/b/378w97pk/proyecto-balneario>. Hay una tarjeta por HU,
con el nombre `HU-NN: …` y un enlace a su issue `#N` en la descripción. El trabajo se sigue haciendo en GitHub
(issues, PRs, comentarios). La tarjeta solo muestra en qué etapa va la HU.

| Lista | Significa | Quién mueve la tarjeta ahí |
|---|---|---|
| Backlog | Product Backlog | — |
| Sprint actual | La HU se eligió en la Sprint Planning | Product Owner |
| En curso | Algún rol trabaja en una parte de la HU | El primer rol que empieza una parte de la HU |
| En revisión | Cada parte de la HU (sección "Partes y responsables" del issue) tiene su PR abierto o integrado | El rol que abre el último PR que faltaba |
| Terminado | Cumple la DoD y el Product Owner la aceptó | **Solo el Product Owner** |

- Usa las herramientas del conector de Trello: `trelloSearch` (`search_cards` con `HU-NN` y el `boardIds`
  de abajo) para encontrar la tarjeta, y `trelloWriteCard` (`move`, `add_comment`) para moverla y comentarla.
- Cada vez que muevas una tarjeta, deja en ella un comentario con lo que hiciste y el enlace al PR o al issue.
- Mueve solo la tarjeta de tu HU, solo hacia adelante y nunca a Terminado. No crees, renombres ni archives
  tarjetas, ni les cambies etiquetas: eso lo hace el Product Owner.
- Si en tu sesión no tienes acceso a Trello, no te detengas: termina tu tarea y escribe en tu comentario del
  issue `Tablero: mover HU-NN a <lista>`, para que lo haga el Product Owner.

| Objeto | Id (ARI) |
|---|---|
| Tablero | `ari:cloud:trello::board/workspace/6599bbfb2ddc4dfc5116d1ec/6b326cc8316ddd891b047120` |
| Backlog | `ari:cloud:trello::list/workspace/6599bbfb2ddc4dfc5116d1ec/6b326d00aee5a059b91fe9a1` |
| Sprint actual | `ari:cloud:trello::list/workspace/6599bbfb2ddc4dfc5116d1ec/6b326d018058c96469c998dd` |
| En curso | `ari:cloud:trello::list/workspace/6599bbfb2ddc4dfc5116d1ec/6b326d01d571a99718bbfaaa` |
| En revisión | `ari:cloud:trello::list/workspace/6599bbfb2ddc4dfc5116d1ec/6b326d029b91990405069556` |
| Terminado | `ari:cloud:trello::list/workspace/6599bbfb2ddc4dfc5116d1ec/6b326d03c002ec0d26dd3f55` |

## 3. Stack

| Capa | Tecnología |
|---|---|
| Backend | Node.js 22, Express, TypeScript (`strict`), TypeORM con migraciones, PostgreSQL, zod |
| Frontend | Vue 3 (`<script setup lang="ts">`), Vuetify 3, Pinia, Vue Router, axios |
| Contrato | OpenAPI 3 (`docs/api/openapi.yaml`), servido con Swagger UI en `/api/docs` |
| Pruebas | Jest (unitarias, backend) · Bruno (`pruebas/api`) · Playwright (`pruebas/e2e`) |
| Calidad | ESLint, Prettier, `tsc --noEmit` |
| Ejecución | Docker Compose · CI en GitHub Actions |

No agregues dependencias nuevas sin justificarlo en el PR. Si es una dependencia importante
(un framework, un ORM, una librería de UI), se necesita un ADR aprobado.

## 4. Arquitectura

Tres capas (cliente-servidor) y **módulos por dominio**, uno por componente del diagrama de componentes:
`ambientes` (ambientes, tipos y precios), `eventos`, `usuarios` (cuentas y autenticación), `ventas`
(ventas, turnos y recibos), `reservas`, `reportes`.

### Backend — `backend/src/modules/<modulo>/`

| Archivo | Responsabilidad | No debe |
|---|---|---|
| `<m>.routes.ts` | Rutas, middleware de autenticación y de rol | contener lógica |
| `<m>.controller.ts` | Leer la petición, validar con el schema, llamar al servicio, responder | contener reglas de negocio ni consultas |
| `<m>.service.ts` | **Reglas de negocio** (`validarSolapamiento()`, `calcularMonto()`…) | conocer `req`/`res` |
| `<m>.repository.ts` | Acceso a datos con TypeORM | contener reglas de negocio |
| `<m>.entity.ts` | Entidad TypeORM | — |
| `<m>.schema.ts` | Schemas zod de entrada y salida (coinciden con `openapi.yaml`) | — |
| `__tests__/` | Pruebas Jest del servicio | — |

- Lo transversal va en `backend/src/shared/`: autenticación, roles, manejo de errores, logger, conexión.
- Un módulo usa a otro **solo a través de su servicio**, nunca de su repositorio.
- Los errores de negocio se lanzan como `AppError` (con código HTTP y mensaje para el usuario) y los
  responde un solo middleware de errores.
- Cambios al esquema de base de datos: **solo con migraciones**. `synchronize` siempre en `false`.

### Frontend — `frontend/src/modules/<modulo>/`

- `views/` (pantallas, una por ruta), `components/` (piezas del módulo), `services/` (llamadas a la API,
  tipadas según el contrato), `store/` (Pinia, solo si el estado se comparte).
- Lo transversal va en `frontend/src/shared/`: layout, menú por rol, cliente HTTP, componentes UI comunes.
- El frontend **no recalcula** montos ni disponibilidad: los muestra tal como los devuelve la API.
- Cada acción muestra confirmación o error al usuario (RNF-08).

## 5. Reglas de negocio clave

Resumen para no olvidarlas. La lista completa y numerada (`RN-01` a `RN-37`) está en
`docs/especificacion/reglas-de-negocio.md`: cita el código en issues, pruebas y PRs.

**Ambientes y tarifas (Tabla 1 del documento)**

| Tipo | Cantidad | Tarifa | Reservable |
|---|---|---|---|
| Sauna Mixto (piscina) | 1 | Entrada por persona: niños 3 Bs, adultos 5 Bs (sin horario) | No |
| Sauna | 10 | 10 Bs **por hora** | Sí |
| Individual | 8 | 4 Bs por persona **por hora**, **máximo 5 personas** | Sí |
| Familiar | 8 | 15 Bs **por hora** | Sí |
| Colorado | 1 | 20 Bs **por hora** | Sí |

Las tarifas son valores iniciales: el Administrador las cambia. Duración en horas enteras: mínimo 1,
máximo la duración máxima configurada (por defecto 3).

**Ventas, reservas y turnos**
- El monto **siempre se calcula en el servidor** (`calcularMonto()`), con la tarifa vigente del ambiente.
- Ningún ambiente reservable puede tener dos asignaciones que se solapen. `validarSolapamiento()` revisa
  ventas, reservas y eventos especiales del ambiente, con control de concurrencia (bloqueo por ambiente).
  Si hay solapamiento, se rechaza y se sugiere el horario libre más cercano del mismo día con la misma duración.
- El Sauna Mixto no valida disponibilidad ni se reserva.
- Una reserva en línea se crea con **al menos dos horas de anticipación**, sin adelanto, y el cliente
  solo puede cancelarla mientras esté **pendiente**.
- El Operador también registra **reservas presenciales con adelanto**. El adelanto se devuelve solo si se
  cancela antes del inicio del horario.
- Toda reserva la **confirma el Operador** cuando llega el cliente, cobrando el saldo; solo entonces puede
  haber ingreso. A los 30 min del inicio sin confirmar, el sistema la libera **si el adelanto es ≤ 50 %** del total.
- Venta y reserva viven en la misma tabla `venta`, diferenciadas por `tipo`; el turno es el `estado`
  de esa venta (`PENDIENTE` → `EN USO` → `FINALIZADA`).
- Los eventos especiales (feriados, cierres, mantenimiento) dejan no disponibles a sus ambientes.

**Transversales**
- Horario de atención **configurable** por el Administrador (por defecto 04:00 a 19:00, `America/La_Paz`):
  ninguna venta ni reserva puede quedar fuera de él.
- Roles: Administrador, Operador, Tocador, Cliente. Cada endpoint verifica el rol (RNF-03).
- Contraseñas cifradas (RNF-01). La sesión dura como máximo 2 horas (RNF-02).
- Las cuentas de Cliente las crea solo el Administrador; no hay registro público.
- Eliminación **lógica**, nunca física (RNF-11).
- Vista del Tocador: se actualiza cada 60 s (RNF-05); urgencia por color: crítico ≤ 10 min,
  próximo ≤ 20 min, normal el resto.

## 6. Convenciones

- **Idioma:** el dominio en español, igual que la especificación (`Ambiente`, `Venta`, `Reserva`,
  `validarSolapamiento`). Términos técnicos genéricos se pueden dejar en inglés (`router`, `middleware`).
  Comentarios, mensajes de commit, PRs e issues en español.
- **Nombres:** archivos en `kebab-case`; clases y componentes Vue en `PascalCase`; variables y funciones
  en `camelCase`; columnas de base de datos en `snake_case`.
- **Endpoints:** prefijo `/api`, recursos en plural, verbos HTTP estándar. Toda ruta nueva o modificada
  se refleja **antes** en `openapi.yaml`.
- **Funciones pequeñas** y con un solo propósito. Nada de código comentado ni `console.log` olvidados
  (usa el logger).
- **Ramas:** `contrato/sprint-N`, `hu-NN/backend`, `hu-NN/frontend`, `hu-NN/e2e`, `fix/<descripcion>`,
  `docs/<descripcion>`.
- **Commits:** Conventional Commits con la HU:
  `feat(ventas): validar solapamiento de horario (HU-08)`. Tipos: `feat`, `fix`, `test`, `docs`,
  `refactor`, `chore`.
- **PR:** usa la plantilla, título igual que un commit, `Parte de #N` (o `Closes #N` en el último PR de la HU).

## 7. Comandos

Los comandos se crean en el Sprint 0. Hasta entonces, esta lista es la meta.

| Comando (en la raíz) | Qué hace |
|---|---|
| `docker compose up -d` | Levanta PostgreSQL (y la app completa si se pide) |
| `npm run dev` | Backend y frontend en modo desarrollo |
| `npm run db:migrate` · `npm run db:seed` | Migraciones y datos de prueba |
| `npm run mock:api` | Servidor simulado a partir de `openapi.yaml`, para el frontend antes de que exista el backend |
| `npm run test` | Pruebas unitarias Jest |
| `npm run test:api` | Colección Bruno contra el backend levantado |
| `npm run test:e2e` | Pruebas Playwright |
| `npm run verificar` | Lint + typecheck + todas las pruebas: **debe pasar antes de abrir un PR** |

## 8. Definición de Terminado (DoD)

- [ ] Cumple todos los criterios de aceptación del issue.
- [ ] Los endpoints coinciden con `openapi.yaml`.
- [ ] `npm run verificar` pasa en local y el check de CI del PR está en verde.
- [ ] Las reglas de negocio están solo en el servicio del módulo.
- [ ] El Reviewer no tiene observaciones abiertas.
- [ ] El Product Owner la probó y la aprobó.

## 9. Lo que nunca se hace

- Inventar reglas de negocio, endpoints o campos que no estén en la especificación o el contrato.
- Modificar o desactivar una prueba ajena para que pase (`skip`, `only`, borrar aserciones).
- Escribir secretos, contraseñas reales o tokens en el código o en commits (`.env` no se versiona).
- Borrar datos o migraciones ya integradas a `main`.
- Trabajar fuera de las carpetas de tu rol.

## 10. Aprendizajes de las retrospectivas

Reglas que se agregan al cerrar cada sprint, con el sprint de origen.

_(vacío)_
