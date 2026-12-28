# Casos de uso

Fuente: Proyecto de Grado, Cap. III (3.3). La autenticación, común a los cuatro actores, no es un caso
de uso propio: está especificada en RNF-02.

## Resumen

| Código | Caso de uso | RF | Descripción |
|---|---|---|---|
| CU-ADM-01 | Gestionar ambientes | RF-ADM-01 | Crear, editar y deshabilitar ambientes, con tipo y precio. |
| CU-ADM-02 | Gestionar precios | RF-ADM-02 | Crear y editar las tarifas de cada tipo de ambiente. |
| CU-ADM-03 | Gestionar eventos especiales | RF-ADM-03 | Crear y editar eventos diarios o de fecha única asociados a uno o más ambientes. |
| CU-ADM-04 | Gestionar cuentas de personal | RF-ADM-04 | Crear, editar y deshabilitar cuentas de Operador y Tocador. |
| CU-ADM-05 | Gestionar cuentas de clientes | RF-ADM-05 | Crear las cuentas de clientes autorizados para reservas. |
| CU-ADM-06 | Consultar reportes administrativos | RF-ADM-06 a 09 | Ventas por Operador, ingresos por tipo de ambiente, ambientes más usados e ingresos por usuario. |
| CU-ADM-07 | Visualizar gráficos de uso y ventas | RF-ADM-10 | Gráficos de uso de ambientes y de ventas. |
| CU-ADM-08 | Configurar horario de atención | RF-ADM-11 | Definir apertura, cierre y duración máxima de una asignación. |
| CU-OPE-01 | Consultar disponibilidad | RF-OPE-01 | Disponibilidad por tipo antes de vender. |
| CU-OPE-02 | Vender Sauna Mixto | RF-OPE-02 | Venta directa, monto según niños y adultos. |
| CU-OPE-03 | Vender ambiente reservable | RF-OPE-03, 04 | Venta y asignación validando horario y datos del cliente. |
| CU-OPE-04 | Imprimir recibo | RF-OPE-05 | Recibo de la venta realizada. |
| CU-OPE-05 | Consultar historial de ventas propias | RF-OPE-06 | Historial de ventas del Operador. |
| CU-OPE-06 | Generar reporte de ventas propias | RF-OPE-07 | Reporte de ventas propias por rango de fechas. |
| CU-OPE-07 | Gestionar reserva presencial | RF-OPE-08 | Registrar una reserva con adelanto para un cliente de boletería, y cancelarla. |
| CU-OPE-08 | Confirmar reserva | RF-OPE-09 | Confirmar la llegada del cliente y cobrar el saldo. |
| CU-OPE-09 | Liberar reservas no confirmadas | RF-OPE-10 | El sistema libera las reservas sin confirmar a los 30 minutos, si el adelanto no supera el 50 %. |
| CU-TOC-01 | Visualizar ambientes en uso | RF-TOC-01 a 03 | Ambientes en uso por tiempo restante, con color y filtro por tipo. |
| CU-TOC-02 | Marcar ingreso de cliente | RF-TOC-04 | Ingreso del cliente a un ambiente asignado. |
| CU-TOC-03 | Marcar salida de cliente | RF-TOC-05 | Fin del turno, liberando el ambiente. |
| CU-CLI-01 | Consultar disponibilidad de reservas | RF-CLI-02 | Disponibilidad de ambientes reservables por fecha y horario. |
| CU-CLI-02 | Crear reserva | RF-CLI-03 | Reserva con al menos dos horas de anticipación, sin solapamientos. |
| CU-CLI-03 | Consultar historial de reservas | RF-CLI-04 | Historial y estado de las reservas propias. |
| CU-CLI-04 | Cancelar reserva | RF-CLI-05 | Cancelar una reserva propia pendiente. |

## Detalle de los casos de uso de prioridad Alta

Los casos de uso no detallados en el documento (CU-ADM-03, 05, 07, 08; CU-OPE-05 a 09; CU-CLI-01 a 04) se
especifican a partir de su RF, su HU y las [reglas de negocio](reglas-de-negocio.md). El Arquitecto
escribe sus criterios de aceptación en el issue.

### CU-ADM-01 Gestionar ambientes

- **Actor:** Administrador. **Precondición:** Administrador autenticado.
- **Flujo normal:**
  1. El Administrador selecciona "Ambientes".
  2. El sistema muestra el listado de ambientes registrados.
  3. El Administrador selecciona "Nuevo ambiente".
  4. El sistema muestra un formulario con tipo, nombre y precio asociado.
  5. El Administrador completa los datos y confirma.
  6. El sistema valida los datos y registra el ambiente.
- **Alternativos:**
  - A1. "Editar": formulario precargado; el sistema actualiza el registro.
  - A2. "Deshabilitar": el sistema marca el ambiente como no disponible sin eliminarlo (eliminación lógica).
- **Excepciones:** E1. Nombre ya registrado o tipo no definido → mensaje de error, no se registra.

### CU-ADM-02 Gestionar precios

- **Actor:** Administrador. **Precondición:** Administrador autenticado; existen ambientes registrados.
- **Flujo normal:**
  1. El Administrador selecciona "Precios".
  2. El sistema muestra las tarifas vigentes por tipo de ambiente.
  3. El Administrador selecciona el tipo a modificar.
  4. El sistema muestra el formulario con el precio actual.
  5. El Administrador ingresa el nuevo precio y confirma.
  6. El sistema valida y actualiza la tarifa.
- **Excepciones:** E1. Precio negativo o nulo → mensaje de error, se conserva la tarifa anterior.

