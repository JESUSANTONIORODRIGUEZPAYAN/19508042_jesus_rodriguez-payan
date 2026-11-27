# EXPEDIENTE - LAB-03: Políticas de gobierno y auditoría de datos

## 1. Objetivo

Establecer políticas y controles para mejorar el manejo, protección, conservación y auditoría de los datos en la base de datos comercial.

## 2. Alcance

El trabajo se realizó principalmente sobre PostgreSQL 17, utilizando la base de datos comercial. También se integraron evidencias de MongoDB provenientes del LAB-02.

Se revisaron aspectos de calidad de datos, responsables, diccionario, catálogo, conservación, conciliación de cambios y evidencias de auditoría.

## 3. Actividades realizadas

1. **Calidad de datos:** se revisaron registros de clientes para identificar datos incorrectos o incompletos.
2. **Responsables:** se documentaron los responsables y custodios de los datos.
3. **Diccionario:** se documentaron columnas de la tabla clientes.
4. **Catálogo:** se registraron los elementos de datos y sistemas considerados.
5. **Conservación:** se propusieron periodos de retención para registros y evidencias.
6. **Conciliación:** se compararon cambios registrados con la bitácora disponible.
7. **Políticas:** se redactaron seis políticas de gobierno de datos.
8. **Evidencias:** se recopilaron archivos de configuración, privilegios, disparadores, auditoría y bitácoras de PostgreSQL y MongoDB.

## 4. Políticas documentadas

- POL-01: Acceso.
- POL-02: Respaldo.
- POL-03: Retención.
- POL-04: Restauración.
- POL-05: Datos sensibles.
- POL-06: Cambios en producción.

## 5. Evidencias

La carpeta evidencias contiene los documentos de las actividades, los resultados de las consultas y los archivos de auditoría.

Se incluyen evidencias E1 a E5 de PostgreSQL y E6 de MongoDB. Los archivos de MongoDB fueron copiados desde el LAB-02 y se comprobó su integridad mediante hashes SHA-256.

## 6. Scripts SQL

- 01-verificaciones-calidad.sql
- 02-comentarios-diccionario.sql
- 03-inventario-tablas.sql
- 04-registro-cambios.sql

## 7. Observaciones

La conciliación permitió identificar cambios que aparecen en la bitácora disponible y otros eventos históricos que no pudieron comprobarse con los registros actuales.

La configuración E1 representa el estado consultado al momento de generar la evidencia y no demuestra por sí sola que esos parámetros se mantuvieron durante todo el periodo.

Los periodos de conservación documentados son propuestas de trabajo y deben validarse con los responsables correspondientes y las obligaciones aplicables.



18. Preguntas de reflexión
1. ¿Por qué el gobierno de datos no es “burocracia” en el contexto del problema inicial de la unidad?

Porque ayuda a tener un mejor control de la información y saber quién puede modificarla, quién es responsable y cómo se pueden detectar cambios. No se trata solamente de hacer documentos, sino de evitar errores y problemas con los datos.

2. ¿Qué diferencia hay entre el propietario técnico de una tabla en PostgreSQL y el propietario del dato?

El propietario técnico es el usuario que tiene el control de la tabla dentro de PostgreSQL y puede realizar cambios sobre ella. El propietario del dato es el responsable de decidir cómo se utiliza la información y quién puede tener acceso a ella.

3. ¿Por qué una política sin evidencia no supera una auditoría?

Porque no basta con decir que existe una regla o que se está cumpliendo. También se necesita demostrarlo con registros, consultas, bitácoras o documentos que comprueben que realmente se llevó a cabo.

4. ¿Qué parte del expediente sería la más difícil de mantener actualizada? ¿Cómo lo resolverías?

Considero que la parte más difícil sería mantener actualizado el catálogo, los responsables y las evidencias de auditoría, porque los datos y permisos pueden cambiar. Lo resolvería haciendo revisiones periódicas y actualizando los documentos cada vez que se realice un cambio importante.

5. ¿Qué hallazgo de tu expediente tiene mayor impacto y por qué?

Considero que uno de los hallazgos más importantes es que algunos cambios históricos no pudieron comprobarse con la bitácora disponible. Esto es importante porque puede dificultar saber quién realizó un cambio y si fue autorizado, especialmente cuando se trata de modificaciones que afectan la auditoría.

6. ¿Por qué documentar una limitación es preferible a ocultarla ante una auditoría?

Porque permite mostrar lo que realmente se pudo comprobar y lo que todavía falta mejorar. Si se oculta una limitación, se puede dar una idea incorrecta de los controles que existen. Es mejor ser transparente y proponer cómo corregir el problema.

