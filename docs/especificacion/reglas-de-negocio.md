# Reglas de negocio

Cada regla tiene un código `RN-NN` para citarla en issues, pruebas y PRs. La columna **Origen** indica
dónde está en el Proyecto de Grado; **PO 2026-12-28** indica que la definió el Product Owner al responder
las preguntas abiertas (y debe llevarse al documento). Todas se implementan en el **servicio** del módulo indicado.

## Ambientes y tarifas — módulo `ambientes`

| Código | Regla | Origen |
|---|---|---|
| RN-01 | Los tipos de ambiente son un conjunto fijo: **Sauna Mixto, Sauna, Individual, Familiar, Colorado**. | Tabla 1 · 4.2 |
| RN-02 | Tarifas iniciales (el Administrador puede cambiarlas):<br>Sauna Mixto: niños 3 Bs y adultos 5 Bs, por persona (entrada, sin horario) · Sauna: 10 Bs por hora · Individual: 4 Bs por persona y por hora · Familiar: 15 Bs por hora · Colorado: 20 Bs por hora. | Tabla 1 · PO 2026-12-28 |
| RN-03 | Modalidad de cobro:<br>Sauna Mixto: tarifa × personas (niños y adultos por separado).<br>Individual: tarifa × personas × horas.<br>Sauna, Familiar y Colorado: tarifa fija **por hora** × horas. | Tabla 1 · PO 2026-12-28 |
| RN-04 | Un ambiente Individual admite **como máximo 5 personas**. | Tabla 1 |
| RN-05 | Cantidad inicial de ambientes: 1 Sauna Mixto, 10 Sauna, 8 Individual, 8 Familiar, 1 Colorado (datos del seed). | Tabla 1 |
| RN-06 | El nombre de un ambiente es único. Un ambiente se deshabilita (queda no disponible) pero no se elimina. | CU-ADM-01 |
| RN-06a | Estados de un ambiente: **Habilitado** (se vende y reserva), **En mantenimiento** (visible pero no se vende ni se reserva, por tiempo indefinido hasta que el Administrador lo cambie) y **Deshabilitado** (fuera de servicio). Para un cierre con fecha y hora conocidas se usa un evento especial. | CU-ADM-01 · PO 2026-12-28 |
| RN-07 | Los ambientes de un mismo tipo comparten la misma tarifa. Una tarifa no puede ser negativa ni nula; si lo es, se conserva la anterior. | 4.2 · CU-ADM-02 |

## Eventos especiales — módulo `eventos`

| Código | Regla | Origen |
|---|---|---|
| RN-08 | Un evento especial (feriado, cierre, mantenimiento) es **diario** o de **fecha única**, tiene hora de inicio y fin, y afecta a uno o más ambientes. | RF-ADM-03 · 4.2 |
| RN-09 | Durante un evento activo, sus ambientes **no están disponibles** para venta ni reserva. | RF-ADM-03 · CU-OPE-03 E1 |

## Ventas y asignación — módulo `ventas`

| Código | Regla | Origen |
|---|---|---|
| RN-10 | El monto **siempre lo calcula el servidor** (`calcularMonto()`) con la tarifa vigente del ambiente; nunca se acepta del cliente. | 4.1 · Tabla 11 |
| RN-11 | **Sauna Mixto:** se vende por cantidad de niños y de adultos; no tiene horario, no valida disponibilidad, no genera turno y no se reserva. Cantidades cero o negativas se rechazan. | CU-OPE-02 · 3.4 |
| RN-12 | **Ambientes reservables** (Sauna, Individual, Familiar, Colorado): toda venta o reserva tiene ambiente, hora de inicio y duración en **horas enteras**: mínimo 1 hora, máximo la duración máxima configurada (por defecto 3 horas). La hora de fin = inicio + duración. | RF-OPE-03 · PO 2026-12-28 |
| RN-13 | **Sin solapamientos:** un ambiente reservable no puede tener dos asignaciones activas cuyos horarios se crucen, ni una asignación que se cruce con un evento especial. `validarSolapamiento()` consulta ventas, reservas no canceladas y eventos. | RNF-04 · CU-OPE-03 |
| RN-14 | Si hay solapamiento, se rechaza y se **sugiere el horario libre más cercano del mismo día con la misma duración**, dentro del horario de atención. | CU-OPE-03 E1 |
| RN-15 | **Control de concurrencia:** el horario se revalida al guardar, con bloqueo por ambiente, para que dos Operadores no vendan el mismo horario a la vez. | 3.2 · Tabla 11 |
| RN-16 | Los datos del cliente (nombre, celular) se registran en la venta cuando corresponde; los clientes de boletería no tienen cuenta. | RF-OPE-04 · 4.2 |
| RN-17 | Cada venta genera un **recibo en PDF** en formato de impresora térmica, reimprimible desde el historial. | CU-OPE-04 · Tabla 11 |

## Turnos y supervisión — módulo `ventas`

