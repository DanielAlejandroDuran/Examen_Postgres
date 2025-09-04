🏪 Gestión de Inventario para una Tienda de Tecnología



📌 Contexto del Problema

La tienda TechZone es un negocio dedicado a la venta de productos tecnológicos, desde laptops y teléfonos hasta accesorios y componentes electrónicos. Con el crecimiento del comercio digital y la alta demanda de dispositivos electrónicos, la empresa ha notado la necesidad de mejorar la gestión de su inventario y ventas. Hasta ahora, han llevado el control de productos y transacciones en hojas de cálculo, lo que ha generado problemas como:

🔹 Errores en el control de stock: No saben con certeza qué productos están por agotarse, lo que ha llevado a problemas de desabastecimiento o acumulación innecesaria de productos en bodega.

🔹 Dificultades en el seguimiento de ventas: No cuentan con un sistema eficiente para analizar qué productos se venden más, en qué períodos del año hay mayor demanda o quiénes son sus clientes más frecuentes.

🔹 Gestión manual de proveedores: Los pedidos a proveedores se han realizado sin un historial claro de compras y ventas, dificultando la negociación de mejores precios y la planificación del abastecimiento.

🔹 Falta de automatización en el registro de compras: Cada vez que un cliente realiza una compra, los empleados deben registrar manualmente los productos vendidos y actualizar el inventario, lo que consume tiempo y es propenso a errores.

Para solucionar estos problemas, TechZone ha decidido implementar una base de datos en PostgreSQL que le permita gestionar de manera eficiente su inventario, las ventas, los clientes y los proveedores.



📋 Especificaciones del Sistema

La empresa necesita un sistema que registre todos los productos disponibles en la tienda, clasificándolos por categoría y manteniendo un seguimiento de la cantidad en stock. Cada producto tiene un proveedor asignado, por lo que también es fundamental llevar un registro de los proveedores y los productos que suministran.

Cuando un cliente realiza una compra, el sistema debe registrar la venta y actualizar automáticamente el inventario, asegurando que no se vendan productos que ya están agotados. Además, la tienda quiere identificar qué productos se venden más, qué clientes compran con mayor frecuencia y cuánto se ha generado en ventas en un período determinado.


El nuevo sistema deberá cumplir con las siguientes funcionalidades:

	1️⃣ Registro de Productos: Cada producto debe incluir su nombre, categoría, precio, stock disponible y proveedor.

	2️⃣ Registro de Clientes: Se debe almacenar la información de cada cliente, incluyendo nombre, correo electrónico y número de teléfono.

	3️⃣ Registro de Ventas: Cada venta debe incluir qué productos fueron vendidos, en qué cantidad y a qué cliente.

	4️⃣ Registro de Proveedores: La tienda obtiene productos de diferentes proveedores, por lo que es necesario almacenar información sobre cada uno.

	5️⃣ Consultas avanzadas: Se requiere la capacidad de analizar datos clave como productos más vendidos, ingresos por proveedor y clientes más frecuentes.

	6️⃣ Procedimiento almacenado con transacciones: Para asegurar que no se vendan productos sin stock, el sistema debe validar la disponibilidad de inventario antes de completar una venta.


-- Imagen del Modelo E-R: ![alt text](images/Diagrama_ER.png)

🚀 Ejecución del Proyecto

    Crear Base de Datos


En PostgreSQL:

CREATE DATABASE techzone;

    Importar Tablas

psql -U postgres -d techzone -f DDL.sql

    Insertar Datos

psql -U postgres -d techzone -f DML.sql

    Ejecutar Consultas

psql -U postgres -d techzone -f consultas.sql

📊 Ejemplos de Uso

✅ Consultar productos con bajo stock

SELECT nombre, stock FROM productos WHERE stock < 5;

✅ Consultar ventas de un mes

SELECT SUM(vd.cantidad * vd.precio_unitario) AS total_mes
FROM ventas v
JOIN ventas_detalle vd ON v.id = vd.venta_id
WHERE DATE_PART('month', v.fecha) = 9;

✅ Intentar vender sin stock

CALL registrar_venta(1, 5, 50);
-- ERROR: Stock insuficiente para el producto

👨‍💻 Autores

--Edwin Camilo Corzo Sanchez
--Daniel Alejandro Duran Franco

Entrega en GitHub con último hash del commit como evidencia.