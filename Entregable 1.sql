-- ??????????????????????????????????????????
-- RetailChain — UNION y UNION ALL
-- Autor: Genesis Monroy
-- Fecha: 18/07/2026
-- ??????????????????????????????????????????

-- ?? CONSULTA 1: UNION ????????????????????
-- Reporte de Catálogo Unificado
-- Pregunta de negocio:
-- ¿Qué productos únicos comercializa la empresa
-- en toda su red de sucursales?

SELECT
    id_producto,
    nombre_producto,
    categoria,
    stock
FROM inventario_sucursal_norte

UNION

SELECT
    id_producto,
    nombre_producto,
    categoria,
    stock
FROM inventario_sucursal_sur

ORDER BY id_producto;


-- ?? CONSULTA 2: UNION ALL ????????????????
-- Auditoría de Stock Total
-- Pregunta de negocio:
-- ¿Cuántos registros físicos de stock existen
-- entre ambas sucursales?

SELECT
    id_producto,
    nombre_producto,
    categoria,
    stock
FROM inventario_sucursal_norte

UNION ALL

SELECT
    id_producto,
    nombre_producto,
    categoria,
    stock
FROM inventario_sucursal_sur

ORDER BY id_producto;


-- ?? CONSULTA 3: COMPARACIÓN DE RESULTADOS ?

SELECT COUNT(*) AS filas_union
FROM (
    SELECT id_producto, nombre_producto, categoria, stock
    FROM inventario_sucursal_norte

    UNION

    SELECT id_producto, nombre_producto, categoria, stock
    FROM inventario_sucursal_sur
) AS resultado_union;


SELECT COUNT(*) AS filas_union_all
FROM (
    SELECT id_producto, nombre_producto, categoria, stock
    FROM inventario_sucursal_norte

    UNION ALL

    SELECT id_producto, nombre_producto, categoria, stock
    FROM inventario_sucursal_sur
) AS resultado_union_all;