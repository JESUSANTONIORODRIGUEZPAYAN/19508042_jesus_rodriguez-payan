
-- Actividad 7: Registro de cambios y conciliación

-- Crear el esquema para las solicitudes de cambio
CREATE SCHEMA gobierno;

-- Quitar permisos generales
REVOKE ALL ON SCHEMA gobierno FROM PUBLIC;

-- Crear la tabla de solicitudes
CREATE TABLE gobierno.solicitudes_cambio (
    folio TEXT PRIMARY KEY,
    descripcion TEXT NOT NULL,
    solicitado_por TEXT NOT NULL,
    aprobado_por TEXT,
    ambiente TEXT NOT NULL CHECK (
        ambiente IN ('desarrollo', 'pruebas', 'produccion')
    ),
    fecha_aprobacion TIMESTAMPTZ,
    ventana_inicio TIMESTAMPTZ,
    ventana_fin TIMESTAMPTZ
);

-- Agregar descripción a la tabla
COMMENT ON TABLE gobierno.solicitudes_cambio IS
'Registro de solicitudes de cambio en la base comercial. Propietario: Comité de cambios. Custodio: DBA. Evidencia de POL-06.';

-- Registrar una solicitud aprobada
INSERT INTO gobierno.solicitudes_cambio VALUES
(
    'CAM-2026-014',
    'Agregar columna canal_alta a clientes',
    'Gerencia Comercial',
    'Comité de cambios',
    'produccion',
    now() - interval '1 day',
    now() - interval '5 minutes',
    now() + interval '1 hour'
);

-- Ejecutar el cambio autorizado
ALTER TABLE public.clientes
ADD COLUMN canal_alta VARCHAR(20);

-- Documentar el cambio realizado
COMMENT ON COLUMN public.clientes.canal_alta IS
'Canal por el que se registró el cliente. Cambio CAM-2026-014.';

-- Verificar que la solicitud esté dentro de su ventana
SELECT folio, aprobado_por,
       ventana_inicio <= now() AND now() <= ventana_fin AS dentro_de_ventana
FROM gobierno.solicitudes_cambio;



SELECT num,
       substr(linea, 1, 23) AS momento,
       substring(linea from 'user=([^ ]*)') AS usuario,
       regexp_replace(
           linea,
           '^.*(statement|sentencia):[[:space:]]*',
           '',
           'i'
       ) AS sentencia
FROM dba.bitacora
WHERE linea ~* '(statement|sentencia):'
ORDER BY num;

SELECT num, linea
FROM dba.bitacora
WHERE linea ILIKE '%DISABLE TRIGGER%'
   OR linea ILIKE '%ENABLE TRIGGER%'
   OR linea ILIKE '%GRANT%'
   OR linea ILIKE '%REVOKE%'
ORDER BY num;