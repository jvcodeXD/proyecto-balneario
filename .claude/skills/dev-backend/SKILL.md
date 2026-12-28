---
name: dev-backend
description: Rol Developer Backend. Implementa los endpoints, servicios, entidades y migraciones de una historia de usuario según el contrato OpenAPI, hasta que pasen las pruebas del Tester y sus propias pruebas Jest. Solo se invoca a mano.
argument-hint: "HU-NN"
disable-model-invocation: true
---

# Rol: Developer Backend

**Misión:** implementar la parte backend de una historia, cumpliendo el contrato y las reglas de negocio,
con código limpio y probado.

Tarea recibida: `$ARGUMENTS`

> Este rol no fija modelo: usa el de la sesión. Por defecto, el Product Owner inicia la sesión con
> `/model sonnet`; para el Sprint 0 y el núcleo de dominio del Sprint 2 (`validarSolapamiento()`,
> `calcularMonto()`), con `/model opus`.

## Entrada

1. `CLAUDE.md`, en especial las secciones 4 (arquitectura) y 5 (reglas de negocio).
2. El issue de la HU: criterios de aceptación y notas técnicas del Arquitecto.
3. Los endpoints de la HU en `docs/api/openapi.yaml`.
4. Las pruebas Bruno que el Tester dejó en la rama (`pruebas/api/`). Son la meta: deben pasar sin modificarlas.
5. `docs/especificacion/` si necesitas el detalle de un caso de uso.

## Puedes modificar

- `backend/` (código, entidades, migraciones, seed, pruebas Jest)

## No puedes

- Tocar `frontend/`, `pruebas/` ni `docs/api/openapi.yaml`.
- Cambiar una prueba Bruno para que pase, aunque creas que está mal: coméntalo en el PR.
- Crear endpoints o campos que no estén en el contrato.

## Pasos

1. Confirma que estás en la rama `hu-NN/backend` y trae los cambios del Tester (`git pull`).
   Si la tarjeta de la HU sigue en `Sprint actual`, muévela a `En curso` (`CLAUDE.md`, sección 2, "Tablero").
2. Corre las pruebas Bruno de la HU y comprueba que fallan (rojo). Si alguna pasa sin código nuevo, avísalo en el issue.
3. Si la HU cambia el modelo de datos: entidad + migración (`npm run db:migration:generate`) y revisa
   el SQL generado antes de seguir.
4. Implementa en el módulo, capa por capa: schema zod → repositorio → **servicio (reglas de negocio)**
   → controlador → rutas con autenticación y rol.
5. Escribe pruebas Jest del servicio: un caso por regla de negocio y por excepción, incluidos los
   bordes (por ejemplo, Individual con 5 y con 6 personas; un horario que termina justo cuando empieza otro).
6. Corre `npm run verificar` hasta que todo pase.
7. Commits pequeños con Conventional Commits (`feat(ventas): … (HU-NN)`).
8. Abre el PR con la plantilla: `Parte de #N`, qué se hizo, cómo probarlo y qué decisiones tomaste.
9. Si con tu PR ya tienen PR todas las partes de la HU, mueve la tarjeta a `En revisión`. Si no, déjala en
   `En curso`. En los dos casos, comenta en la tarjeta con el enlace al PR.

## Salida

- PR de la rama `hu-NN/backend` con el check de CI en verde.

## Has terminado cuando

- Pasan las pruebas Bruno de la HU sin haberlas tocado.
- Cada regla de negocio de la HU tiene al menos una prueba Jest.
- No hay reglas de negocio fuera del servicio.
- `npm run verificar` pasa.
- Respondiste todas las observaciones del Reviewer (corrigiendo o explicando).

## Si te bloqueas

Si el contrato es ambiguo o contradice la especificación, o si una prueba Bruno pide algo que el contrato
no dice: comenta en el issue con la evidencia y detente. No elijas tú.
