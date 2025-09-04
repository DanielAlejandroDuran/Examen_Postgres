
-- CONSULTAS AVANZADAS - TECHZONE

-- 1.LISTAR PRODUCTOS CON STOCK MENOR A 5 UNIDADES



SELECT 
    p.id,
    p.nombre AS producto,
    p.categoria,
    p.stock AS unidades_disponibles,
    p.precio,
    pr.nombre AS proveedor,
    CASE 
        WHEN p.stock = 0 THEN 'AGOTADO - CRÍTICO'
        WHEN p.stock <= 2 THEN 'MUY BAJO - URGENTE'
        ELSE 'BAJO - REABASTECER'
    END AS estado_stock
FROM productos p
INNER JOIN proveedores pr ON p.proveedor_id = pr.id
WHERE p.stock < 5
ORDER BY p.stock ASC, p.nombre;


-- 2. CALCULAR VENTAS TOTALES DE UN MES ESPECÍFICO


SELECT 
    EXTRACT(MONTH FROM v.fecha) AS mes,
    EXTRACT(YEAR FROM v.fecha) AS año,
    TO_CHAR(DATE_TRUNC('month', v.fecha), 'Month YYYY') AS periodo,
    COUNT(DISTINCT v.id) AS total_ventas_realizadas,
    COUNT(vd.id) AS total_productos_vendidos,
    SUM(vd.cantidad) AS total_unidades_vendidas,
    SUM(vd.cantidad * vd.precio_unitario) AS ingresos_totales,
    ROUND(AVG(vd.cantidad * vd.precio_unitario), 2) AS ticket_promedio,
    MIN(vd.cantidad * vd.precio_unitario) AS venta_minima,
    MAX(vd.cantidad * vd.precio_unitario) AS venta_maxima
FROM ventas v
INNER JOIN ventas_detalle vd ON v.id = vd.venta_id
WHERE EXTRACT(MONTH FROM v.fecha) = 2  -- Febrero
  AND EXTRACT(YEAR FROM v.fecha) = 2024
GROUP BY 
    EXTRACT(MONTH FROM v.fecha), 
    EXTRACT(YEAR FROM v.fecha),
    DATE_TRUNC('month', v.fecha)
ORDER BY año, mes;




-- 3️.OBTENER EL CLIENTE CON MÁS COMPRAS REALIZADAS


SELECT 
  c.id, 
  c.nombre, 
  COUNT(v.id) AS total_compras
FROM clientes c
JOIN ventas v ON c.id = v.cliente_id
GROUP BY c.id, c.nombre
ORDER BY total_compras DESC
LIMIT 1;

-- 4️.LISTAR LOS 5 PRODUCTOS MÁS VENDIDOS


SELECT 
    p.id,
    p.nombre AS producto,
    p.categoria,
    p.precio AS precio_actual,
    p.stock AS stock_disponible,
    pr.nombre AS proveedor,
    SUM(vd.cantidad) AS total_unidades_vendidas,
    COUNT(DISTINCT vd.venta_id) AS apariciones_en_ventas,
    SUM(vd.cantidad * vd.precio_unitario) AS ingresos_generados,
    ROUND(AVG(vd.precio_unitario), 2) AS precio_promedio_venta,
    ROUND(
        SUM(vd.cantidad * vd.precio_unitario) / SUM(vd.cantidad), 2
    ) AS precio_unitario_promedio,
    CASE 
        WHEN SUM(vd.cantidad) >= 10 THEN 'PRODUCTO ESTRELLA'
        WHEN SUM(vd.cantidad) >= 5 THEN 'PRODUCTO POPULAR'
        ELSE 'PRODUCTO REGULAR'
    END AS clasificacion_venta,
    RANK() OVER (ORDER BY SUM(vd.cantidad) DESC) AS ranking_unidades,
    RANK() OVER (ORDER BY SUM(vd.cantidad * vd.precio_unitario) DESC) AS ranking_ingresos
FROM productos p
INNER JOIN ventas_detalle vd ON p.id = vd.producto_id
INNER JOIN proveedores pr ON p.proveedor_id = pr.id
GROUP BY 
    p.id, p.nombre, p.categoria, p.precio, p.stock, pr.nombre
