-- =============================================
-- Script: Tablas de soporte (Errores + Log)
-- Base de datos: SQL Server
-- Reejecutable: SI
-- =============================================

USE ABMGenerico -- Cambiar por el nombre de tu BD
GO

-- Tabla de errores parametrizados
IF OBJECT_ID('dbo.Errores', 'U') IS NOT NULL
   DROP TABLE dbo.Errores;
GO

CREATE TABLE dbo.Errores(
NroError    INT             NOT NULL,
Descripcion NVARCHAR(500)   NOT NULL,

CONSTRAINT PK_Errores PRIMARY KEY (NroError)
);
GO

-- Insertar errores de negocio (50000 en adelante)
INSERT INTO dbo.Errores (NroError, Descripcion) VALUES
(50001, 'El nombre es obligatorio.'),
(50002, 'El mail es obligatorio.'),
(50003, 'Ya existe un cliente con ese mail.'),
(50004, 'El Id es obligatorio para actualizar.'),
(50005, 'No existe un cliente con ese Id.'),
(50006, 'Ya existe otro cliente con ese mail.'),
(50007, 'El Id es obligatorio para eliminar.'),
(50008, 'El cliente ya se encuentra inactivo.');
GO

-- Tabla de log de errores
IF OBJECT_ID('dbo.LogErrores', 'U') IS NOT NULL
   DROP TABLE dbo.LogErrores;
GO

CREATE TABLE dbo.LogErrores(
Id              INT IDENTITY(1,1)   NOT NULL,
Fecha           DATETIME            NOT NULL,
NombreSP        NVARCHAR(128)       NOT NULL,
Operacion       CHAR(1)             NULL,
NroError        INT                 NOT NULL,
MensajeError    NVARCHAR(4000)      NULL,
Usuario         NVARCHAR(128)       NULL,

CONSTRAINT PK_LogErrores PRIMARY KEY (Id)
);
GO

PRINT 'Tablas Errores y LogErrores creadas correctamente.';
GO