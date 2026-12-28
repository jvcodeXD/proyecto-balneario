---
name: Historia de usuario
about: Una HU del Product Backlog, con su contrato y criterios de aceptación
title: "HU-NN: <título corto>"
labels: ["tipo:historia"]
---

## Historia

Como **<actor>**, quiero **<funcionalidad>**, para **<beneficio>**.

| Épica | Sprint | Prioridad | Puntos |
|---|---|---|---|
| N — <nombre> | N | Alta / Media / Baja | N |

**Referencias:** CU-… · RF-… · RN-… · RNF-… (ver `docs/especificacion/`)

## Criterios de aceptación

_Los escribe el Arquitecto. Uno por cada regla y por cada excepción del caso de uso._

- [ ] **CA-1:** Dado <contexto>, cuando <acción>, entonces <resultado>.
- [ ] **CA-2:** …

## Contrato

_Endpoints de `docs/api/openapi.yaml` que usa esta HU._

| Método | Ruta | Rol | Descripción |
|---|---|---|---|
| | | | |

## Cambios al modelo de datos

_Tablas, columnas, tipos e índices nuevos o modificados. "Ninguno" si no aplica._

## Partes y responsables

- [ ] Contrato — `/arquitecto` — PR #
- [ ] Pruebas de API (Bruno) — `/tester HU-NN api` — rama `hu-NN/backend`
- [ ] Backend — `/dev-backend HU-NN` — PR #
- [ ] Frontend — `/dev-frontend HU-NN` — PR #
- [ ] Pruebas e2e (Playwright) — `/tester HU-NN e2e` — PR #

## Dependencias

_HU o issues que deben estar terminados antes. "Ninguna" si no aplica._

## Notas técnicas

_Del Arquitecto: decisiones, ADR relacionados, advertencias._
