USE Farmacia_SaludTotal;
GO

-- Consulta 1: Reporte general de ventas con JOIN de 4 tablas
SELECT 
    V.ID_Venta, V.Fecha, C.Nombre AS Cliente, 
    M.Nombre AS Medicamento, DV.Cantidad, 
    (DV.Cantidad * DV.Precio_Unitario) AS Total
FROM Ventas V
INNER JOIN Clientes C ON V.ID_Cliente = C.ID_Cliente
INNER JOIN Detalle_Venta DV ON V.ID_Venta = DV.ID_Venta
INNER JOIN Medicamentos M ON DV.ID_Medicamento = M.ID_Medicamento
ORDER BY V.ID_Venta;

-- Consulta 2: Agregación (Total gastado por cliente)
SELECT 
    C.Nombre AS Cliente,
    SUM(DV.Cantidad * DV.Precio_Unitario) AS Total_Gastado
FROM Clientes C
INNER JOIN Ventas V ON C.ID_Cliente = V.ID_Cliente
INNER JOIN Detalle_Venta DV ON V.ID_Venta = DV.ID_Venta
GROUP BY C.Nombre;

-- Consulta 3: Subconsulta (Medicamentos con precio mayor al promedio)
SELECT Nombre, Precio 
FROM Medicamentos 
WHERE Precio > (SELECT AVG(Precio) FROM Medicamentos);
GO