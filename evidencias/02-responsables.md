# 02 — Propietarios, custodios y usuarios

## Objetivo

Identificar quién es responsable de los datos, quién se encarga de administrarlos y qué usuarios pueden tener acceso a ellos. Esto ayuda a mantener un mejor control y evitar que la información quede sin un responsable.

## Matriz de responsables

| Conjunto de datos | Propietario | Custodio | Usuarios autorizados | Quién aprueba accesos | Quién aprueba correcciones |
|---|---|---|---|---|---|
| `comercial.public.clientes` (PostgreSQL) | Gerencia Comercial | DBA | Personal de ventas y aplicación autorizada | Gerencia Comercial | Gerencia Comercial |
| `auditoria.cambios_clientes` (PostgreSQL) | Auditoría Interna | DBA | Auditoría Interna y personal autorizado de seguridad | Responsable de Auditoría | Gerencia Comercial, con validación de Auditoría |
| Bitácora de PostgreSQL | Seguridad de TI | DBA | DBA y Auditoría Interna | Responsable de Seguridad de TI | No se modifican los registros; cualquier aclaración se documenta por separado |
| `comercial.clientes` (MongoDB) | Gerencia Comercial | Administrador de MongoDB | Aplicación de ventas y usuarios autorizados | Gerencia Comercial | Gerencia Comercial |
| `comercial.system.profile` (MongoDB) | Seguridad de TI | Administrador de MongoDB | DBA y personal autorizado de auditoría | Responsable de Seguridad de TI | No se corrigen los registros; se documentan las observaciones |

## Análisis

El propietario de los datos es quien decide cómo se utiliza la información y quién puede autorizar cambios. El custodio se encarga de mantener la base de datos funcionando y protegida. Los usuarios autorizados solamente deben consultar o modificar la información de acuerdo con sus permisos.

También es importante que las bitácoras estén protegidas porque pueden contener información sensible, consultas realizadas y otros datos que no deben estar disponibles para cualquier usuario.

## Preguntas

1. ¿Por qué el propietario de `auditoria.cambios_clientes` no debería ser el mismo que opera `clientes`?
Porque debe existir una separación de responsabilidades. Si la misma persona opera los datos y controla su auditoría, podría modificar información y también alterar las evidencias de esos cambios. Por eso es mejor que Auditoría Interna sea responsable de revisar esos registros.

2. ¿Quién debería poder leer las bitácoras y la vista `dba.bitacora`? Relaciónalo con lo observado en el LAB-01 (secretos en la bitácora).

Solamente el DBA y el personal autorizado de Auditoría Interna o Seguridad de TI deberían poder consultarlas. En el LAB-01 observamos que las bitácoras podían registrar información sensible, como contraseñas escritas en algunas instrucciones. Por eso no deben estar disponibles para todos los usuarios.

3. ¿Qué ocurre con la responsabilidad sobre un dato cuando nadie la tiene asignada? Relaciónalo con el problema inicial de la unidad.

Cuando nadie es responsable de un dato, pueden ocurrir errores, modificaciones sin autorización y problemas para saber quién debe corregir la información. Esto provoca falta de control y dificulta las auditorías. Por eso cada conjunto de datos debe tener un propietario y un custodio asignados.

