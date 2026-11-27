# 04 — Catálogo mínimo de datos

## Objetivo

Identificar los principales conjuntos de datos de la empresa, conocer dónde se encuentran almacenados, quién es responsable de ellos y cuál es su finalidad.

## Inventario técnico de PostgreSQL

Se ejecutó `ANALYZE` y posteriormente una consulta para obtener información de las tablas existentes.

| Esquema | Tabla | Propietario técnico | Filas estimadas | Tamaño |
|---|---|---|---:|---|
| auditoria | cambios_clientes | postgres | 11 | 32 kB |
| public | clientes | postgres | 7 | 24 kB |

## Catálogo de datos

| ID | Conjunto de datos | Motor | Ubicación | Propietario | Custodio | Clasificación | Contiene datos personales | Finalidad | Conservación | Diccionario |
|---|---|---|---|---|---|---|---|---|---|---|
| CAT-01 | Clientes | PostgreSQL 17 | Servidor local / comercial / public.clientes | Gerencia Comercial | DBA | Confidencial | Sí | Registro y atención de clientes | Según política POL-03 | diccionario-clientes.csv |
| CAT-02 | Auditoría de clientes | PostgreSQL 17 | Servidor local / comercial / auditoria.cambios_clientes | Auditoría Interna | DBA | Confidencial | Sí | Registrar cambios realizados a los clientes | Según política POL-03 | 03-diccionario.md |
| CAT-03 | Registro de cambios | PostgreSQL 17 | Servidor local / comercial / gobierno.solicitudes_cambio | Comité de cambios | DBA | Interno | Puede contener datos personales | Registrar solicitudes y autorizaciones de cambios | Según política POL-03 | Por documentar en Actividad 7 |
| CAT-04 | Clientes (tienda) | MongoDB 7 | Servidor local / comercial / clientes | Gerencia Comercial | Administrador de MongoDB | Confidencial | Sí | Almacenar información de clientes en MongoDB | Según política POL-03 | Diccionario pendiente |
| CAT-05 | Perfilado | MongoDB 7 | Servidor local / comercial / system.profile | Seguridad de TI | Administrador de MongoDB | Confidencial | Sí | Registrar operaciones realizadas en MongoDB | Según política POL-03 | E6-mongodb |

## Preguntas

1. ¿Por qué CAT-02 y CAT-05 contienen datos personales aunque su propósito sea la auditoría?

Porque pueden guardar información relacionada con los clientes, como identificadores, RFC, correos y operaciones realizadas sobre sus datos. Aunque su finalidad sea revisar cambios, también deben protegerse.

2. ¿Qué pasa si CAT-01 y CAT-04 tienen propietarios distintos y el RFC de un cliente difiere entre ambos motores?

Puede existir confusión sobre cuál RFC es el correcto y quién debe autorizar su corrección. Por eso debe existir un responsable definido y un procedimiento para revisar las diferencias entre los motores.

3. ¿Qué información del catálogo cambia con más frecuencia y quién debe actualizarla?

La cantidad de registros, el tamaño de las tablas, las ubicaciones y los responsables pueden cambiar. El DBA debe actualizar la información técnica y los propietarios deben comunicar los cambios relacionados con el uso y la responsabilidad de los datos.

