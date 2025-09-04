1. Función para actualizar el stock al insertar en ventas_detalle

CREATE OR REPLACE FUNCTION actualizar_stock()
RETURNS TRIGGER AS $$
DECLARE
    stock_actual INTEGER;
BEGIN
    -- Consultar el stock actual
    SELECT stock INTO stock_actual FROM productos WHERE id = NEW.producto_id;

    -- Validar stock suficiente
    IF stock_actual < NEW.cantidad THEN
        RAISE EXCEPTION 'Stock insuficiente para el producto % (Disponible: %, Requerido: %)',
            NEW.producto_id, stock_actual, NEW.cantidad;
    END IF;

    -- Descontar stock
    UPDATE productos
    SET stock = stock - NEW.cantidad
    WHERE id = NEW.producto_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Creacion del Trigger en ventas_detalle

CREATE TRIGGER trg_actualizar_stock
AFTER INSERT ON ventas_detalle
FOR EACH ROW
EXECUTE FUNCTION actualizar_stock();

-- Modo de uso 

INSERT INTO proveedores (nombre, email, telefono, direccion)
VALUES ('Proveedor A', 'proveedorA@mail.com', '123456', 'Calle 1');

INSERT INTO productos (nombre, categoria, precio, stock, proveedor_id)
VALUES ('Laptop Lenovo', 'Tecnología', 2500.00, 10, 1);
INSERT INTO clientes (nombre, correo, telefono)
VALUES ('Juan Pérez', 'juan@mail.com', '300111222');

INSERT INTO ventas (cliente_id)
VALUES (1);
INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario)
VALUES (1, 22, 3, 2500.00);
SELECT nombre, stock FROM productos WHERE id = 22;

INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario)
VALUES (1, 22, 20, 2500.00);

2. Funcion para registrar en auditoria_ventas

CREATE OR REPLACE FUNCTION registrar_auditoria_venta()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO auditoria_ventas(venta_id, usuario)
    VALUES (NEW.id, current_user);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger en ventas

CREATE TRIGGER trg_auditoria_ventas
AFTER INSERT ON ventas
FOR EACH ROW
EXECUTE FUNCTION registrar_auditoria_venta();

-- Modo de uso

SELECT * FROM auditoria_ventas;

3. Función para registrar alerta cuando stock llegue a 0

CREATE OR REPLACE FUNCTION notificar_producto_agotado()
RETURNS TRIGGER AS $$
DECLARE
    nombre_prod TEXT;
BEGIN
    -- Obtener nombre del producto
    SELECT nombre INTO nombre_prod FROM productos WHERE id = NEW.producto_id;

    -- Si el stock es 0, registrar alerta
    IF (SELECT stock FROM productos WHERE id = NEW.producto_id) = 0 THEN
        INSERT INTO alertas_stock(producto_id, nombre_producto, mensaje)
        VALUES (NEW.producto_id, nombre_prod, 'Producto agotado');
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger sobre productos cuando se actualiza stock

CREATE TRIGGER trg_notificar_agotado
AFTER UPDATE OF stock ON productos
FOR EACH ROW
WHEN (NEW.stock = 0)
EXECUTE FUNCTION notificar_producto_agotado();

-- Modo de uso

-- Vender 7 laptops para agotar stock

INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario)
VALUES (1, 29, 7, 2500.00);

-- Ver stock

SELECT nombre, stock FROM productos WHERE id = 29;

-- Ver alertas generadas

SELECT * FROM alertas_stock;

4. Función para validar correo antes de insertar

CREATE OR REPLACE FUNCTION validar_cliente()
RETURNS TRIGGER AS $$
BEGIN
    -- Verificar que el correo no esté vacío

    IF NEW.correo IS NULL OR LENGTH(TRIM(NEW.correo)) = 0 THEN
        RAISE EXCEPTION 'El correo no puede estar vacío';
    END IF;

    -- Verificar si el correo es unico

    IF EXISTS (SELECT 1 FROM clientes WHERE correo = NEW.correo) THEN
        RAISE EXCEPTION 'El correo "%" ya está registrado', NEW.correo;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger en clientes

CREATE TRIGGER trg_validar_cliente
BEFORE INSERT ON clientes
FOR EACH ROW
EXECUTE FUNCTION validar_cliente();

-- Modo de uso

-- ❌ Correo vacío

INSERT INTO clientes (nombre, correo, telefono)
VALUES ('Cliente X', '', '300222333');

-- ERROR: El correo no puede estar vacío

-- ❌ Correo repetido

INSERT INTO clientes (nombre, correo, telefono)
VALUES ('Cliente Y', 'juan@mail.com', '300444555');

-- ERROR: El correo "juan@mail.com" ya está registrado