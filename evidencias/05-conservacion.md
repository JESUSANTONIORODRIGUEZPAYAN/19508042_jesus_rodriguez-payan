# 05 — Criterio de conservación de bitácoras

## Objetivo

Establecer criterios para conservar las bitácoras y evidencias de PostgreSQL y MongoDB, evitando que se pierda información importante y protegiendo los datos personales.

## Tabla de conservación

| Registro | Ubicación actual | Riesgo de pérdida observado | Sensibilidad | Periodo propuesto | Justificación | Dónde se conserva | Quién puede leerlo | Acción al vencer |
|---|---|---|---|---|---|---|---|---|
| Accesos de PostgreSQL | Archivo del colector (`pg_current_logfile()`) | Rotación del archivo, reinstalación o recreación del servidor | Media | 6 meses | Permite revisar accesos y detectar actividades sospechosas | Repositorio protegido de evidencias | DBA y Seguridad de TI | Eliminar de forma segura después de verificar que no exista una investigación pendiente |
| Cambios de privilegios y estructura | Archivo del colector | Pérdida del archivo o eliminación de evidencias | Alta | 2 años | Permite investigar cambios de permisos y modificaciones importantes | Repositorio protegido con acceso restringido | DBA y Auditoría Interna | Revisar obligaciones pendientes y eliminar de forma segura |
| Modificaciones de datos (`log_statement = 'mod'`) | Archivo del colector | Rotación del archivo y pérdida de registros antiguos | Alta | 1 año | Permite investigar modificaciones realizadas en los datos | Repositorio protegido de evidencias | DBA y Auditoría Interna | Eliminar de forma segura después de revisar investigaciones pendientes |
| `auditoria.cambios_clientes` | Tabla en `comercial` | Eliminación accidental, cambios no autorizados o pérdida de la base | Contiene datos personales | 2 años | Permite conocer quién modificó información de los clientes | Base de datos y repositorio protegido | Auditoría Interna y DBA autorizado | Revisar obligaciones legales y eliminar o anonimizar según autorización |
| Bitácora de `mongod` | `systemLog.path` o salida estándar; `getLog` solo en memoria | Reinicio del servicio, rotación o pérdida de registros en memoria | Alta | 6 meses | Permite investigar errores y actividades del servidor | Repositorio protegido de evidencias | Administrador de MongoDB y Seguridad de TI | Eliminar de forma segura después de revisar incidentes pendientes |
| `system.profile` | Colección limitada de 1 MB | Se sobrescribe sola | Alta | 30 días | Permite revisar operaciones y detectar comportamientos anormales | Exportación protegida cuando sea necesaria | Administrador de MongoDB y Auditoría Interna | Eliminar exportaciones vencidas de forma segura |
| Instantáneas de privilegios (MongoDB) | `auditoria.instantaneas_privilegios` | Eliminación accidental o pérdida de la colección | Alta | 2 años | Permite comparar permisos y detectar cambios no autorizados | Repositorio protegido de evidencias | Administrador de MongoDB y Auditoría Interna | Eliminar de forma segura después de revisar investigaciones pendientes |

## Protección de las evidencias

Las bitácoras exportadas se conservarán en una ubicación protegida y con acceso limitado. Para comprobar que no hayan sido modificadas se calculará su hash SHA-256 al momento de exportarlas y se comparará cuando sea necesario.

También se debe evitar guardar información personal innecesaria y revisar si existen investigaciones pendientes antes de eliminar cualquier registro.

## Preguntas

1. ¿Por qué la bitácora de cambios de privilegios merece más tiempo de conservación que la de consultas rutinarias?

Porque los cambios de privilegios pueden permitir accesos no autorizados o dar permisos que afecten la seguridad de toda la base de datos. Por eso es importante conservar esa información durante más tiempo para poder investigar incidentes.

2. ¿Qué control de integridad aplicarás a las bitácoras exportadas?

Aplicaré un hash SHA-256 para comprobar que los archivos no hayan sido modificados después de su exportación.

3. ¿Qué diferencia hay entre conservar una bitácora y respaldar una base de datos?

Conservar una bitácora sirve para guardar evidencias de las actividades y cambios realizados. En cambio, respaldar una base de datos sirve para recuperar la información en caso de pérdida o daño.
