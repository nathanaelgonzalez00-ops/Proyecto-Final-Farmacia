USE master;
GO
IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'usuario_lectura')
BEGIN
    CREATE LOGIN usuario_lectura WITH PASSWORD = 'ClaveSegura2026!';
END
GO

USE Farmacia_SaludTotal;
GO
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'usuario_lectura')
BEGIN
    CREATE USER usuario_lectura FOR LOGIN usuario_lectura;
    ALTER ROLE db_datareader ADD MEMBER usuario_lectura;
END
GO