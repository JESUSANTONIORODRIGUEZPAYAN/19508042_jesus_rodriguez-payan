-- LAB-03
-- Actividad 3: Diccionario de datos operativo

-- Comentario de la tabla
COMMENT ON TABLE clientes IS
'Clientes de Comercializadora Norte. Propietario: Gerencia Comercial. Custodio: DBA. Clasificación: confidencial (contiene datos personales).';

-- Comentarios de las columnas
COMMENT ON COLUMN clientes.id IS
'Identificador interno del cliente. Generado por el sistema.';

COMMENT ON COLUMN clientes.nombre IS
'Nombre completo. Dato personal identificador directo.';

COMMENT ON COLUMN clientes.correo IS
'Correo de contacto. Dato personal. Uso: notificaciones al cliente.';

COMMENT ON COLUMN clientes.rfc IS
'RFC del cliente. Dato personal. Uso: facturación. Cambios auditados en auditoria.cambios_clientes.';

COMMENT ON COLUMN clientes.edad IS
'Edad en años cumplidos. Dato personal. Uso: analítica agregada.';

COMMENT ON COLUMN clientes.telefono IS
'Número telefónico de contacto. Dato personal. Uso: comunicación con el cliente.';

COMMENT ON COLUMN clientes.ciudad IS
'Ciudad de residencia del cliente. Dato personal. Uso: organización de clientes por ubicación.';

COMMENT ON COLUMN clientes.codigo_postal IS
'Código postal del domicilio del cliente. Dato personal. Uso: identificación de zona geográfica.';

COMMENT ON COLUMN clientes.fecha_alta IS
'Fecha en que se registró el cliente en el sistema. Uso: control de altas y antigüedad.';

COMMENT ON COLUMN clientes.segmento IS
'Clasificación comercial del cliente. Uso: organización y análisis de clientes.';

