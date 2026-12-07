USE Farmacia_SaludTotal;
GO

CREATE OR ALTER VIEW vw_Reporte_Ventas AS
SELECT 
    V.ID_Venta, V.Fecha, C.Nombre AS Cliente, 
    M.Nombre AS Medicamento, DV.Cantidad, 
    (DV.Cantidad * DV.Precio_Unitario) AS Total
FROM Ventas V
INNER JOIN Clientes C ON V.ID_Cliente = C.ID_Cliente
INNER JOIN Detalle_Venta DV ON V.ID_Venta = DV.ID_Venta
INNER JOIN Medicamentos M ON DV.ID_Medicamento = M.ID_Medicamento;
GO

CREATE OR ALTER PROCEDURE sp_VentasPorCliente
    @ID_Cliente INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Clientes WHERE ID_Cliente = @ID_Cliente)
    BEGIN
        THROW 50001, 'El cliente no existe en la base de datos.', 1;
    END

    SELECT V.ID_Venta, V.Fecha, M.Nombre AS Medicamento, DV.Cantidad
    FROM Ventas V
    INNER JOIN Detalle_Venta DV ON V.ID_Venta = DV.ID_Venta
    INNER JOIN Medicamentos M ON DV.ID_Medicamento = M.ID_Medicamento
    WHERE V.ID_Cliente = @ID_Cliente;
END;
GO

CREATE OR ALTER TRIGGER trg_RebajarStock
ON Detalle_Venta
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE M
    SET M.Stock = M.Stock - I.Cantidad
    FROM Medicamentos M
    INNER JOIN inserted I ON M.ID_Medicamento = I.ID_Medicamento;
END;
GO