# Actividad 9 — Comparar los tres escenarios

## Objetivo

Comparar la evidencia que ofrecen PostgreSQL, MongoDB Community y MongoDB Enterprise/Atlas para identificar qué eventos se pueden registrar y cuáles son las limitaciones de cada mecanismo.

## Comparación de los tres escenarios

| Evento auditable | PostgreSQL (bitácora + disparador) | MongoDB Community (perfilador + bitácora) | MongoDB Enterprise/Atlas (auditoría nativa) |
|---|---|---|---|
| Acceso exitoso | **Sí.** Se registró la conexión autorizada, el usuario, la base de datos y la aplicación. | **Sí.** Se observó `Successfully authenticated` en la bitácora de mongod. | **Documentado, no practicado.** Registra eventos de autenticación. |
| Acceso fallido | **Sí.** Se registraron intentos con contraseña incorrecta y usuario inexistente. | **Sí.** Se observaron eventos `Failed to authenticate`, con el usuario y el motivo del fallo. | **Documentado, no practicado.** Registra eventos de autenticación fallida. |
| Cambio de privilegios | **Sí.** Se registraron sentencias `GRANT` y `REVOKE` en la bitácora. | **No.** No se encontró el comando `grantRolesToUser` en el perfilador ni en la bitácora consultada. | **Documentado, no practicado.** Registra eventos de autorización y administración de usuarios y roles. |
| Cambio de estructura | **Sí.** Se registró el `ALTER TABLE` que agregó la columna `segmento`. | **Parcial.** El perfilador puede registrar ciertos comandos, pero no se comprobó un cambio de estructura en esta práctica y no sustituye una auditoría DDL completa. | **Documentado, no practicado.** Registra operaciones DDL. |
| Modificación de datos | **Sí.** Se registraron modificaciones y el disparador guardó operaciones `INSERT`, `UPDATE` y `DELETE`. | **Sí.** Se observaron operaciones `insert` y `update` en `system.profile`, con usuario, cliente y aplicación. | **Documentado, no practicado.** Registra operaciones CRUD; para registrar operaciones exitosas se requiere habilitar `auditAuthorizationSuccess`. |
| Valor anterior del dato | **Sí.** El disparador conservó los valores anteriores y posteriores del registro. | **No.** El perfilador muestra información de la operación y la actualización, pero no conserva por sí solo el valor anterior del documento. | **No.** La auditoría de eventos no sustituye un historial de versiones que conserve los valores anteriores. |
| Lectura de datos sensibles | **Parcial.** Con `pgaudit` se pueden registrar lecturas de columnas específicas, pero depende de la configuración y del rol auditor. | **Parcial.** El perfilador puede registrar consultas, pero no conserva los valores devueltos. Además, el filtro aplicado dejó fuera las lecturas. | **Documentado, no practicado.** Puede registrar operaciones de lectura si se habilita `auditAuthorizationSuccess`; no conserva por sí solo todos los valores devueltos. |
| Cambio de configuración del registro | **Sí.** La bitácora mostró cambios de parámetros, por ejemplo, los relacionados con el registro. | **Sí.** Se observó `Profiler settings changed` y se relacionó con la sesión del administrador mediante `ctx`. Esto demuestra cambios del perfilador, no todos los cambios de configuración del servidor. | **No.** Las categorías documentadas para esta comparación no garantizan el registro general de todos los cambios de configuración del sistema de registro. |

## Análisis

PostgreSQL ofreció una trazabilidad más completa al combinar la bitácora del servidor con el disparador. La bitácora permitió identificar conexiones, errores, cambios de privilegios, modificaciones de estructura y sentencias ejecutadas. El disparador fue especialmente importante porque conservó los valores anteriores y posteriores de los registros modificados.

Con MongoDB Community pude identificar accesos exitosos y fallidos mediante la bitácora de mongod. El perfilador permitió observar operaciones sobre los datos, incluyendo el usuario, el cliente y la aplicación. Sin embargo, no proporcionó evidencia del cambio de privilegios que realicé ni conservó los valores anteriores de los documentos.

La auditoría nativa de MongoDB Enterprise y Atlas ofrece una cobertura más amplia de eventos de seguridad, como autenticación, autorización, DDL y operaciones CRUD. Para registrar operaciones CRUD exitosas es necesario habilitar `auditAuthorizationSuccess`. Esta funcionalidad está documentada, pero no fue practicada en este laboratorio.

## Conclusión

Después de comparar los tres escenarios, comprobé que cada mecanismo tiene diferentes alcances. PostgreSQL permitió demostrar cambios en los datos y conservar sus valores anteriores mediante un disparador. MongoDB Community permitió revisar conexiones y operaciones, pero presentó limitaciones importantes en la auditoría de privilegios y en la conservación de valores anteriores.

MongoDB Enterprise y Atlas ofrecen auditoría nativa con una cobertura más amplia de eventos. Sin embargo, una auditoría de eventos no reemplaza por sí sola un historial de versiones que conserve los valores anteriores de los datos.

La principal conclusión es que no basta con registrar operaciones: también es importante conservar la evidencia y poder identificar quién realizó cada acción y cuándo ocurrió.