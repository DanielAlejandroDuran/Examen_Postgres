CREATE OR REPLACE FUNCTION registrar_venta(
  p_cliente_id INTEGER,
  p_productos JSON
)
RETURNS VOID AS $$
DECLARE
  v_venta_id INTEGER;
  v_producto JSON;
  v_producto_id INTEGER;
  v_cantidad INTEGER;
  v_precio NUMERIC(12,2);
  v_stock_actual INTEGER;
  v_cliente_exists BOOLEAN;
BEGIN
  -- Validar que el cliente exista
  SELECT EXISTS (
    SELECT 1 FROM clientes WHERE id = p_cliente_id
  ) INTO v_cliente_exists;

  IF NOT v_cliente_exists THEN
    RAISE EXCEPTION 'El cliente con ID % no existe.', p_cliente_id;
  END IF;

  -- Validar stock para todos los productos antes de registrar la venta
  FOR v_producto IN SELECT * FROM json_array_elements(p_productos)
  LOOP
    v_producto_id := (v_producto ->> 'producto_id')::INTEGER;
    v_cantidad := (v_producto ->> 'cantidad')::INTEGER;

    SELECT stock INTO v_stock_actual
    FROM productos
    WHERE id = v_producto_id;

    IF v_stock_actual IS NULL THEN
      RAISE EXCEPTION 'El producto con ID % no existe.', v_producto_id;
    ELSIF v_stock_actual < v_cantidad THEN
      RAISE EXCEPTION 'Stock insuficiente para el producto ID %: disponible %, solicitado %',
                      v_producto_id, v_stock_actual, v_cantidad;
    END IF;
  END LOOP;

  -- Registrar la venta en la tabla ventas
  INSERT INTO ventas (cliente_id, fecha)
  VALUES (p_cliente_id, NOW())
  RETURNING id INTO v_venta_id;
-- Registrar cada producto en ventas_detalle y actualizar stock
  FOR v_producto IN SELECT * FROM json_array_elements(p_productos)
  LOOP
    v_producto_id := (v_producto ->> 'producto_id')::INTEGER;
    v_cantidad := (v_producto ->> 'cantidad')::INTEGER;
    v_precio := (v_producto ->> 'precio_unitario')::NUMERIC;

    -- Insertar en ventas_detalle
    INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario)
    VALUES (v_venta_id, v_producto_id, v_cantidad, v_precio);

    -- Descontar stock
    UPDATE productos
    SET stock = stock - v_cantidad
    WHERE id = v_producto_id;
  END LOOP;

  RAISE NOTICE 'Venta registrada exitosamente con ID %', v_venta_id;
END;
$$ LANGUAGE plpgsql;


-- Ejemplo de uso 

SELECT registrar_venta(
  1, -- cliente_id
  '[
    {"producto_id": 4, "cantidad": 3, "precio_unitario": 120.00},
    {"producto_id": 5, "cantidad": 18, "precio_unitario": 50.00}
  ]'
);

-- Verificaciones

SELECT * FROM ventas ORDER BY id DESC LIMIT 1;
SELECT * FROM ventas_detalle ORDER BY id DESC LIMIT 5;
SELECT id, nombre, stock FROM productos WHERE id IN (4, 5);