### CU-ADM-04 Gestionar cuentas de personal

- **Actor:** Administrador. **Precondición:** Administrador autenticado.
- **Flujo normal:**
  1. El Administrador selecciona "Usuarios".
  2. El sistema muestra el listado de cuentas.
  3. El Administrador selecciona "Nuevo usuario".
  4. El sistema muestra un formulario con nombre, rol (Operador o Tocador) y credenciales.
  5. El Administrador completa los datos y confirma.
  6. El sistema valida y crea la cuenta, cifrando la contraseña.
- **Alternativos:**
  - A1. "Editar": formulario precargado; el sistema actualiza la cuenta.
  - A2. "Eliminar": baja por eliminación lógica; la cuenta ya no puede iniciar sesión y su historial se conserva.
- **Excepciones:** E1. Nombre de usuario existente → mensaje de error, no se crea la cuenta.

### CU-ADM-06 Consultar reportes administrativos

- **Actor:** Administrador. **Precondición:** Administrador autenticado; existen ventas en el rango.
- **Flujo normal:**
  1. El Administrador selecciona "Reportes".
  2. El sistema muestra los tipos de reporte.
  3. El Administrador elige un tipo y un rango de fechas.
  4. El sistema muestra la información en pantalla.
  5. El Administrador selecciona "Descargar PDF".
  6. El sistema genera y descarga el archivo.
- **Excepciones:** E1. Sin datos en el rango → mensaje indicándolo, sin generar PDF.

### CU-OPE-01 Consultar disponibilidad

- **Actor:** Operador. **Precondición:** Operador autenticado.
- **Flujo normal:**
  1. El Operador selecciona el tipo de ambiente que pide el cliente.
  2. El sistema consulta los ambientes de ese tipo y su estado en tiempo real.
  3. El sistema muestra los disponibles y los ocupados, con el horario libre en los reservables.
- **Excepciones:** E1. Si el horario pedido ya está ocupado, se indica al intentar registrar la venta y
  se sugiere el horario libre más cercano del mismo día (ver CU-OPE-03).

### CU-OPE-02 Vender Sauna Mixto

- **Actor:** Operador. **Precondición:** Operador autenticado.
- **Flujo normal:**
  1. El Operador selecciona "Venta Sauna Mixto".
  2. El sistema solicita la cantidad de niños y de adultos.
  3. El Operador ingresa las cantidades.
  4. El sistema calcula el monto.
  5. El Operador confirma el cobro.
  6. El sistema registra la venta.
- **Excepciones:** E1. Cantidades cero o negativas → mensaje de error, no se calcula el monto.

### CU-OPE-03 Vender ambiente reservable

- **Actor:** Operador. **Precondición:** Operador autenticado; existe al menos un ambiente del tipo pedido.
- **Flujo normal:**
  1. El Operador selecciona el tipo de ambiente y el horario que pide el cliente.
  2. El sistema valida la disponibilidad para ese horario.
  3. El sistema calcula el monto con la tarifa vigente.
  4. El Operador registra los datos del cliente (nombre, celular).
  5. El Operador confirma el cobro.
  6. El sistema registra la venta y asigna el ambiente.
- **Excepciones:** E1. Horario solapado con una asignación existente o con un evento especial → se rechaza
  y se muestra el horario libre más cercano del mismo día con la misma duración.

### CU-OPE-04 Imprimir recibo

- **Actor:** Operador. **Precondición:** Operador autenticado; la venta se registró.
- **Flujo normal:**
  1. Tras confirmar una venta, el sistema ofrece imprimir.
  2. El Operador selecciona "Imprimir recibo".
  3. El sistema genera el recibo en PDF con los datos de la venta y muestra una vista previa.
  4. El Operador lo envía a la impresora del punto de venta.
- **Alternativos:** A1. Reimprimir un recibo desde el historial de ventas propias.
- **Excepciones:** E1. Si la impresión falla, se reenvía desde la vista previa o se reimprime desde el historial.

### CU-TOC-01 Visualizar ambientes en uso

- **Actor:** Tocador. **Precondición:** Tocador autenticado; existen turnos activos.
- **Flujo normal:**
  1. El Tocador abre la vista de supervisión.
  2. El sistema muestra los ambientes en uso, ordenados por tiempo restante, con color por urgencia.
  3. El sistema actualiza la vista cada 60 segundos (RNF-05).
  4. El Tocador puede filtrar por tipo de ambiente.
- **Excepciones:** E1. Sin ambientes en uso → vista vacía con un mensaje.

### CU-TOC-02 Marcar ingreso de cliente

- **Actor:** Tocador. **Precondición:** Tocador autenticado; el ambiente tiene una venta o reserva confirmada.
- **Flujo normal:**
  1. El Tocador selecciona el ambiente.
  2. El sistema muestra los datos de la asignación (cliente, horario).
  3. El Tocador confirma el ingreso.
  4. El sistema registra la hora de ingreso y empieza el conteo del tiempo restante.
- **Excepciones:** E1. El ambiente no tiene una asignación vigente → no se permite marcar el ingreso.

### CU-TOC-03 Marcar salida de cliente

- **Actor:** Tocador. **Precondición:** Tocador autenticado; el ambiente está en uso.
- **Flujo normal:**
  1. El Tocador selecciona el ambiente.
  2. El sistema muestra los datos del turno en curso.
  3. El Tocador confirma la salida.
  4. El sistema registra la hora de salida y libera el ambiente.
- **Excepciones:** E1. El ambiente ya fue liberado → mensaje de que no hay un turno activo.
