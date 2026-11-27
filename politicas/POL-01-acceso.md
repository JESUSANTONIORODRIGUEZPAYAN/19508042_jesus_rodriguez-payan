# POL-01 — Acceso a los datos

Objetivo: Evitar que personas no autorizadas puedan consultar, modificar o eliminar información de la empresa.

Alcance: Aplica a las bases de datos PostgreSQL y MongoDB, incluyendo las tablas de clientes, registros de auditoría y bitácoras.

Regla: Todo usuario que necesite acceso debe realizar una solicitud indicando qué información necesita y para qué la utilizará. El propietario de los datos debe aprobar el acceso y el DBA será responsable de asignar los permisos correspondientes. Los permisos se revisarán cada tres meses para retirar aquellos que ya no sean necesarios.

Responsable: El propietario de los datos autoriza el acceso. El DBA se encarga de asignar y revisar los permisos.

Excepciones: En caso de una emergencia, Seguridad de TI puede autorizar un acceso temporal, dejando registrada la razón y el tiempo durante el cual estará disponible.

Evidencia: Registro de privilegios de PostgreSQL (`E2-privilegios.txt`), bitácora de PostgreSQL (`E5-bitacora-postgresql.log`) y registros de roles y privilegios de MongoDB del LAB-02. Actualmente no existe un formato único de solicitudes de acceso.

Revisión: Cada tres meses o cuando una persona cambie de puesto o deje de trabajar en la empresa.