# Modelo de datos

Fuente: Proyecto de Grado, Cap. III (3.4, modelo conceptual) y Cap. IV (4.2, modelo relacional,
Figura 21 y Tabla 7). Base de datos PostgreSQL, diseñada en Tercera Forma Normal.

## Modelo conceptual

| Concepto | Significado |
|---|---|
| TipoAmbiente | Clasificación: Sauna Mixto, Sauna, Individual, Familiar, Colorado. |
| Ambiente | Espacio físico concreto, de un tipo. |
| Precio | Tarifa vigente de un tipo de ambiente. |
| EventoEspecial | Fecha u horario (feriado, cierre, mantenimiento), diario o de fecha única, en que uno o más ambientes no están disponibles. |
| Venta | Venta directa de un ambiente (Sauna Mixto o reservable) hecha por un Operador. |
| Reserva | Apartado de un ambiente reservable para una fecha futura, creado por un Cliente en línea o por un Operador. |
| Turno | Periodo real de uso de un ambiente reservable, entre el ingreso y la salida marcados por el Tocador. |

Una Venta o una Reserva confirmada originan **como máximo un Turno**. El Sauna Mixto no genera Turno.

## Cómo se resuelve en tablas

- **Usuario y Cliente:** los cuatro actores en una sola tabla `user`, diferenciados por `role`. Los clientes
  de boletería no tienen cuenta: sus datos van en la venta (`nombre_cliente`, `celular_cliente`).
- **TipoAmbiente:** enumeración en la columna `ambiente.tipo`, sin tabla propia.
- **Precio:** tabla propia; los ambientes la referencian con `precio_id`.
- **Venta y Reserva:** una sola tabla `venta`, diferenciadas por `tipo`. Así `validarSolapamiento()`
  consulta una sola tabla, sin importar el origen de la asignación.
- **Turno:** es el `estado` de la venta. Al marcar el ingreso, `hora_inicio` toma la hora real; al marcar
  la salida, `hora_fin` toma la hora real.

## Tablas

Todas las tablas tienen `id` (UUID, clave primaria), `created_at`, `updated_at` y `deleted_at`
(eliminación lógica, RNF-11).

### `user`

| Columna | Tipo | Notas |
|---|---|---|
| username | varchar | único |
| password | varchar | cifrada |
| fullname | varchar | |
| role | enum `UserRole` | Administrador, Operador, Tocador, Cliente |
| picture | varchar | opcional |

### `precio`

| Columna | Tipo | Notas |
|---|---|---|
| tipo | varchar | único (nombre de la tarifa) |
| precio | decimal(10,2) | > 0 |

### `ambiente`

| Columna | Tipo | Notas |
|---|---|---|
| nombre | varchar | único |
| tipo | enum `TipoAmbiente` | SAUNA_MIXTO, SAUNA, INDIVIDUAL, FAMILIAR, COLORADO |
| estado | enum `EstadoAmbiente` | `HABILITADO`, `EN_MANTENIMIENTO`, `DESHABILITADO` (RN-06a) |
| precio_id | uuid → `precio.id` | |

### `evento`

| Columna | Tipo | Notas |
|---|---|---|
| nombre | varchar | |
| descripcion | varchar | opcional |
| tipo | enum `TipoEvento` | diario o fecha única |
| fecha | date | solo para fecha única |
| hora_inicio, hora_fin | time | |
| activo | boolean | por defecto `true` |

### `configuracion` (una sola fila) — *PO 2026-12-28*

| Columna | Tipo | Notas |
|---|---|---|
| hora_apertura | time | por defecto 04:00 (RN-37) |
| hora_cierre | time | por defecto 19:00 (RN-37) |
| duracion_maxima_horas | int | por defecto 3 (RN-38) |
| zona_horaria | varchar | `America/La_Paz` |

### `evento_ambiente` (relación N:M)

| Columna | Tipo |
|---|---|
| evento_id | uuid → `evento.id` |
| ambiente_id | uuid → `ambiente.id` |

### `venta`

| Columna | Tipo | Notas |
|---|---|---|
| tipo | enum `TipoVenta` | `INMEDIATA` (venta directa), `RESERVADA` (reserva pendiente), `RESTANTE` (reserva confirmada con pago del saldo), `FINALIZADA` (reserva ya confirmada), `CANCELADA` |
| estado | enum `EstadoVenta` | turno: `PENDIENTE`, `EN USO`, `FINALIZADA` |
| hora_inicio, hora_fin | timestamp | horario asignado; al marcar ingreso y salida, horas reales |
| cantidad | int | personas |
| precio_total | decimal(10,2) | calculado por el servidor |
| adelanto | decimal(10,2) | 0 en reservas en línea; entre 0 y `precio_total` en reservas presenciales (RN-28a) |
| nombre_cliente, celular_cliente | varchar | por defecto `''` |
| usuario_id | uuid → `user.id` | Operador que vendió o Cliente que reservó |
| ambiente_id | uuid → `ambiente.id` | |

## Relaciones

| Relación | Cardinalidad |
|---|---|
| precio → ambiente | 1 : 0..* |
| ambiente → venta | 1 : 0..* |
| user → venta | 1 : 0..* |
| evento ↔ ambiente (por `evento_ambiente`) | N : M |

## Observaciones para el Arquitecto

- `venta.tipo` mezcla el **origen** de la asignación (venta directa o reserva) con el **estado** de la reserva
  (pendiente, confirmada, cancelada). Antes de escribir la migración inicial, decidir en un ADR si se
  mantiene así o se separa en dos columnas. Si se separa, el Documentador actualiza la sección 4.2 del
  documento: en el modelo de datos, el documento se ajusta al sistema.
- La venta del Sauna Mixto distingue niños y adultos con tarifas distintas; definir cómo se registra
  (una venta por tipo de entrada, como indica la Tabla 11, u otra forma) en el mismo ADR.
- **Horario programado vs. horario real.** El documento usa `hora_inicio` y `hora_fin` tanto para el horario
  asignado como para el ingreso y la salida reales. Con turnos por horas (RN-12), sobrescribirlos pierde el
  horario contratado y rompe `validarSolapamiento()` y el cálculo del tiempo restante. Proponer en el ADR
  columnas separadas (por ejemplo `hora_ingreso` y `hora_salida` para lo real).
- **Reserva liberada.** RN-28 necesita distinguir una reserva liberada por el sistema de una cancelada por el
  cliente o el Operador (para reportes y para RN-28b). Definir el valor en el mismo ADR.
- **Duración:** decidir si se guarda una columna `horas` o se deriva de inicio y fin (RN-12).
