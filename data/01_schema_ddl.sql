-- 1. Tabla de Clientes (10,000 filas)
CREATE TABLE clientes (
    cliente_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(120) UNIQUE,
    ciudad VARCHAR(50),
    pais VARCHAR(30),
    fecha_registro DATE,
    segmento_adquisicion VARCHAR(30)
);

-- 2. Tabla de Productos (500 filas)
CREATE TABLE productos (
    producto_id SERIAL PRIMARY KEY,
    sku VARCHAR(20) UNIQUE,
    nombre_producto VARCHAR(100),
    categoria VARCHAR(40),
    precio_lista NUMERIC(10,2),
    costo_unitario NUMERIC(10,2),
    activo BOOLEAN
);

-- 3. Tabla de Pedidos (50,000 filas)
CREATE TABLE pedidos (
    pedido_id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(cliente_id),
    fecha_pedido TIMESTAMP,
    canal VARCHAR(20),
    estado VARCHAR(20),
    cupon_aplicado VARCHAR(20)
);

-- 4. Tabla de Detalle de Pedidos (~100,000 - 150,000 filas)
CREATE TABLE detalle_pedidos (
    detalle_id SERIAL PRIMARY KEY,
    pedido_id INT REFERENCES pedidos(pedido_id),
    producto_id INT REFERENCES productos(producto_id),
    cantidad INT,
    precio_venta NUMERIC(10,2),
    descuento_pct NUMERIC(5,2)
);

-- 5. Tabla de Pagos (50,000 filas)
CREATE TABLE pagos (
    pago_id SERIAL PRIMARY KEY,
    pedido_id INT REFERENCES pedidos(pedido_id),
    metodo_pago VARCHAR(30),
    estado_pago VARCHAR(20),
    fecha_pago TIMESTAMP
);
