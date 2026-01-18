# 📦 Stored Procedure ABM Genérico (Patrón Legacy / Bancario)

## 📌 Descripción

Este repositorio contiene un **Stored Procedure para SQL Server** que implementa un **ABM completo (Alta, Baja lógica, Modificación y Consulta)** utilizando un **patrón ampliamente usado en sistemas legacy y bancarios**.

El SP centraliza la lógica de acceso a datos y validaciones básicas de negocio en una única interfaz, facilitando su consumo desde cualquier tecnología (backend, frontend, batch, ETL, etc.).

Se incluye un **ejemplo funcional con una entidad `Clientes`**, fácilmente adaptable a cualquier otra tabla de dominio simple.

## 🎯 Objetivo del proyecto

El objetivo del proyecto es ofrecer una base reutilizable, clara y exstensible, especialmente útil en entornos donde:

- El acceso a datos se centraliza en Stored Procedures
- Se prioriza la validación a nivel base de datos
- Se trabaja con dominios simples o moderados

⚠️ Este proyecto no busca cubrir reglas de negocio complejas ni reemplazar lógica de dominio avanzada. Está pensado como fundación técnica, no como solución universal.

## 🧠 Patrón utilizado

- Stored Procedure único con **operaciones parametrizadas**
- Validaciones de negocio centralizadas
- Manejo de transacciones explícitas
- Control de errores por código
- Logging de errores
- Baja lógica (soft delete)
- Reejecutable

Patrón común en:
- Bancos
- Core financieros
- Sistemas legacy
- Backends de alto volumen

## ⚙️ Operaciones soportadas

| Operación | Código | Descripción |
|-----------|--------|-------------|
| Select   | `S`   | Obtiene uno o varios registros |
| Insert   | `I`   | Alta con validaciones |
| Update   | `U`   | Modificación  |
| Delete   | `D`   | Baja lógica |

## 🗂️ Ejemplo incluido: Clientes

### Tabla de ejemplo

```sql
Clientes(
   Id        INT PRIMARY KEY,
   Nombre    NVARCHAR(100),
   Mail      NVARCHAR(150),
   Activo    BIT,
   FechaAlta DATETIME
)
```

El dominio puede adaptarse fácilmente a otras tablas similares (Productos, Usuarios, Proveedores, etc.).

## 🔁 Reejecución segura

El Stored Procedure puede ejecutarse múltiples veces sin errores:

```sql
IF OBJECT_ID('dbo.sp_Clientes_ABM', 'P') IS NOT NULL
   DROP PROCEDURE dbo.sp_Clientes_ABM;
```

Ideal para:

- Deploys
- Pipelines
- Versionado de base de datos

## 🧪 Manejo de errores

- Códigos de error personalizados
- Tabla `Errores` para mensajes de negocio
- Tabla `LogErrores` para auditoría
- `TRY / CATCH` con rollback automático
- `RETURN` con código de error final

## ❌ Qué NO cubre (importante)

Este SP no intenta resolver:

- Reglas de negocio complejas
- Relaciones entre múltiples tablas
- Auditoría avanzada (históricos, tracking de cambios)
- Manejo de transacciones distribuidas
- Seguridad por rol o usuario

## 🧩 ¿Por qué es genérico?

El valor del proyecto está en el patrón, no en el dominio `Clientes`. Este enfoque es útil cuando:

- Se repiten ABMs similares en muchas tablas
- Se requiere estandarizar validaciones
- Se busca reducir duplicación de código

Cada equipo puede:

- Ajustar validaciones
- Cambiar campos
- Adaptar la tabla base

## 👨‍💻 Autor

Proyecto desarrollado por Franco Herrera como recurso práctico para SQL Server.
Si este código te resultó útil y querés apoyar la creación de más recursos técnicos, podés invitarme un cafecito ☕

## 📜 Licencia / Uso

Este proyecto se distribuye bajo una licencia open-source. Ver el archivo **LICENSE** para más información.
No se garantiza compatibilidad con reglas de negocio complejas sin modificaciones adicionales.