# POL-02 — Respaldo de la información

Objetivo: Evitar la pérdida de información por fallas del equipo, errores humanos o problemas en las bases de datos.

Alcance: Aplica a las bases de datos PostgreSQL y MongoDB, incluyendo los datos de clientes, registros de auditoría, configuraciones y registros importantes del sistema.

Regla: Se deberá realizar un respaldo completo de las bases de datos al menos una vez por semana y respaldos adicionales cuando existan cambios importantes. El DBA será responsable de verificar que los respaldos se hayan generado correctamente y que puedan utilizarse para recuperar la información. El procedimiento técnico se definirá en la Unidad V.

Responsable: El DBA realiza y verifica los respaldos. Seguridad de TI supervisa que se cumpla esta política.

Excepciones: Si no es posible realizar un respaldo por una falla técnica, el DBA deberá informar a Seguridad de TI y registrar el motivo para programarlo nuevamente.

Evidencia: Actualmente no existe una evidencia de respaldos periódicos verificados en los LAB-01 a LAB-03. Se deberán conservar los registros de cada respaldo y sus verificaciones cuando se implemente esta política.

Revisión: Cada seis meses o después de una falla que afecte los respaldos.