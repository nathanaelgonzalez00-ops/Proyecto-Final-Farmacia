CREATE DATABASE Farmacia_SaludTotal;
GO
USE Farmacia_SaludTotal;
GO

CREATE TABLE Categorias (
    ID_Categoria INT IDENTITY(1,1) CONSTRAINT PK_Categorias PRIMARY KEY,
    Nombre NVARCHAR(60) NOT NULL CONSTRAINT UQ_Categorias_Nombre UNIQUE
);
GO

CREATE TABLE Proveedores (
    ID_Proveedor INT IDENTITY(1,1) CONSTRAINT PK_Proveedores PRIMARY KEY,
    Nombre_Empresa NVARCHAR(100) NOT NULL,
    Telefono NVARCHAR(20) NULL
);
GO

CREATE TABLE Clientes (
    ID_Cliente INT IDENTITY(1,1) CONSTRAINT PK_Clientes PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Telefono NVARCHAR(20) NULL
);
GO

CREATE TABLE Medicamentos (
    ID_Medicamento INT IDENTITY(1,1) CONSTRAINT PK_Medicamentos PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL CONSTRAINT CK_Medicamentos_Precio CHECK (Precio > 0),
    Stock INT NOT NULL CONSTRAINT DF_Medicamentos_Stock DEFAULT 0,
    ID_Categoria INT NOT NULL,
    ID_Proveedor INT NOT NULL,
    CONSTRAINT FK_Medicamentos_Categorias FOREIGN KEY (ID_Categoria) REFERENCES Categorias(ID_Categoria),
    CONSTRAINT FK_Medicamentos_Proveedores FOREIGN KEY (ID_Proveedor) REFERENCES Proveedores(ID_Proveedor)
);
GO

CREATE TABLE Ventas (
    ID_Venta INT IDENTITY(1,1) CONSTRAINT PK_Ventas PRIMARY KEY,
    Fecha DATE NOT NULL CONSTRAINT DF_Ventas_Fecha DEFAULT GETDATE(),
    ID_Cliente INT NOT NULL,
    CONSTRAINT FK_Ventas_Clientes FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);
GO

CREATE TABLE Detalle_Venta (
    ID_Venta INT NOT NULL,
    ID_Medicamento INT NOT NULL,
    Cantidad INT NOT NULL CONSTRAINT CK_Detalle_Cantidad CHECK (Cantidad > 0),
    Precio_Unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT PK_Detalle_Venta PRIMARY KEY (ID_Venta, ID_Medicamento),
    CONSTRAINT FK_Detalle_Venta_Ventas FOREIGN KEY (ID_Venta) REFERENCES Ventas(ID_Venta),
    CONSTRAINT FK_Detalle_Venta_Medicamentos FOREIGN KEY (ID_Medicamento) REFERENCES Medicamentos(ID_Medicamento)
);
GO