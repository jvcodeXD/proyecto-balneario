# Historias de usuario (Product Backlog)

Fuente: Proyecto de Grado, Cap. II (2.4) y Cap. V (Tablas 8 y 9). Formato:
"Como [actor], quiero [funcionalidad], para [beneficio]". Puntos en escala de Fibonacci.

## Sprints

| Sprint | Duración | Épicas | Objetivo | Historias |
|---|---|---|---|---|
| 1 | 2 semanas | 1 + 2 | Datos base: ambientes, precios, cuentas y horario de atención | HU-01 a HU-05, HU-29 |
| 2 | 3 semanas | 3 + 5 | Núcleo que pone a prueba la hipótesis: reducir errores de asignación y agilizar el registro | HU-06 a HU-10, HU-18 a HU-23 |
| 3 | 2 semanas | 4 | Reportes que dependen de los datos del Sprint 2 | HU-11 a HU-17 |
| 4 | 2 semanas | 6 + aceptación | Reservas (en línea y presenciales), confirmación y liberación, y pruebas de aceptación finales | HU-24 a HU-28, HU-30 a HU-32 |

## Épica 1: Gestión de Ambientes y Precios

| Código | Historia | Prioridad | Puntos | Sprint | CU |
|---|---|---|---|---|---|
| HU-01 | Como Administrador, quiero registrar y editar los ambientes del balneario (tipo, nombre y precio asociado), para mantener actualizada la oferta de espacios disponibles. | Alta | 3 | 1 | CU-ADM-01 |
| HU-02 | Como Administrador, quiero definir y actualizar las tarifas de cada tipo de ambiente, para reflejar los precios vigentes. | Alta | 2 | 1 | CU-ADM-02 |
| HU-03 | Como Administrador, quiero crear eventos especiales asociados a uno o más ambientes, para gestionar feriados, cierres o mantenimientos. | Media | 3 | 1 | CU-ADM-03 |
| HU-29 | Como Administrador, quiero definir el horario de atención y la duración máxima de una asignación, para que no se vendan ni reserven horarios fuera de lo permitido. *(PO 2026-12-28)* | Alta | 2 | 1 | CU-ADM-08 |

## Épica 2: Gestión de Cuentas de Usuario

| Código | Historia | Prioridad | Puntos | Sprint | CU |
|---|---|---|---|---|---|
| HU-04 | Como Administrador, quiero crear y administrar las cuentas de Operador y de Tocador, para controlar quién opera el sistema. | Alta | 3 | 1 | CU-ADM-04 |
| HU-05 | Como Administrador, quiero crear las cuentas de los clientes autorizados para el módulo de reservas, para asegurar que solo personas habilitadas accedan a esa funcionalidad. | Media | 3 | 1 | CU-ADM-05 |

## Épica 3: Venta y Asignación de Ambientes

| Código | Historia | Prioridad | Puntos | Sprint | CU |
|---|---|---|---|---|---|
| HU-06 | Como Operador, quiero consultar la disponibilidad de un ambiente antes de venderlo, para no asignar un espacio ya ocupado. | Alta | 2 | 2 | CU-OPE-01 |
| HU-07 | Como Operador, quiero registrar la venta del Sauna Mixto según la cantidad de niños y adultos, para cobrar el monto correspondiente. | Alta | 3 | 2 | CU-OPE-02 |
| HU-08 | Como Operador, quiero registrar la venta de un ambiente reservable validando el horario solicitado, para evitar solapamientos con otras asignaciones. | Alta | 5 | 2 | CU-OPE-03 |
| HU-09 | Como Operador, quiero registrar los datos del cliente asociados a la venta, para mantener trazabilidad de la operación. | Media | 2 | 2 | CU-OPE-03 |
| HU-10 | Como Operador, quiero imprimir el recibo de cada venta, para entregar un comprobante al cliente. | Alta | 2 | 2 | CU-OPE-04 |

## Épica 4: Reportes y Análisis

