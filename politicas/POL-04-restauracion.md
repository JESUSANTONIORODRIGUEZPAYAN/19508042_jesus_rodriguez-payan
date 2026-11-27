# POL-04 — Restauración de la información

Objetivo: Evitar que una restauración provoque pérdida de información, modificaciones incorrectas o interrupciones innecesarias del servicio.

Alcance: Aplica a las bases de datos PostgreSQL y MongoDB, incluyendo información de clientes, registros de auditoría y respaldos almacenados.

Regla: Toda restauración deberá contar con la autorización del propietario de los datos y la aprobación de Seguridad de TI. El DBA será responsable de ejecutarla y comprobar que la información recuperada esté completa y funcione correctamente. Antes de restaurar, se deberá identificar el respaldo que se utilizará y el motivo de la recuperación. El procedimiento técnico se definirá en la Unidad V.

Responsable: El propietario de los datos autoriza la recuperación. Seguridad de TI aprueba la operación y el DBA realiza y verifica la restauración.

Excepciones: En una emergencia que ponga en riesgo la continuidad del servicio, Seguridad de TI podrá autorizar una restauración inmediata. El motivo y las acciones realizadas deberán documentarse después.

Evidencia: Actualmente no existe evidencia de una restauración probada en los LAB-01 a LAB-03. Se deberán conservar la autorización, la identificación del respaldo utilizado y el resultado de la verificación.

Revisión: Cada seis meses y después de cada restauración realizada.