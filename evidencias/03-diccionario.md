# 03 — Diccionario de datos

## Diccionario de datos

| Columna | Clasificación | Finalidad | Control aplicado | ¿Cambios auditados? | Regla de calidad |
|---|---|---|---|---|---|
| id | Dato identificador | Identificar a cada cliente | Llave primaria y generación automática | No aplica | No debe repetirse |
| nombre | Dato personal | Identificar al cliente | Campo obligatorio | Sí, LAB-01 Parte B | No debe estar vacío |
| correo | Dato personal | Contacto y notificaciones | Campo obligatorio y validación de formato | Sí, LAB-01 Parte B | Formato válido y sin duplicados |
| telefono | Dato personal | Comunicación con el cliente | Permite valores nulos | Sí, LAB-01 Parte B | Longitud y formato correctos |
| rfc | Dato personal | Facturación | Vista enmascarada para soporte (U2) | Sí, LAB-01 Parte B | Formato RFC |
| edad | Dato personal | Análisis de clientes | Permite valores nulos | Sí, LAB-01 Parte B | Edad entre 18 y 120 años |
| ciudad | Dato personal | Ubicación del cliente | Permite valores nulos | Sí, LAB-01 Parte B | Nombre de ciudad válido |
| codigo_postal | Dato personal | Identificar zona geográfica | Permite valores nulos | Sí, LAB-01 Parte B | Código postal de 5 dígitos |
| fecha_alta | Dato personal relacionado con el registro | Conocer cuándo se registró el cliente | Fecha automática por defecto | Sí, LAB-01 Parte B | Fecha válida |
| segmento | Dato comercial | Clasificar clientes | Permite valores nulos | Sí, LAB-01 Parte B | Debe pertenecer a una categoría definida |

## Exportación del diccionario

Se realizó una consulta utilizando `information_schema.columns` y `col_description` para obtener los nombres, tipos de datos, longitudes, valores nulos y descripciones de las columnas.

El resultado se guardó en el archivo `diccionario-clientes.csv`, dentro de la carpeta de evidencias.

## Preguntas

1. ¿Qué ventaja tiene guardar el significado en COMMENT en lugar de solo en un documento aparte?

La ventaja es que las descripciones quedan guardadas directamente en la base de datos y se pueden consultar cuando sea necesario. Así es más fácil conocer el significado de cada columna sin depender solamente de un documento externo.

2. ¿Quedaron registrados los COMMENT en la bitácora? ¿Con qué nivel de log_statement?

Los comentarios se ejecutaron cuando `log_statement` estaba configurado en `mod`. Ese nivel registra instrucciones de modificación de datos, pero no garantiza registrar instrucciones `COMMENT`, porque son instrucciones DDL. Para registrarlas se necesita el nivel `ddl` o `all`.

3. ¿Qué información del diccionario debe mantenerse fuera del motor? ¿Por qué?

La información sobre responsables, autorizaciones, políticas, tiempos de conservación y reglas del negocio debe mantenerse también en documentos externos, porque necesita revisión y aprobación de las diferentes áreas de la empresa.

