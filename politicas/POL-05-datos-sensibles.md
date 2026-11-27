# POL-05 — Uso de datos sensibles

Objetivo: Proteger los datos personales de los clientes y evitar consultas, modificaciones o divulgaciones sin autorización.

Alcance: Aplica a los datos personales almacenados en PostgreSQL y MongoDB, como nombres, correos, teléfonos, RFC, edad, ciudad y código postal. También aplica a las bitácoras que puedan contener información de estos datos.

Regla: Solamente el personal autorizado podrá consultar datos personales cuando exista una necesidad relacionada con sus actividades. Cada consulta o modificación deberá tener una justificación de trabajo y, cuando corresponda, quedar registrada en la bitácora de auditoría. Los registros de auditoría deberán conservarse durante los plazos establecidos en POL-03 para permitir la investigación de incidentes.

Responsable: Gerencia Comercial autoriza el uso de los datos de clientes. Seguridad de TI supervisa su protección y el DBA administra los permisos y registros de auditoría.

Excepciones: Auditoría Interna podrá consultar información adicional cuando exista una investigación autorizada. Cualquier acceso extraordinario deberá documentar su motivo y autorización.

Evidencia: Diccionario de datos `evidencias/03-diccionario.md`, comentarios de las columnas de `public.clientes`, registros de `auditoria.cambios_clientes` y bitácora `evidencias/E5-bitacora-postgresql.log`. En MongoDB se cuenta con la evidencia de `system.profile` del LAB-02. Actualmente no existe un registro único que documente la justificación de cada consulta.

Revisión: Cada seis meses o cuando se incorporen nuevos datos personales o cambien los permisos de acceso.