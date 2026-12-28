# Interfaces de usuario

Fuente: Proyecto de Grado, Cap. IV (4.4) y procesos TO-BE (3.2). Todas las pantallas usan el mismo sistema
de diseño (Vue 3 + Vuetify), son responsivas para escritorio y tablet (RNF-07) y muestran confirmación o
error ante cada acción (RNF-08).

## Navegación

Inicio de sesión común → el sistema lleva a cada usuario al panel de su rol. Cada rol solo ve las opciones
de su menú.

```
Inicio de sesión
├── Panel Administrador → Ambientes · Precios · Eventos · Usuarios · Configuración · Reportes · Gráficos
├── Panel Operador      → Nueva venta → Recibo · Reservas (presenciales, confirmar llegada) · Historial de ventas · Mis reportes
├── Panel Tocador       → Ambientes en uso
└── Panel Cliente       → Disponibilidad → Nueva reserva · Mis reservas
```

## Pantallas principales

### Administrador — Gestión de ambientes (CU-ADM-01)
Listado de ambientes con tipo, nombre, tarifa y estado; acciones "Nuevo ambiente", "Editar" y "Deshabilitar".
El mismo patrón (listado + formulario) se usa en Precios, Eventos y Usuarios.

### Operador — Venta y asignación (CU-OPE-01 a 04)
- **Sauna Mixto:** cantidad de niños y adultos, monto calculado, confirmar cobro.
- **Ambientes reservables:** una **grilla de disponibilidad** por ambiente y horario (equivale en pantalla
  a la hoja física que usaba la boletería), actualizada en tiempo real y visible a la vez para todos los
  Operadores. El Operador elige un horario libre en la grilla, registra los datos del cliente y confirma;
  al guardar, el sistema revalida el horario.
- Tras confirmar, opción de imprimir el recibo con vista previa.
- La duración se elige en horas enteras (de 1 a la duración máxima) y solo se ofrecen horarios dentro del
  horario de atención.
- **Reservas:** registrar una reserva presencial con adelanto; buscar las reservas del día, confirmar la
  llegada del cliente y cobrar el saldo; cancelar reservas presenciales.

### Administrador — Configuración (CU-ADM-08)
Hora de apertura, hora de cierre y duración máxima de una asignación.

### Tocador — Supervisión de ambientes en uso (CU-TOC-01 a 03)
Tarjetas o filas de los ambientes en uso, ordenadas por tiempo restante, con color por urgencia
(crítico ≤ 10 min, próximo ≤ 20 min, normal), filtro por tipo y botones "Marcar ingreso" y "Marcar salida".
Pensada para tablet durante la ronda. Se actualiza sola cada 60 segundos.

### Cliente — Reservas en línea (CU-CLI-01 a 04)
Elige ambiente y fecha, ve los horarios ocupados (sin datos de otros clientes) y crea la reserva sobre un
horario libre. En "Mis reservas" ve el historial con su estado y puede cancelar las pendientes.

## Escenarios críticos (diagramas de secuencia)

- **Venta de un ambiente reservable** (Figura 29): Operador → Interfaz → API → Servicio
  (`validarSolapamiento()`, `calcularMonto()`) → BD.
- **Registro de salida** (Figura 30): Tocador → Interfaz → API (cambio de estado a `FINALIZADA`) → Servicio
  (verifica que haya un turno en curso) → BD.

## Prototipos

Los prototipos de Figma de las cuatro pantallas principales (Figuras 24 a 27 del documento) se agregan a
esta carpeta cuando estén exportados.
