# Especificación del sistema

Extraída del Proyecto de Grado (*Sistema de información para la administración y control de ambientes
del Balneario Uncía*). Es la **fuente de verdad** para todo el equipo: si el código o el contrato
la contradicen, se corrige el código o el contrato, o se abre una pregunta.

| Archivo | Contenido | Sección del documento |
|---|---|---|
| [requerimientos.md](requerimientos.md) | Actores, requerimientos funcionales y no funcionales | Cap. II, 2.1–2.3 |
| [historias-de-usuario.md](historias-de-usuario.md) | Épicas, HU, prioridad, puntos y sprint | Cap. II, 2.4 · Cap. V, 5.1 |
| [casos-de-uso.md](casos-de-uso.md) | Los 20 casos de uso y el detalle de los de prioridad Alta | Cap. III, 3.3 |
| [reglas-de-negocio.md](reglas-de-negocio.md) | Reglas numeradas (`RN-NN`) con su origen | Sección 3 (Tabla 1), Cap. II–IV |
| [modelo-de-datos.md](modelo-de-datos.md) | Tablas, columnas, enumeraciones y relaciones | Cap. III, 3.4 · Cap. IV, 4.2 |
| [interfaces.md](interfaces.md) | Pantallas por rol y navegación | Cap. IV, 4.4 |
| [preguntas-abiertas.md](preguntas-abiertas.md) | Vacíos o ambigüedades que debe resolver el Product Owner | — |

## Cómo se cita

En issues, pruebas y PRs se citan los códigos: `HU-08`, `CU-OPE-03`, `RF-OPE-03`, `RNF-04`, `RN-08`.
Una prueba que verifica una regla lleva su código en el nombre, por ejemplo
`RN-04: Individual rechaza más de 5 personas`.

## Cómo se cambia

La especificación **sí se puede cambiar y ampliar** (un campo nuevo, una regla nueva, una HU nueva),
pero solo por este camino:

1. El Product Owner decide el cambio. Si nace de una pregunta abierta, se responde allí.
2. PR `docs(especificacion): <cambio>` que actualiza estos archivos. Lo aprueba el Product Owner.
3. El Arquitecto lo refleja en `docs/api/openapi.yaml` y en el issue de la HU afectada.
4. Si cambia el modelo de datos, el Dev Backend crea una **migración nueva**. Las migraciones ya
   integradas a `main` nunca se editan.
5. El Documentador lo registra en la propuesta de cambios al Proyecto de Grado del sprint, para que
   el documento siga coincidiendo con el sistema.
