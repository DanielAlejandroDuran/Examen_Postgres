
INSERT INTO proveedores (nombre, email, telefono, direccion) VALUES
('Apple Inc.', 'ventas@apple.com', '+1-408-996-1010', 'Cupertino, CA, USA'),
('Samsung Electronics', 'contact@samsung.com', '+82-2-2255-0114', 'Seoul, South Korea'),
('Sony Corporation', 'info@sony.com', '+81-3-6748-2111', 'Tokyo, Japan'),
('Lenovo Group', 'sales@lenovo.com', '+86-10-5886-8888', 'Beijing, China'),
('HP Inc.', 'support@hp.com', '+1-650-857-1501', 'Palo Alto, CA, USA'),
('Dell Technologies', 'info@dell.com', '+1-512-338-4400', 'Round Rock, TX, USA'),
('Asus Computer', 'service@asus.com', '+886-2-2894-3447', 'Taipei, Taiwan'),
('Logitech International', 'contact@logitech.com', '+41-21-863-5111', 'Lausanne, Switzerland'),
('Microsoft Corporation', 'info@microsoft.com', '+1-425-882-8080', 'Redmond, WA, USA'),
('Huawei Technologies', 'info@huawei.com', '+86-755-28780808', 'Shenzhen, China'),
('LG Electronics', 'webmaster@lge.com', '+82-2-3777-1114', 'Seoul, South Korea'),
('Xiaomi Corporation', 'global@xiaomi.com', '+86-10-6060-6666', 'Beijing, China'),
('JBL Audio', 'support@jbl.com', '+1-516-255-4525', 'New York, NY, USA'),
('Canon Inc.', 'info@canon.com', '+81-3-3758-2111', 'Tokyo, Japan'),
('Epson Corporation', 'contact@epson.com', '+81-266-52-3131', 'Nagano, Japan'),
('Razer Inc.', 'support@razer.com', '+1-858-395-9390', 'Irvine, CA, USA'),
('Corsair Gaming', 'support@corsair.com', '+1-888-222-4346', 'Fremont, CA, USA'),
('TP-Link Technologies', 'support@tp-link.com', '+86-755-26504400', 'Shenzhen, China');



INSERT INTO clientes (nombre, correo, telefono, estado) VALUES
('María González Rodríguez', 'maria.gonzalez@gmail.com', '+57-300-1234567', 'activo'),
('Carlos Alberto Pérez', 'carlos.perez@hotmail.com', '+57-301-2345678', 'activo'),
('Ana Sofía López', 'ana.lopez@outlook.com', '+57-302-3456789', 'activo'),
('Luis Fernando Martín', 'luis.martin@gmail.com', '+57-303-4567890', 'activo'),
('Carolina Jiménez Vega', 'carolina.jimenez@yahoo.com', '+57-304-5678901', 'inactivo'),
('Diego Alejandro Ruiz', 'diego.ruiz@gmail.com', '+57-305-6789012', 'activo'),
('Patricia Morales Silva', 'patricia.morales@hotmail.com', '+57-306-7890123', 'activo'),
('Andrés Felipe Castro', 'andres.castro@outlook.com', '+57-307-8901234', 'activo'),
('Valentina Torres Díaz', 'valentina.torres@gmail.com', '+57-308-9012345', 'activo'),
('Roberto Carlos Herrera', 'roberto.herrera@yahoo.com', '+57-309-0123456', 'inactivo'),
('Isabella Ramírez Cruz', 'isabella.ramirez@gmail.com', '+57-310-1234567', 'activo'),
('Sebastián Vargas Rojas', 'sebastian.vargas@hotmail.com', '+57-311-2345678', 'activo'),
('Camila Andrea Soto', 'camila.soto@outlook.com', '+57-312-3456789', 'activo'),
('Javier Ignacio Mendoza', 'javier.mendoza@gmail.com', '+57-313-4567890', 'activo'),
('Gabriela Fernández León', 'gabriela.fernandez@yahoo.com', '+57-314-5678901', 'activo'),
('Nicolás Alejandro Gil', 'nicolas.gil@gmail.com', '+57-315-6789012', 'inactivo'),
('Daniela Paola Ortiz', 'daniela.ortiz@hotmail.com', '+57-316-7890123', 'activo'),
('Santiago Restrepo Mora', 'santiago.restrepo@outlook.com', '+57-317-8901234', 'activo');


INSERT INTO productos (nombre, categoria, precio, stock, proveedor_id) VALUES

('MacBook Pro 16" M3', 'Laptops', 2599.99, 5, 1),
('Samsung Galaxy Book3 Pro', 'Laptops', 1299.99, 3, 2),
('Sony VAIO FE 15.6"', 'Laptops', 899.99, 15, 3),
('Lenovo ThinkPad X1 Carbon', 'Laptops', 1899.99, 2, 4),
('HP Pavilion 15.6"', 'Laptops', 749.99, 4, 5),
('Dell XPS 13', 'Laptops', 1199.99, 1, 6),
('ASUS ZenBook 14', 'Laptops', 899.99, 4, 7),


