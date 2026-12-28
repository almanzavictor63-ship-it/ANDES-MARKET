SELECT 'clientes' AS Tabla, COUNT(*) AS filas FROM clientes
UNION ALL SELECT 'productos' , COUNT(*) FROM productos
UNION ALL SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL SELECT 'detalle_pedidos', COUNT(*) FROM detalle_pedidos
UNION ALL SELECT 'pagos', COUNT(*) FROM pagos