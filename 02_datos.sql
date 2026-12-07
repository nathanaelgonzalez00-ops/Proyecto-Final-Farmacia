USE Farmacia_SaludTotal;
GO

INSERT INTO Categorias (Nombre) VALUES 
(N'Analgésicos'), (N'Antibióticos'), (N'Vitaminas'), (N'Antiinflamatorios'), (N'Antihistamínicos'),
(N'Dermatológicos'), (N'Gastrointestinales'), (N'Cardiovasculares'), (N'Respiratorios'), (N'Oftalmológicos');

INSERT INTO Proveedores (Nombre_Empresa, Telefono) VALUES 
(N'Laboratorios Farmacéuticos RD', '809-555-1234'),
(N'Distribuidora Médica Nacional', '829-555-5678'),
(N'Importadora Salud', '849-555-9012'),
(N'Farmacéutica del Caribe', '809-555-3456'),
(N'Suministros Médicos del Cibao', '829-555-7890'),
(N'Global Pharma', '809-555-1111'),
(N'Medicamentos del Este', '829-555-2222'),
(N'Droguería Central', '849-555-3333'),
(N'Laboratorios del Sur', '809-555-4444'),
(N'Distribuidora del Norte', '829-555-5555');

INSERT INTO Clientes (Nombre, Telefono) VALUES 
(N'Ana Pérez', '809-555-0001'),
(N'Carlos Gómez', '829-555-0002'),
(N'María Rodríguez', '849-555-0003'),
(N'Pedro Martínez', '809-555-0004'),
(N'Laura Fernández', '829-555-0005'),
(N'José Ramírez', '849-555-0006'),
(N'Carmen Díaz', '809-555-0007'),
(N'Luis Herrera', '829-555-0008'),
(N'Elena Santos', '849-555-0009'),
(N'Jorge Castillo', '809-555-0010');

INSERT INTO Medicamentos (Nombre, Precio, Stock, ID_Categoria, ID_Proveedor) VALUES 
(N'Paracetamol 500mg', 50.00, 100, 1, 1),
(N'Amoxicilina 500mg', 150.00, 50, 2, 1),
(N'Ibuprofeno 400mg', 80.00, 75, 1, 2),
(N'Vitamina C 1000mg', 200.00, 30, 3, 2),
(N'Loratadina 10mg', 120.00, 40, 5, 3),
(N'Diclofenaco Gel', 250.00, 20, 4, 4),
(N'Azitromicina 500mg', 350.00, 15, 2, 5),
(N'Complejo B', 180.00, 60, 3, 3),
(N'Cetirizina 10mg', 90.00, 80, 5, 1),
(N'Aspirina 100mg', 60.00, 120, 1, 4);

INSERT INTO Ventas (Fecha, ID_Cliente) VALUES 
('2026-11-20', 1), ('2026-11-21', 2), ('2026-11-22', 3), ('2026-11-23', 4), ('2026-11-24', 5),
('2026-11-25', 1), ('2026-11-26', 2), ('2026-11-27', 6), ('2026-11-28', 7), ('2026-11-29', 8);

INSERT INTO Detalle_Venta (ID_Venta, ID_Medicamento, Cantidad, Precio_Unitario) VALUES 
(1, 1, 2, 50.00), (1, 4, 1, 200.00),
(2, 2, 1, 150.00),
(3, 3, 2, 80.00),
(4, 5, 1, 120.00),
(5, 6, 1, 250.00),
(6, 7, 1, 350.00),
(7, 8, 2, 180.00),
(8, 9, 1, 90.00),
(9, 10, 3, 60.00),
(10, 1, 1, 50.00), (10, 2, 1, 150.00);
GO