('iPhone 15 Pro Max 256GB', 'Smartphones', 1299.99, 25, 1),
('Samsung Galaxy S24 Ultra', 'Smartphones', 1199.99, 18, 2),
('Huawei P60 Pro', 'Smartphones', 899.99, 12, 10),
('Xiaomi 14 Ultra', 'Smartphones', 799.99, 22, 12),

-- Accesorios
('Logitech MX Master 3S', 'Accesorios', 99.99, 45, 8),
('Microsoft Surface Keyboard', 'Accesorios', 129.99, 30, 9),
('JBL Charge 5 Speaker', 'Accesorios', 179.99, 35, 13),
('Canon EOS R50 Camera', 'Cámaras', 699.99, 8, 14),
('Epson EcoTank L3250', 'Impresoras', 299.99, 12, 15),

-- Gaming
('Razer DeathAdder V3', 'Gaming', 89.99, 28, 16),
('Corsair K95 RGB Platinum', 'Gaming', 199.99, 15, 17),

-- Redes
('TP-Link Archer AX73', 'Redes', 149.99, 20, 18),
('LG 27" UltraGear Monitor', 'Monitores', 299.99, 16, 11);


INSERT INTO ventas (cliente_id, fecha) VALUES
(1, '2024-01-15 10:30:00'),
(2, '2024-01-16 14:45:00'),
(3, '2024-01-18 09:15:00'),
(4, '2024-01-20 16:20:00'),
(5, '2024-01-22 11:30:00'),
(6, '2024-01-25 13:45:00'),
(7, '2024-01-28 15:10:00'),
(8, '2024-02-02 10:20:00'),
(9, '2024-02-05 12:30:00'),
(10, '2024-02-08 14:15:00'),
(11, '2024-02-12 09:45:00'),
(12, '2024-02-15 16:30:00'),
(13, '2024-02-18 11:20:00'),
(14, '2024-02-22 13:15:00'),
(15, '2024-02-25 15:45:00'),
(1, '2024-03-01 10:10:00'),
(3, '2024-03-05 14:30:00'),
(7, '2024-03-10 12:20:00'),
(9, '2024-03-15 16:45:00'),
(12, '2024-03-20 11:15:00');


INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario) VALUES

(1, 1, 1, 2599.99), 
(1, 12, 1, 99.99),  


(2, 8, 1, 1299.99), 
(2, 14, 1, 179.99), 


(3, 3, 1, 899.99),  
(3, 13, 1, 129.99), 


(4, 9, 1, 1199.99), 
(4, 17, 1, 89.99),  


(5, 12, 2, 99.99),  
(5, 18, 1, 199.99), 

(6, 5, 1, 749.99),  
(6, 19, 1, 149.99), 


(7, 15, 1, 699.99), 
(7, 16, 1, 299.99), 


(8, 11, 1, 799.99), 


(9, 6, 1, 1199.99), 
(9, 20, 1, 299.99), 


(10, 2, 1, 1299.99), 


(11, 7, 1, 899.99), 
(11, 14, 1, 179.99),


(12, 4, 1, 1899.99),


(13, 10, 1, 899.99), 
(13, 12, 1, 99.99),  


(14, 17, 2, 89.99),
(14, 18, 1, 199.99), 


(15, 8, 1, 1299.99), 

(16, 19, 1, 149.99), 
(16, 13, 1, 129.99), 


(17, 16, 1, 299.99),

(18, 20, 1, 299.99), 

(19, 12, 3, 99.99), 


(20, 9, 1, 1199.99);


INSERT INTO historial_precios (producto_id, precio_anterior, precio_nuevo) VALUES
(1, 2799.99, 2599.99), 
(8, 1399.99, 1299.99), 
(5, 799.99, 749.99),   
(12, 109.99, 99.99),   
(19, 169.99, 149.99);  


INSERT INTO auditoria_ventas (venta_id, usuario) VALUES
(1, 'vendedor1'),
(2, 'vendedor2'),
(3, 'vendedor1'),
(4, 'vendedor3'),
(5, 'vendedor2'),
(6, 'vendedor1'),
(7, 'vendedor3'),
(8, 'vendedor2'),
(9, 'vendedor1'),
(10, 'vendedor3');


INSERT INTO alertas_stock (producto_id, nombre_producto, mensaje) VALUES
(4, 'Lenovo ThinkPad X1 Carbon', 'Stock crítico: Solo 6 unidades disponibles'),
(1, 'MacBook Pro 16" M3', 'Stock crítico: Solo 8 unidades disponibles'),
(15, 'Canon EOS R50 Camera', 'Stock crítico: Solo 8 unidades disponibles');
