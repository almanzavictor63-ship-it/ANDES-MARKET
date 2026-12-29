SELECT 'clientes' AS Tabla, COUNT(*) AS filas FROM clientes
UNION ALL SELECT 'productos' , COUNT(*) FROM productos
UNION ALL SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL SELECT 'detalle_pedidos', COUNT(*) FROM detalle_pedidos
UNION ALL SELECT 'pagos', COUNT(*) FROM pagos;

--Saber cual pesa mas en la cartera Peru o Colombia
SELECT
    pais,
    COUNT(*) AS  Pais
FROM clientes
GROUP BY paiS


--Que tan sano esta nuestro catalogo por categoria
SELECT 
    categoria,
    COUNT(*)FILTER (WHERE activo = true) AS activos,
    COUNT(*)FILTER (WHERE activo = false) AS inactivos
FROM productos
GROUP BY categoria;

--De que rango de chas tenemos historial de pedidos
SELECT
    MIN(fecha_pedido) AS fecha_inicio,
    MAX(fecha_pedido) AS fecha_final
FROM pedidos;

--Proporcion de pedidos que fue por cupon
SELECT 
    COUNT(*) FILTER (WHERE cupon_aplicado = 'DESCUENTO10') AS descuento_aplicado,
    COUNT(*) FILTER (WHERE cupon_aplicado IS NULL) AS descuento_no_aplicado
FROM pedidos;