# Actividad 7 — Registro de cambios y conciliación

## 1. Registro de solicitud

Se creó el esquema `gobierno` y la tabla `gobierno.solicitudes_cambio` para llevar un control de las modificaciones realizadas en la base de datos.

Se registró la solicitud `CAM-2026-014`, solicitada por Gerencia Comercial y aprobada por el Comité de cambios. La solicitud corresponde a agregar la columna `canal_alta` a la tabla `clientes`.

Al verificar la ventana de ejecución, PostgreSQL devolvió `true`, indicando que el cambio se encontraba dentro del periodo autorizado.

## 2. Tabla de conciliación

| Momento | Usuario | Sentencia | Folio que lo autoriza | ¿Autorizado? | Hallazgo |
|---|---|---|---|---|---|
| 03:29:03 | postgres | CREATE SCHEMA gobierno | Actividad 7 | Sí | Creación del esquema para controlar cambios |
| 03:29:05 | postgres | REVOKE ALL ON SCHEMA gobierno FROM PUBLIC | Actividad 7 | Sí | Se retiraron permisos generales |
| 03:29:09 | postgres | CREATE TABLE gobierno.solicitudes_cambio | Actividad 7 | Sí | Creación del registro de solicitudes |
| 03:29:19 | postgres | ALTER TABLE clientes ADD COLUMN canal_alta | CAM-2026-014 | Sí | Cambio registrado y aprobado |
| No disponible | No disponible | ALTER TABLE clientes DISABLE TRIGGER | No disponible | No verificable | No aparece en la bitácora actual |
| No disponible | No disponible | GRANT UPDATE ON clientes TO app_ventas | No disponible | No verificable | No aparece en la bitácora actual |

## 3. Preguntas

¿Qué cambios de la bitácora no tienen folio? Clasifícalos: ¿son de preparación del laboratorio o representan hallazgos?

Los cambios de preparación de la actividad, como crear el esquema y la tabla de solicitudes, no tienen un folio independiente, porque forman parte de la preparación del registro. En cambio, cualquier modificación de permisos o estructura en producción sin una solicitud aprobada debe investigarse. En la bitácora actual no aparecen los cambios anteriores del LAB-01, por lo que no se puede confirmar si tenían autorización.

La desactivación del disparador del LAB-01 (Actividad 14), ¿qué tan grave es como hallazgo? ¿Por qué? ¿Qué distingue la línea 163 de la 169?

Es un hallazgo de gravedad alta porque al desactivar el disparador se puede impedir que los cambios en los clientes queden registrados en la tabla de auditoría. La línea 163 corresponde a la acción realizada por `app_ventas`, mientras que la línea 169 corresponde a la acción realizada por `postgres`. Ambas deben investigarse porque muestran una desactivación del mecanismo de auditoría.

¿Qué limitación tiene esta conciliación si log_statement estuvo en none durante algún periodo?

No se pueden conocer todos los cambios realizados durante ese periodo porque PostgreSQL no registraba las sentencias correspondientes. Esto deja un hueco de evidencia y limita la auditoría.

¿Quién debería realizar la conciliación: el DBA que hizo los cambios u otra persona?

La conciliación debería realizarla Auditoría Interna o una persona independiente del DBA que ejecutó los cambios. Así se evita que una misma persona revise y apruebe sus propias modificaciones.

