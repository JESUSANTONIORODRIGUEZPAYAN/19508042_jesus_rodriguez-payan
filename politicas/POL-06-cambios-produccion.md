# POL-06 — Cambios en producción

Objetivo: Evitar que los cambios realizados en producción provoquen errores, pérdida de información o interrupciones en el funcionamiento de los sistemas.

Alcance: Aplica a las bases de datos PostgreSQL y MongoDB y a los sistemas que utilizan información comercial. Para esta práctica se consideran tres ambientes: desarrollo, donde se preparan los cambios; pruebas, donde se verifica que funcionen correctamente; y producción, donde se realizan las operaciones reales.

Regla: Antes de realizar un cambio en producción, deberá existir una solicitud que describa el cambio, su motivo y el responsable, además de contar con la aprobación del Comité de cambios. Durante su aplicación, el DBA deberá realizar únicamente las modificaciones autorizadas y registrar cualquier problema. Después del cambio, deberá comprobar que el sistema funcione correctamente y registrar el resultado. Los cambios deberán conciliarse mensualmente con la bitácora de PostgreSQL.

Responsable: El Comité de cambios aprueba las modificaciones. El DBA las ejecuta y verifica. El propietario de los datos revisa que el cambio no afecte la información comercial.

Excepciones: En una emergencia que afecte el funcionamiento del sistema, Seguridad de TI podrá autorizar un cambio urgente. La solicitud, el motivo y las acciones realizadas deberán documentarse después de atender la emergencia.

Evidencia: Bitácora de PostgreSQL `evidencias/E5-bitacora-postgresql.log`, registros de cambios y privilegios del LAB-01 y catálogo `evidencias/04-catalogo.md`. Actualmente no existe un registro formal de solicitudes de cambio; se creará la tabla `gobierno.solicitudes_cambio` en la Actividad 7.

Revisión: Cada tres meses y después de cada cambio importante o incidente relacionado con producción.

