Práctica: UNION y UNION ALL
1. ¿Cuántas filas devuelve cada consulta y por qué son distintas?

La consulta con UNION devuelve 14 filas, mientras que la consulta con UNION ALL también devuelve 14 filas.

Esto ocurre porque UNION solamente elimina filas completamente idénticas, y en este ejercicio no existen filas iguales en todas sus columnas.

Por ejemplo:

Sucursal Norte	Sucursal Sur
103 - Monitor 4K - Stock 5	103 - Monitor 4K - Stock 3

Aunque el producto es el mismo, el stock es diferente, por lo tanto las filas no son idénticas.

Lo mismo ocurre con:

Producto 104 (stock 20 y 18)
Producto 106 (stock 10 y 7)

La Webcam también aparece en ambas sucursales, pero posee distintos id_producto (107 y 111), por lo que también son filas distintas.

En consecuencia, UNION no elimina ninguna fila y ambos operadores devuelven 14 registros.

2. ¿Por qué UNION ALL es más eficiente que UNION?

UNION ALL simplemente concatena los resultados de ambas consultas.

En cambio, UNION debe realizar una operación adicional para buscar y eliminar registros duplicados.

Internamente el motor de la base de datos necesita ordenar o comparar los registros para detectar duplicados, lo que consume más tiempo de CPU y memoria.

Por ese motivo, cuando no es necesario eliminar duplicados, UNION ALL es la opción más eficiente.

3. ¿En qué casos de negocio usarías cada uno?
Casos para UNION
Unificar el listado de clientes registrados en varias sucursales sin repetir personas.
Obtener un catálogo único de productos vendidos por diferentes tiendas.
Casos para UNION ALL
Consolidar todas las ventas realizadas por distintas sucursales para calcular ingresos.
Reunir todos los movimientos de inventario provenientes de diferentes depósitos para realizar auditorías.
4. ¿Qué pasa si las columnas de ambas consultas no coinciden?

Las consultas deben tener:

La misma cantidad de columnas.
El mismo orden.
Tipos de datos compatibles.
Ejemplo:
SELECT id_producto, nombre_producto
FROM inventario_sucursal_norte

UNION

SELECT id_producto
FROM inventario_sucursal_sur;
Resultado esperado
Consulta	Cantidad de filas
UNION	14
UNION ALL	14

Observación importante: Aunque normalmente UNION devuelve menos filas que UNION ALL, en este conjunto de datos ambos devuelven la misma cantidad porque no existen filas completamente idénticas.

Nota importante: El enunciado contiene una inconsistencia. Indica como criterio de aceptación que "la Consulta 1 con UNION debe devolver menos filas que la Consulta 2 con UNION ALL", pero con los datos proporcionados esto no sucede. Como los productos repetidos tienen distinto stock (y la webcam tiene distinto id_producto), no hay filas idénticas para que UNION elimine. Para que UNION devolviera menos filas, sería necesario seleccionar únicamente columnas como nombre_producto y categoria, o bien que existieran registros completamente iguales en ambas tablas.

Si esto no se cumple, SQL genera un error.
