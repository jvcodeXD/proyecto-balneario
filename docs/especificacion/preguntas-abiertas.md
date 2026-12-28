# Preguntas abiertas

Puntos que la especificación no resuelve o deja ambiguos. **Solo el Product Owner los responde.**
Al responder uno, se anota la respuesta y la fecha, y se actualiza el archivo de la especificación que
corresponda.

## Pendientes

_(ninguna)_

## Respondidas

### P-01 — Confirmación y liberación de reservas
- **Pregunta:** la confirmación de una reserva por el Operador y la liberación automática a los 30 minutos
  están descritas en los procesos TO-BE, pero no tenían HU. ¿Se agregan?
- **Respuesta (2026-12-28):** sí. El Operador confirma la llegada del cliente y cobra el saldo. Si a los
  30 minutos del inicio no se confirmó, el sistema la libera, **solo si el adelanto pagado es como máximo el
  50 % del total**. Si está pagada completa (o más del 50 %), no se libera.
- **Cambios:** RN-27, RN-28 · RF-OPE-09, RF-OPE-10 · HU-31, HU-32.

### P-02 — Horario de atención
- **Pregunta:** ¿las ventas y reservas deben quedar dentro del horario de atención (04:00 a 19:00)?
- **Respuesta (2026-12-28):** sí, y el horario lo define el Administrador. El sistema no permite vender ni
  reservar fuera de él.
- **Cambios:** RN-37 · RF-ADM-11 · HU-29 · tabla `configuracion`.

### P-03 — Duración del turno
- **Pregunta:** ¿la duración es fija por tipo o la elige quien vende o reserva?
- **Respuesta (2026-12-28):** la tarifa es **por hora**: 2 horas cuestan el doble. Mínimo 1 hora. Como máximo
  no estaba definido: se deja **configurable por el Administrador, con 3 horas por defecto**.
- **Cambios:** RN-02, RN-03, RN-12, RN-38 · tabla `configuracion`.

### P-04 — Estados del ambiente
- **Pregunta:** ¿solo habilitado y deshabilitado, o también "en mantenimiento"?
- **Respuesta (2026-12-28):** también "en mantenimiento", aunque se use poco.
- **Cambios:** RN-06a · enumeración `EstadoAmbiente`.

### P-05 — Reserva presencial con adelanto
- **Pregunta:** ¿el Operador puede registrar reservas presenciales con adelanto?
- **Respuesta (2026-12-28):** sí. La cancelación sigue la regla del proceso actual (Figura 9 del documento):
  el adelanto se devuelve solo si se cancela antes del inicio del horario reservado.
- **Cambios:** RN-28a, RN-28b · RF-OPE-08 · HU-30 · uso de la columna `adelanto`.
