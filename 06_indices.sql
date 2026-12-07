USE Farmacia_SaludTotal;
GO

-- 1. Índice para búsquedas rápidas por nombre de medicamento
-- Justificación: En una farmacia, buscar un medicamento por su nombre es la operación más común en el mostrador.
CREATE NONCLUSTERED INDEX IX_Medicamentos_Nombre 
ON Medicamentos (Nombre);
GO

-- 2. Índice para agilizar los reportes de ventas por fecha
-- Justificación: Los reportes financieros y de cierre de caja siempre se filtran por rangos de fechas (ej. ventas de hoy, ventas del mes).
CREATE NONCLUSTERED INDEX IX_Ventas_Fecha 
ON Ventas (Fecha);
GO

-- 3. Índice para optimizar la búsqueda de clientes
-- Justificación: Los cajeros buscan constantemente al cliente por su nombre o teléfono para asociarlo a una venta.
CREATE NONCLUSTERED INDEX IX_Clientes_Nombre_Telefono 
ON Clientes (Nombre, Telefono);
GO