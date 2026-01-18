-- =============================================
-- Script: Creacion de tabla Clientes + Datos de prueba
-- Base de datos: SQL Server
-- Reejecutable: SI
-- =============================================

USE ABMGenerico -- Cambiar por el nombre de tu BD
GO

-- Eliminar tabla si existe
IF OBJECT_ID('dbo.Clientes', 'U') IS NOT NULL
	DROP TABLE dbo.Clientes;
GO

-- Crear tabla Clientes
CREATE TABLE dbo.Clientes(
Id          INT IDENTITY(1,1)   NOT NULL,
Nombre      NVARCHAR(100)       NOT NULL,
Mail        NVARCHAR(150)       NOT NULL,
Activo      BIT                 NOT NULL DEFAULT 1,
FechaAlta   DATETIME            NOT NULL DEFAULT GETDATE(),

CONSTRAINT PK_Clientes PRIMARY KEY CLUSTERED (Id),
CONSTRAINT UQ_Clientes_Mail UNIQUE (Mail)
);
GO

-- Indice para busquedas por mail
CREATE NONCLUSTERED INDEX IX_Clientes_Mail 
ON dbo.Clientes (Mail);
GO

-- Insertar datos de prueba
INSERT INTO dbo.Clientes (Nombre, Mail, Activo, FechaAlta)
VALUES 
('Juan Perez'   , 'juan.perez@email.com'   , 1, '2024-01-15 10:30:00'),
('Maria Garcia' , 'maria.garcia@email.com' , 1, '2024-02-20 14:45:00'),
('Carlos Lopez' , 'carlos.lopez@email.com' , 0, '2024-03-10 09:15:00'),
('Ana Martinez' , 'ana.martinez@email.com' , 1, '2024-04-05 16:00:00'),
('Pedro Sanchez', 'pedro.sanchez@email.com', 1, '2024-05-12 11:20:00');
GO

-- Verificar insercion
SELECT * FROM dbo.Clientes;
GO

PRINT 'Tabla Clientes creada e inicializada correctamente.';
GO