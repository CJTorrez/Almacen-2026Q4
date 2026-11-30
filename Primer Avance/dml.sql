USE almacen_db;

INSERT INTO categorias (id_categoria, nombre, descripcion) VALUES
    (1, 'Limpieza', 'Artículos de aseo'),
    (2, 'Alimentos', 'Productos de despensa');

INSERT INTO proveedores (id_proveedor, nombre, telefono, correo, direccion) VALUES
    (1, 'Distribuidora Limpiox', NULL, 'pedidosLipiox@gmail.com', 'San pedro Sula');

INSERT INTO usuarios (id_usuario, nombre_completo, correo, username, rol) VALUES
    (1, 'Ana Torres', 'ana@gmail.com', 'ana.torres', 'Administrador'),
    (2, 'Luis Redondo', 'luis@gmail.com', 'luis.Redondo', 'Vendedor');

INSERT INTO productos (id_producto, nombre, descripcion, sku, precio_compra, precio_venta,
                       stock_minimo, id_categoria, id_proveedor) VALUES
    (1, 'Jabón líquido', 'Botella de 500 ml', 'LIM-001', 45.00, 65.00, 5, 1, 1),
    (2, 'Arroz', 'Bolsa de 1 kg', 'ALI-001', 28.00, 38.00, 5, 2, 1),
    (3, 'Avena', 'Bolsa de 400 g', 'ALI-002', 22.00, 31.00, 2, 2, NULL);

INSERT INTO movimientos_inventario (id_producto, tipo, cantidad, fecha_hora, observaciones, id_usuario) VALUES
    (1, 'ENTRADA', 20, '2026-11-01 08:00:00', 'Compra a proveedor', 1),
    (1, 'SALIDA',  4, '2026-11-01 10:00:00', 'Venta mostrador', 2),
    (2, 'ENTRADA', 10, '2026-11-01 08:30:00', 'Compra a proveedor', 1),
    (2, 'SALIDA',  7, '2026-11-01 11:00:00', 'Venta mostrador', 2);
