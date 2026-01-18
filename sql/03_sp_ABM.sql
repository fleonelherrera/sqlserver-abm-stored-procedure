-- =============================================
-- SP: sp_Clientes_ABM
-- Operaciones: S (Select), I (Insert), U (Update), D (Delete)
-- Reejecutable: SI

-- NOTA:
-- Este SP centraliza el ABM por criterio de negocio.
-- Es un patrón común en sistemas legacy / bancarios.

-- NOTA IMPORTANTE:
-- Si @i_operacion NO es válida, el SP no realiza ninguna acción y retorna 0. Este comportamiento es intencional.
-- =============================================

IF OBJECT_ID('dbo.sp_Clientes_ABM', 'P') IS NOT NULL
   DROP PROCEDURE dbo.sp_Clientes_ABM;
GO

CREATE PROCEDURE dbo.sp_Clientes_ABM
@i_operacion    CHAR(1)                ,   -- <CODIGO DE OPERACION>, <OBLIGATORIO>
@i_id           INT             = NULL ,   -- <ID CLIENTE>         , <OPCIONAL>
@i_nombre       NVARCHAR(100)   = NULL ,   -- <NOMBRE CLIENTE>     , <OPCIONAL>
@i_mail         NVARCHAR(150)   = NULL     -- <MAIL CLIENTE>       , <OPCIONAL>
AS
BEGIN
   SET NOCOUNT ON;
   
   -- Variables de trabajo
   DECLARE @w_fecha_actual DATETIME       = GETDATE();
   DECLARE @w_nro_error    INT            = 0;
   DECLARE @w_desc_error   NVARCHAR(4000) = '';
   DECLARE @w_nombre_sp    NVARCHAR(128)  = OBJECT_NAME(@@PROCID);
   
   BEGIN TRY
      -- =============================================
      -- SELECT (S)
      -- =============================================
      IF @i_operacion = 'S'
      BEGIN
         IF @i_id IS NOT NULL
         BEGIN
            SELECT Id, Nombre, Mail, Activo, FechaAlta
            FROM dbo.Clientes
            WHERE Id     = @i_id
            AND   Activo = 1;
         END
         ELSE
         BEGIN
            SELECT Id, Nombre, Mail, Activo, FechaAlta
            FROM dbo.Clientes
            WHERE Activo = 1
            ORDER BY Nombre;
         END
      END

      -- =============================================
      -- INSERT (I)
      -- =============================================
      IF @i_operacion = 'I'
      BEGIN
         BEGIN TRAN

         IF @i_nombre IS NULL OR LTRIM(RTRIM(@i_nombre)) = ''
         BEGIN
            SET @w_nro_error = 50001;
            RAISERROR('Error de validación', 16, 1);
         END
         
         IF @i_mail IS NULL OR LTRIM(RTRIM(@i_mail)) = ''
         BEGIN
            SET @w_nro_error = 50002;
            RAISERROR('Error de validación', 16, 1);
         END
         
         IF EXISTS (SELECT 1 FROM dbo.Clientes WHERE Mail = @i_mail AND Activo = 1)
         BEGIN
            SET @w_nro_error = 50003;
            RAISERROR('Error de validación', 16, 1);
         END
         
         INSERT INTO dbo.Clientes (Nombre, Mail, Activo, FechaAlta)
         VALUES (
            LTRIM(RTRIM(@i_nombre)),
            LTRIM(RTRIM(@i_mail)),
            1,
            @w_fecha_actual
         );

         SELECT Id, Nombre, Mail, Activo, FechaAlta
         FROM dbo.Clientes
         WHERE Id = SCOPE_IDENTITY();

         COMMIT TRAN
      END

      -- =============================================
      -- UPDATE (U)
      -- =============================================
      IF @i_operacion = 'U'
      BEGIN
         BEGIN TRAN

         IF @i_id IS NULL
         BEGIN
            SET @w_nro_error = 50004;
            RAISERROR('Error de validación', 16, 1);
         END
         
         IF NOT EXISTS (SELECT 1 FROM dbo.Clientes WHERE Id = @i_id AND Activo = 1)
         BEGIN
            SET @w_nro_error = 50005;
            RAISERROR('Error de validación', 16, 1);
         END
         
         IF @i_mail IS NOT NULL 
            AND EXISTS (SELECT 1 FROM dbo.Clientes WHERE Mail = @i_mail AND Id <> @i_id AND Activo = 1)
         BEGIN
            SET @w_nro_error = 50006;
            RAISERROR('Error de validación', 16, 1);
         END
         
         UPDATE dbo.Clientes
         SET Nombre = ISNULL(LTRIM(RTRIM(@i_nombre)), Nombre),
             Mail   = ISNULL(LTRIM(RTRIM(@i_mail)), Mail)
         WHERE Id = @i_id;

         SELECT Id, Nombre, Mail, Activo, FechaAlta
         FROM dbo.Clientes
         WHERE Id = @i_id;

         COMMIT TRAN
      END

      -- =============================================
      -- DELETE (D)
      -- =============================================
      IF @i_operacion = 'D'
      BEGIN
         BEGIN TRAN

         IF @i_id IS NULL
         BEGIN
            SET @w_nro_error = 50007;
            RAISERROR('Error de validación', 16, 1);
         END
         
         IF NOT EXISTS (SELECT 1 FROM dbo.Clientes WHERE Id = @i_id)
         BEGIN
            SET @w_nro_error = 50005;
            RAISERROR('Error de validación', 16, 1);
         END
         
         IF EXISTS (SELECT 1 FROM dbo.Clientes WHERE Id = @i_id AND Activo = 0)
         BEGIN
            SET @w_nro_error = 50008;
            RAISERROR('Error de validación', 16, 1);
         END
         
         UPDATE dbo.Clientes
         SET Activo = 0
         WHERE Id = @i_id;

         SELECT Id, Nombre, Mail, Activo, FechaAlta
         FROM dbo.Clientes
         WHERE Id = @i_id;

         COMMIT TRAN
      END

   END TRY
   BEGIN CATCH
      IF @@TRANCOUNT > 0
         ROLLBACK TRAN;

      IF @w_nro_error = 0
         SET @w_nro_error = ERROR_NUMBER();
      
      SELECT @w_desc_error = Descripcion 
      FROM dbo.Errores 
      WHERE NroError = @w_nro_error;
      
      IF @w_desc_error = '' OR @w_desc_error IS NULL
         SET @w_desc_error = ERROR_MESSAGE();
      
      INSERT INTO dbo.LogErrores (Fecha, NombreSP, Operacion, NroError, MensajeError, Usuario)
      VALUES (@w_fecha_actual, @w_nombre_sp, @i_operacion, @w_nro_error, @w_desc_error, SYSTEM_USER);
      
   END CATCH
   
   RETURN @w_nro_error;
END
GO

PRINT 'SP sp_Clientes_ABM creado correctamente.';
GO