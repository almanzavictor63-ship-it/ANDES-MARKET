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