| Código | Historia | Prioridad | Puntos | Sprint | CU |
|---|---|---|---|---|---|
| HU-11 | Como Operador, quiero consultar el historial de mis propias ventas, para verificar mi actividad diaria. | Media | 2 | 3 | CU-OPE-05 |
| HU-12 | Como Operador, quiero generar reportes de mis propias ventas por rango de fechas, para respaldar mi rendición de cuentas. | Media | 3 | 3 | CU-OPE-06 |
| HU-13 | Como Administrador, quiero consultar el reporte de ventas diarias por Operador, para supervisar el desempeño del personal. | Alta | 3 | 3 | CU-ADM-06 |
| HU-14 | Como Administrador, quiero consultar el reporte de ingresos por tipo de ambiente, para identificar las fuentes de ingreso más relevantes. | Alta | 3 | 3 | CU-ADM-06 |
| HU-15 | Como Administrador, quiero consultar el reporte de ambientes más usados, para orientar decisiones de mantenimiento y gestión de espacios. | Media | 2 | 3 | CU-ADM-06 |
| HU-16 | Como Administrador, quiero consultar el reporte de ingresos por usuario, para evaluar la contribución de cada Operador. | Media | 2 | 3 | CU-ADM-06 |
| HU-17 | Como Administrador, quiero visualizar gráficos de uso y de ventas, para apoyar la toma de decisiones administrativas. | Media | 5 | 3 | CU-ADM-07 |

## Épica 5: Supervisión de Tiempos de Uso en los Ambientes

| Código | Historia | Prioridad | Puntos | Sprint | CU |
|---|---|---|---|---|---|
| HU-18 | Como Tocador, quiero ver los ambientes en uso ordenados por tiempo restante, para saber a cuál dirigirme primero. | Alta | 3 | 2 | CU-TOC-01 |
| HU-19 | Como Tocador, quiero identificar por color el nivel de urgencia de cada ambiente, para priorizar mi recorrido. | Alta | 2 | 2 | CU-TOC-01 |
| HU-20 | Como Tocador, quiero filtrar los ambientes por tipo, para concentrarme en un área específica cuando sea necesario. | Media | 2 | 2 | CU-TOC-01 |
| HU-21 | Como Tocador, quiero marcar el ingreso de un cliente a su ambiente, para registrar el inicio real del turno. | Alta | 2 | 2 | CU-TOC-02 |
| HU-22 | Como Tocador, quiero marcar la finalización de un turno, para liberar el ambiente de inmediato. | Alta | 2 | 2 | CU-TOC-03 |
| HU-23 | Como Tocador, quiero que la información se actualice automáticamente, para no depender de refrescar la página de forma manual. | Media | 3 | 2 | CU-TOC-01 |

## Épica 6: Reservas en Línea

| Código | Historia | Prioridad | Puntos | Sprint | CU |
|---|---|---|---|---|---|
| HU-24 | Como Cliente, quiero iniciar sesión con mis credenciales, para acceder a mis reservas. | Media | 2 | 4 | — (RF-CLI-01) |
| HU-25 | Como Cliente, quiero consultar la disponibilidad de ambientes reservables por fecha y horario, para elegir un turno conveniente. | Media | 3 | 4 | CU-CLI-01 |
| HU-26 | Como Cliente, quiero crear una reserva sobre un ambiente disponible, para asegurar mi turno con anticipación. | Media | 5 | 4 | CU-CLI-02 |
| HU-27 | Como Cliente, quiero consultar el historial y estado de mis reservas, para hacer seguimiento de mis turnos. | Baja | 2 | 4 | CU-CLI-03 |
| HU-28 | Como Cliente, quiero cancelar una reserva propia mientras esté pendiente, para liberar el turno si ya no la necesito. | Media | 3 | 4 | CU-CLI-04 |
| HU-30 | Como Operador, quiero registrar y cancelar reservas presenciales con adelanto, para atender a los clientes que reservan en boletería. *(PO 2026-12-28)* | Media | 3 | 4 | CU-OPE-07 |
| HU-31 | Como Operador, quiero confirmar la llegada del cliente de una reserva y cobrar el saldo, para habilitar su ingreso al ambiente. *(PO 2026-12-28)* | Alta | 3 | 4 | CU-OPE-08 |
| HU-32 | Como Operador, quiero que las reservas no confirmadas a los 30 minutos se liberen solas cuando el adelanto no supera el 50 %, para volver a vender ese horario. *(PO 2026-12-28)* | Media | 3 | 4 | CU-OPE-09 |

Las HU-29 a HU-32 las agregó el Product Owner el 2026-12-28 (respuestas a las preguntas abiertas P-01,
P-02 y P-05). Sus casos de uso (CU-ADM-08, CU-OPE-07 a 09) los detalla el Arquitecto en el issue.
