# 01 — Calidad de los datos

## Objetivo

Identificar posibles problemas en los datos de los clientes mediante consultas en PostgreSQL, para revisar si la información registrada cumple con las reglas básicas de calidad.

## Procedimiento

Primero se insertaron dos registros de prueba en la tabla `clientes`. Después se realizaron consultas para revisar posibles duplicados, RFC incorrectos, correos inválidos, edades fuera de rango y datos faltantes.

## Resultados obtenidos

| Verificación | Resultado |
|---|---|
| Posibles correos duplicados | no me salio ninguno |
| RFC incorrectos o ausentes | 2 registros (ID 7 y 8) |
| Correos con formato incorrecto | 1 registro (ID 8) |
| Edades fuera de rango | 1 registro (ID 8) |
| Total de clientes | 7 |
| Clientes sin teléfono | 0 |
| Clientes sin RFC | 1 |

## Registro de hallazgos

| # | Hallazgo | Registros | Regla de calidad | ¿Quién decide la corrección? | Acción propuesta |
|---|---|---|---|---|---|
| C1 | Posible cliente duplicado | No se encontraron | Unicidad del correo | Gerencia Comercial | Revisar periódicamente los correos registrados |
| C2 | RFC incompleto o ausente | 7 y 8 | Formato del RFC | Gerencia Comercial | Solicitar y verificar el RFC correcto |
| C3 | Correo con formato incorrecto | 8 | Formato del correo | Gerencia Comercial | Solicitar un correo válido al cliente |
| C4 | Edad fuera de rango | 8 | Edad entre 18 y 120 años | Gerencia Comercial | Verificar la edad correcta con el cliente |

## Preguntas

1. ¿Por qué el DBA no debe corregir por su cuenta el RFC del registro 7?

Porque el DBA se encarga de administrar la base de datos, pero no sabe cuál es el RFC correcto del cliente. Esa información debe ser confirmada por el área responsable para evitar modificar datos incorrectamente.

2. ¿Qué restricción (CHECK, UNIQUE) habría evitado cada hallazgo? ¿Quién debería aprobar agregarla?

Una restricción UNIQUE podría evitar que se registre el mismo correo dos veces y una CHECK podría validar que la edad esté dentro de un rango permitido y que el RFC cumpla con un formato. Estas restricciones deben ser aprobadas por Gerencia Comercial junto con el DBA.

3. Si el DBA corrige un dato, ¿qué mecanismo del LAB-01 (Parte B) dejará evidencia del cambio?

El disparador (trigger) de auditoría registrará el cambio realizado en la tabla `auditoria.cambios_clientes`, guardando información sobre la modificación.