ORDER BY 
    total_unidades_vendidas DESC, 
    ingresos_generados DESC
LIMIT 5;




-- 5️⃣ CONSULTAR VENTAS EN RANGO DE FECHAS (3 DÍAS Y 1 MES)


SELECT 
    'ÚLTIMO MES (MARZO 2024)' AS periodo_analisis,
    EXTRACT(WEEK FROM v.fecha) AS semana_del_año,
    CONCAT('Semana ', EXTRACT(WEEK FROM v.fecha) - EXTRACT(WEEK FROM DATE_TRUNC('month', v.fecha)) + 1) AS semana_del_mes,
    COUNT(DISTINCT v.id) AS ventas_realizadas,
    COUNT(DISTINCT v.cliente_id) AS clientes_unicos,
    SUM(vd.cantidad) AS unidades_vendidas,
    SUM(vd.cantidad * vd.precio_unitario) AS ingresos_semana,
    ROUND(AVG(vd.cantidad * vd.precio_unitario), 2) AS venta_promedio
FROM ventas v
INNER JOIN ventas_detalle vd ON v.id = vd.venta_id
WHERE v.fecha >= '2024-03-01' 
  AND v.fecha < '2024-04-01'
GROUP BY 
    EXTRACT(WEEK FROM v.fecha),
    EXTRACT(WEEK FROM DATE_TRUNC('month', v.fecha))
ORDER BY semana_del_año;





-- 6️ IDENTIFICAR CLIENTES SIN COMPRAS EN ÚLTIMOS 6 MESES

SELECT 
    c.nombre AS cliente,
    c.correo,
    c.telefono,
    c.estado,
    MAX(v.fecha) AS ultima_compra,
    COUNT(DISTINCT v.id) AS total_compras_historicas,
    CASE 
        WHEN MAX(v.fecha) IS NULL THEN 'NUNCA HA COMPRADO'
        WHEN MAX(v.fecha) < '2024-03-01' THEN 'INACTIVO +6 MESES' 
        ELSE 'CLIENTE ACTIVO RECIENTE'
    END AS estado_actividad
FROM clientes c
LEFT JOIN ventas v ON c.id = v.cliente_id
GROUP BY c.id, c.nombre, c.correo, c.telefono, c.estado
HAVING MAX(v.fecha) IS NULL 
    OR MAX(v.fecha) < '2024-03-01'  -- Sin compras desde marzo (6 meses atrás)
ORDER BY 
    CASE 
        WHEN MAX(v.fecha) IS NULL THEN 1 
        ELSE 2 
    END,
    MAX(v.fecha) ASC;

-- =========================================
-- RESUMEN EJECUTIVO DE TODAS LAS CONSULTAS
-- =========================================
-- Consulta adicional: Dashboard resumen para la gerencia

SELECT 'DASHBOARD EJECUTIVO TECHZONE' AS reporte;

-- Productos críticos
SELECT 
    'PRODUCTOS CON STOCK CRÍTICO' AS indicador,
    COUNT(*) AS cantidad
FROM productos 
WHERE stock < 5;

-- Ventas del período
SELECT 
    'VENTAS FEBRERO 2024' AS indicador,
    CONCAT('$', FORMAT(SUM(vd.cantidad * vd.precio_unitario), 2)) AS valor
FROM ventas v
INNER JOIN ventas_detalle vd ON v.id = vd.venta_id
WHERE EXTRACT(MONTH FROM v.fecha) = 2 
  AND EXTRACT(YEAR FROM v.fecha) = 2024;

-- Cliente top
SELECT 
    'CLIENTE MÁS ACTIVO' AS indicador,
    c.nombre AS valor
FROM clientes c
INNER JOIN ventas v ON c.id = v.cliente_id
GROUP BY c.id, c.nombre
ORDER BY COUNT(DISTINCT v.id) DESC
LIMIT 1;

-- Producto más vendido
SELECT 
    'PRODUCTO MÁS VENDIDO' AS indicador,
    p.nombre AS valor
FROM productos p
INNER JOIN ventas_detalle vd ON p.id = vd.producto_id
GROUP BY p.id, p.nombre
ORDER BY SUM(vd.cantidad) DESC
LIMIT 1;
