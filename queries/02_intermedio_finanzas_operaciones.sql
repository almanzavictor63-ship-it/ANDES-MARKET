--Que medio de pago falla mas en cunato al estado del pedido
SELECT
    t1.estado_pago,
    t1.metodo_pago,
    COUNT(*) AS total_registro
FROM pagos AS t1
JOIN pedidos AS t2
    ON t1.pedido_id = t2.pedido_id
GROUP BY
    t1.estado_pago,
    t1.metodo_pago
ORDER BY
    t1.metodo_pago,
    total_registro DESC;

--Qeu categorias y canales generan mas ingresos  y margen bruto
SELECT 
    t2.categoria,
    t3.canal,
    SUM(t1.precio_venta*t1.cantidad) AS ingreso_total,
    SUM(t1.cantidad*(t1.precio_venta - t2.costo_unitario)) AS margen_bruto
FROM detalle_pedidos AS t1
JOIN productos AS t2
    ON t1.producto_id = t2.producto_id
JOIN pedidos AS t3
    on t1.pedido_id = t3.pedido_id
WHERE t3.estado = 'Completado'
GROUP BY
    t2.categoria,
    t3.canal
ORDER BY
    ingreso_total DESC,
    margen_bruto DESC;


