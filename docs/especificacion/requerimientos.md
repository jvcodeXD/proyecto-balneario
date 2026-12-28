# Requerimientos

Fuente: Proyecto de Grado, Cap. II (método VORD).

## Actores

| Actor | Responsabilidades |
|---|---|
| **Administrador** | Gestiona ambientes, precios, eventos especiales y cuentas de usuario, incluidas las cuentas de cliente para reservas. Consulta los reportes generales de uso y de ventas. |
| **Operador** | Corresponde al puesto "Boletero(a)". Registra la venta y asignación de ambientes, imprime recibos y consulta reportes de sus propias ventas. |
| **Tocador** | Supervisa los ambientes en uso, marca el ingreso y la salida de los clientes y verifica los tiempos restantes para avisar cuando un turno está por terminar. |
| **Cliente** | Usuario autorizado, con cuenta creada por el Administrador. Crea y cancela sus propias reservas sobre ambientes reservables (no el Sauna Mixto). |

## Requerimientos funcionales

### Administrador

| Código | Requerimiento |
|---|---|
| RF-ADM-01 | Gestionar ambientes: crear, editar y deshabilitar ambientes, asociándolos a un tipo (Sauna Mixto, Sauna, Individual, Familiar, Colorado) y a un precio. |
| RF-ADM-02 | Gestionar precios: crear y editar las tarifas asociadas a cada tipo de ambiente. |
| RF-ADM-03 | Gestionar eventos especiales: crear y editar eventos (diarios o de fecha única) asociados a uno o más ambientes, por ejemplo feriados, cierres o mantenimiento, durante los cuales esos ambientes no están disponibles. |
| RF-ADM-04 | Gestionar las cuentas de usuario: crear, editar y deshabilitar las cuentas de Operador y de Tocador. |
| RF-ADM-05 | Crear las cuentas de los clientes autorizados para reservas en línea. El registro de clientes no es público. |
| RF-ADM-06 | Reporte de ventas diarias por Operador, en un rango de fechas, en pantalla y en PDF. |
| RF-ADM-07 | Reporte de ingresos por tipo de ambiente, en un rango de fechas. |
| RF-ADM-08 | Reporte de ambientes más usados, en un rango de fechas, en pantalla y en PDF. |
| RF-ADM-09 | Reporte de ingresos por usuario (Operador), en pantalla y en PDF. |
| RF-ADM-10 | Gráficos de uso de ambientes y de ventas. |
| RF-ADM-11 | Configurar el horario de atención (apertura y cierre) y la duración máxima de una asignación. *(PO 2026-12-28)* |

### Operador

| Código | Requerimiento |
|---|---|
| RF-OPE-01 | Consultar la disponibilidad de ambientes por tipo antes de registrar una venta. |
| RF-OPE-02 | Registrar la venta directa del Sauna Mixto (piscina), calculando el monto según la cantidad de niños y adultos. |
| RF-OPE-03 | Registrar la venta y asignación de ambientes reservables (Sauna, Individual, Familiar, Colorado), validando el horario para evitar solapamientos. |
| RF-OPE-04 | Registrar los datos del cliente asociado a la venta (nombre, celular) cuando corresponda. |
| RF-OPE-05 | Imprimir el recibo de la venta. |
| RF-OPE-06 | Consultar el historial de sus propias ventas. |
| RF-OPE-07 | Generar reportes de sus propias ventas, filtrados por rango de fechas. |
| RF-OPE-08 | Registrar una reserva presencial para un cliente de boletería, con adelanto, y cancelarla. *(PO 2026-12-28)* |
| RF-OPE-09 | Confirmar la llegada del cliente de una reserva (en línea o presencial), cobrando el saldo pendiente. *(PO 2026-12-28)* |
| RF-OPE-10 | Liberar automáticamente las reservas no confirmadas a los 30 minutos del inicio, si su adelanto no supera el 50 % del total. *(PO 2026-12-28)* |

### Tocador

| Código | Requerimiento |
|---|---|
| RF-TOC-01 | Visualizar los ambientes en uso, ordenados por el tiempo restante hasta el fin del turno. |
| RF-TOC-02 | Identificar por color el nivel de urgencia: crítico ≤ 10 min; próximo ≤ 20 min; normal el resto. |
| RF-TOC-03 | Filtrar los ambientes por tipo. |
| RF-TOC-04 | Marcar el ingreso del cliente a un ambiente asignado. |
| RF-TOC-05 | Marcar la finalización de un turno, liberando el ambiente. |
| RF-TOC-06 | Actualizar la información en pantalla automáticamente, sin recarga manual. |

### Cliente

| Código | Requerimiento |
|---|---|
| RF-CLI-01 | Iniciar sesión con las credenciales creadas por el Administrador. |
| RF-CLI-02 | Consultar la disponibilidad de ambientes reservables (Sauna, Individual, Familiar, Colorado) por fecha y horario. |
| RF-CLI-03 | Crear una reserva sobre un ambiente reservable disponible, indicando la cantidad de personas, con al menos dos horas de anticipación y sin solapamientos con otras reservas o ventas. |
| RF-CLI-04 | Consultar el historial y el estado de sus propias reservas. |
| RF-CLI-05 | Cancelar una reserva propia mientras esté pendiente. |

## Requerimientos no funcionales

| Código | Categoría | Requerimiento |
|---|---|---|
| RNF-01 | Seguridad | Las contraseñas se almacenan cifradas, sin conservar el valor original. |
| RNF-02 | Seguridad | Acceso mediante autenticación, con sesiones de 2 horas como máximo; después se exige un nuevo inicio de sesión. |
| RNF-03 | Seguridad | Cada función se restringe según el rol del usuario autenticado (Administrador, Operador, Tocador, Cliente). |
| RNF-04 | Desempeño | La asignación de ambientes se valida en tiempo real, evitando solapamientos o asignaciones duplicadas. |
| RNF-05 | Desempeño | La vista del Tocador se actualiza automáticamente cada 60 segundos. |
| RNF-06 | Disponibilidad | El sistema está disponible durante el horario de atención (04:00 a 19:00), incluidos fines de semana y feriados. |
| RNF-07 | Usabilidad | Diseño visual consistente y responsivo, para escritorio y tablet (punto de venta y ronda del Tocador). |
| RNF-08 | Usabilidad | Retroalimentación visual inmediata ante cada acción (confirmación o error, color por urgencia). |
| RNF-09 | Portabilidad | Se instala y ejecuta de forma uniforme en distintos equipos, sin configuración manual compleja. |
| RNF-10 | Integridad de datos | Coherencia entre ambientes, precios, ventas y usuarios; sin registros huérfanos ni inconsistentes. |
| RNF-11 | Integridad de datos | La eliminación de registros es lógica, no física, para conservar el historial. |
| RNF-12 | Mantenibilidad | Organización modular: se agregan funcionalidades sin afectar las existentes. |
