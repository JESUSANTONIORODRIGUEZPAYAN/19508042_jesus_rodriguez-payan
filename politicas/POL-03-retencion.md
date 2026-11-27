# POL-03 — Retención de datos y bitácoras

Objetivo: Evitar que la información se conserve por tiempo indefinido o que se elimine antes de que termine su periodo necesario para auditorías e investigaciones.

Alcance: Aplica a los datos de clientes, registros de auditoría de PostgreSQL, bitácoras del servidor y registros de MongoDB.

Regla: Los datos de clientes se conservarán mientras exista una necesidad comercial o una obligación aplicable. Las bitácoras de acceso y operación se conservarán durante seis meses, los registros de modificaciones y cambios de privilegios durante dos años, y los registros de `system.profile` durante 30 días. Al vencer el plazo, el responsable deberá revisar que no existan investigaciones o necesidades pendientes antes de autorizar su eliminación segura o anonimización. Los periodos son criterios internos propuestos y deberán validarse con el área legal.

Responsable: El propietario de los datos decide su conservación. Seguridad de TI y el DBA controlan los periodos de las bitácoras y ejecutan su disposición autorizada.

Excepciones: Si existe una investigación, auditoría o solicitud legal pendiente, la información deberá conservarse hasta que el responsable autorice su liberación.

Evidencia: Matriz de conservación `evidencias/05-conservacion.md`, registros de auditoría `auditoria.cambios_clientes`, bitácora `dba.bitacora` y evidencia de MongoDB del LAB-02. Actualmente no existe un registro formal de eliminación de información vencida.

Revisión: Cada seis meses o cuando cambien las necesidades del negocio o las obligaciones legales.