-- =============================================
-- Pruebas SP sp_Clientes_ABM
-- =============================================

-- Declarar variable para capturar el return
DECLARE @resultado INT;

-- =============================================
-- SELECT (S)
-- =============================================

-- Traer todos los clientes activos
EXEC @resultado = dbo.sp_Clientes_ABM
@i_operacion = 'S';

SELECT 'SELECT ALL' AS Test, @resultado AS Retorno;

-- Traer cliente por Id
EXEC @resultado = dbo.sp_Clientes_ABM
@i_operacion = 'S',
@i_id        = 1;

SELECT 'SELECT BY ID' AS Test, @resultado AS Retorno;

-- =============================================
-- INSERT (I)
-- =============================================

-- Insert exitoso
EXEC @resultado = dbo.sp_Clientes_ABM 
@i_operacion = 'I', 
@i_nombre    = 'Cliente Nuevo', 
@i_mail      = 'cliente.nuevo@email.com';

SELECT 'INSERT OK' AS Test, @resultado AS Retorno;

-- Insert sin nombre (error 50001)
EXEC @resultado = dbo.sp_Clientes_ABM 
@i_operacion = 'I', 
@i_nombre    = NULL, 
@i_mail      = 'test@email.com';

SELECT 'INSERT SIN NOMBRE' AS Test, @resultado AS Retorno;

-- Insert con nombre vacío (error 50001)
EXEC @resultado = dbo.sp_Clientes_ABM 
@i_operacion = 'I', 
@i_nombre    = '   ', 
@i_mail      = 'test@email.com';

SELECT 'INSERT NOMBRE VACIO' AS Test, @resultado AS Retorno;

-- Insert con mail duplicado (error 50003)
EXEC @resultado = dbo.sp_Clientes_ABM 
@i_operacion = 'I', 
@i_nombre    = 'Otro Cliente', 
@i_mail      = 'juan.perez@email.com';

SELECT 'INSERT MAIL DUPLICADO' AS Test, @resultado AS Retorno;

-- =============================================
-- UPDATE (U)
-- =============================================

-- Update exitoso (solo nombre)
EXEC @resultado = dbo.sp_Clientes_ABM 
@i_operacion = 'U', 
@i_id        = 1, 
@i_nombre    = 'Juan Pérez Modificado';

SELECT 'UPDATE' AS Test, @resultado AS Retorno;

-- Update sin id (error 50004)
EXEC @resultado = dbo.sp_Clientes_ABM 
@i_operacion = 'U', 
@i_id        = NULL, 
@i_nombre    = 'Test';

SELECT 'UPDATE SIN ID' AS Test, @resultado AS Retorno;


-- =============================================
-- DELETE (D)
-- =============================================

-- Delete exitoso
EXEC @resultado = dbo.sp_Clientes_ABM
@i_operacion = 'D',
@i_id        = 3;

SELECT 'DELETE OK' AS Test, @resultado AS Retorno;

-- Delete sin id (error 50007)
EXEC @resultado = dbo.sp_Clientes_ABM
@i_operacion = 'D',
@i_id        = NULL;

SELECT 'DELETE SIN ID' AS Test, @resultado AS Retorno;


-- =============================================
-- VERIFICACIONES FINALES
-- =============================================

-- Ver todos los clientes (incluyendo inactivos)
SELECT * FROM dbo.Clientes;

-- Ver log de errores
SELECT * FROM dbo.LogErrores ORDER BY Id DESC;

-- Ver tabla de errores
SELECT * FROM dbo.Errores ORDER BY NroError;