-- Poblado de Clientes
INSERT INTO clientes (nombre, email, ciudad, pais, fecha_registro, segmento_adquisicion)
SELECT
    'Cliente_' || gs,
    'cliente' || gs || '@correo.com',
    (ARRAY['Lima','Arequipa','Trujillo','Bogotá','Medellín'])[floor(random()*5 + 1)],
    CASE WHEN gs % 5 IN (0,1,2) THEN 'Perú' ELSE 'Colombia' END,
    CURRENT_DATE - (random()*730)::INT,
    (ARRAY['Orgánico','Meta Ads','Google Ads','Referido'])[floor(random()*4 + 1)]
FROM generate_series(1, 10000) gs;

-- Poblado de Productos
INSERT INTO productos (sku, nombre_producto, categoria, precio_lista, costo_unitario, activo)
SELECT
    'SKU-' || LPAD(gs::TEXT, 5, '0'),
    'Producto ' || gs,
    (ARRAY['Tecnología','Hogar','Moda','Deportes','Belleza'])[floor(random()*5 + 1)],
    ROUND((random()*480 + 20)::NUMERIC, 2),
    ROUND((random()*250 + 10)::NUMERIC, 2),
    (random() > 0.1)
FROM generate_series(1, 500) gs;

-- Poblado de Pedidos
INSERT INTO pedidos (cliente_id, fecha_pedido, canal, estado, cupon_aplicado)
SELECT
    floor(random()*10000 + 1)::INT,
    NOW() - (random()*730 || ' days')::INTERVAL,
    (ARRAY['Web','App','Tienda'])[floor(random()*3 + 1)],
    CASE
        WHEN random() < 0.78 THEN 'Completado'
        WHEN random() < 0.90 THEN 'Cancelado'
        WHEN random() < 0.96 THEN 'Devuelto'
        ELSE 'Pendiente'
    END,
    CASE WHEN random() < 0.25 THEN 'DESCUENTO10' ELSE NULL END
FROM generate_series(1, 50000) gs;

-- Poblado de Detalle de Pedidos
INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_venta, descuento_pct)
SELECT
    p.pedido_id,
    floor(random()*500 + 1)::INT,
    floor(random()*4 + 1)::INT,
    ROUND((random()*300 + 15)::NUMERIC, 2),
    CASE WHEN p.cupon_aplicado IS NOT NULL THEN 10.00 ELSE 0.00 END
FROM pedidos p
CROSS JOIN LATERAL generate_series(1, floor(random()*3 + 1)::INT) s;

-- Poblado de Pagos
INSERT INTO pagos (pedido_id, metodo_pago, estado_pago, fecha_pago)
SELECT
    p.pedido_id,
    (ARRAY['Tarjeta','Yape/Plin','Transferencia','Efectivo'])[floor(random()*4 + 1)],
    CASE WHEN p.estado = 'Completado' THEN 'Aprobado'
         WHEN p.estado = 'Devuelto' THEN 'Reembolsado'
         ELSE 'Rechazado' END,
    p.fecha_pedido + (floor(random()*120) || ' minutes')::INTERVAL
FROM pedidos p;