| Código | Regla | Origen |
|---|---|---|
| RN-18 | Una venta o reserva confirmada origina **como máximo un turno**. El turno es el estado de la venta: `PENDIENTE` → `EN USO` → `FINALIZADA`. | 3.4 · 4.2 |
| RN-19 | **Ingreso:** solo sobre una venta o una reserva **ya confirmada por el Operador** (RN-27), en estado `PENDIENTE`; registra la hora real de ingreso. | CU-TOC-02 · Tabla 11 |
| RN-20 | **Salida:** solo sobre un turno `EN USO`; registra la hora real de salida y libera el ambiente. | CU-TOC-03 · Figura 30 |
| RN-21 | La vista del Tocador muestra los turnos de la hora anterior y la siguiente, ordenados por tiempo restante, con color: **crítico ≤ 10 min, próximo ≤ 20 min, normal el resto**; se puede filtrar por tipo y se actualiza cada **60 s**. | RF-TOC-01 a 06 · RNF-05 · Tabla 11 |

## Reservas en línea — módulo `reservas`

| Código | Regla | Origen |
|---|---|---|
| RN-22 | Solo un Cliente autenticado reserva, y solo ambientes reservables (nunca el Sauna Mixto). | RF-CLI-02, 03 |
| RN-23 | La reserva se crea con **al menos 2 horas de anticipación**, indicando la cantidad de personas, y pasa por `validarSolapamiento()` y `calcularMonto()`. | RF-CLI-03 · Tabla 13 |
| RN-24 | La reserva en línea **no exige adelanto** (adelanto 0); queda **pendiente** hasta que se confirma el día correspondiente. | 3.2 |
| RN-25 | Al consultar disponibilidad, el Cliente ve solo los **horarios ocupados**, nunca datos de otros clientes. | 3.2 · Tabla 13 |
| RN-26 | El Cliente solo ve y cancela **sus propias** reservas, y solo cancela mientras están **pendientes**. La cancelación no implica devolución. | RF-CLI-04, 05 · 3.2 |
| RN-27 | **Confirmación:** cuando el cliente llega, el Operador ubica la reserva, cobra el **saldo** (total − adelanto; nada si ya pagó todo) y la confirma. Solo una reserva confirmada puede tener ingreso. Vale para reservas en línea y presenciales. | 3.2 (Figura 16) · 3.1 (Figura 10) · PO 2026-12-28 |
| RN-28 | **Tiempo de gracia:** 30 minutos después del inicio del horario reservado, si la reserva no fue confirmada **y el adelanto pagado es como máximo el 50 % del total**, el sistema la libera automáticamente y el horario vuelve a estar disponible. Si se pagó más del 50 %, no se libera. | 3.2 · PO 2026-12-28 |
| RN-28a | **Reserva presencial:** el Operador registra una reserva para un cliente de boletería (nombre, celular), con un **adelanto** entre 0 y el monto total. Pasa por `validarSolapamiento()` y `calcularMonto()` igual que la reserva en línea. | 3.1 (Figura 8) · PO 2026-12-28 |
| RN-28b | **Cancelación de reserva presencial:** la hace el Operador. El adelanto se devuelve solo si se cancela **antes** de que empiece el horario reservado; después, no se devuelve. | 3.1 (Figura 9) |

## Cuentas y seguridad — módulo `usuarios`

| Código | Regla | Origen |
|---|---|---|
| RN-29 | Roles: **Administrador, Operador, Tocador, Cliente**. Cada endpoint verifica el rol; los demás roles reciben 403 y sin sesión, 401. | RNF-03 |
| RN-30 | El nombre de usuario es único. Las contraseñas se almacenan cifradas. | CU-ADM-04 · RNF-01 |
| RN-31 | Solo el Administrador crea cuentas, incluidas las de Cliente; no hay registro público. | RF-ADM-05 |
| RN-32 | Una cuenta dada de baja (eliminación lógica) no puede iniciar sesión, y su historial se conserva. | CU-ADM-04 A2 |
| RN-33 | La sesión dura como máximo **2 horas**. | RNF-02 |

## Reportes — módulo `reportes`

| Código | Regla | Origen |
|---|---|---|
| RN-34 | Los reportes se filtran por rango de fechas. Si no hay datos en el rango, se informa y no se genera el PDF. | CU-ADM-06 E1 |
| RN-35 | El Operador solo ve el historial y los reportes de **sus propias** ventas. El Administrador ve los de todos. | RF-OPE-06, 07 · RF-ADM-06 |

## Transversales

| Código | Regla | Origen |
|---|---|---|
| RN-36 | Eliminación **lógica** en todas las tablas: nada se borra físicamente. | RNF-11 |
| RN-37 | **Horario de atención configurable:** el Administrador define la hora de apertura y de cierre (por defecto 04:00 a 19:00, zona horaria `America/La_Paz`). Ninguna venta ni reserva puede empezar antes de la apertura ni terminar después del cierre. | RNF-06 · PO 2026-12-28 |
| RN-38 | **Duración máxima configurable:** el Administrador define la duración máxima de una asignación en horas (por defecto 3). | PO 2026-12-28 |
