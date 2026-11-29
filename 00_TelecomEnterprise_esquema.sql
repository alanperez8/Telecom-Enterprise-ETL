USE TelecomEnterprise
GO

IF DB_NAME() <> N'TelecomEnterprise' SET NOEXEC ON
GO

--
-- Create table [dbo].[planes]
--
PRINT (N'Create table [dbo].[planes]')
GO
CREATE TABLE dbo.planes (
  id_plan int IDENTITY,
  nombre_plan varchar(100) NULL,
  tipo_servicio varchar(50) NULL,
  precio_mensual decimal(10, 2) NULL,
  PRIMARY KEY CLUSTERED (id_plan)
)
ON [PRIMARY]
GO

SET NOEXEC OFF
GO

USE TelecomEnterprise
GO

IF DB_NAME() <> N'TelecomEnterprise' SET NOEXEC ON
GO

--
-- Create table [dbo].[clientes]
--
PRINT (N'Create table [dbo].[clientes]')
GO
CREATE TABLE dbo.clientes (
  id_cliente int IDENTITY,
  nombre varchar(100) NULL,
  estado varchar(50) NULL,
  fecha_alta date NULL,
  id_plan int NULL,
  estatus varchar(20) NULL,
  PRIMARY KEY CLUSTERED (id_cliente)
)
ON [PRIMARY]
GO

--
-- Create foreign key on table [dbo].[clientes]
--
PRINT (N'Create foreign key on table [dbo].[clientes]')
GO
ALTER TABLE dbo.clientes
  ADD FOREIGN KEY (id_plan) REFERENCES dbo.planes (id_plan)
GO

SET NOEXEC OFF
GO


USE TelecomEnterprise
GO

IF DB_NAME() <> N'TelecomEnterprise' SET NOEXEC ON
GO

--
-- Create table [dbo].[facturas_mensuales]
--
PRINT (N'Create table [dbo].[facturas_mensuales]')
GO
CREATE TABLE dbo.facturas_mensuales (
  id_factura int IDENTITY,
  id_cliente int NULL,
  mes_facturado varchar(7) NULL,
  monto_cobrado decimal(10, 2) NULL,
  pagado int NULL,
  PRIMARY KEY CLUSTERED (id_factura)
)
ON [PRIMARY]
GO

--
-- Create foreign key on table [dbo].[facturas_mensuales]
--
PRINT (N'Create foreign key on table [dbo].[facturas_mensuales]')
GO
ALTER TABLE dbo.facturas_mensuales
  ADD FOREIGN KEY (id_cliente) REFERENCES dbo.clientes (id_cliente)
GO

SET NOEXEC OFF
GO

USE TelecomEnterprise
GO

IF DB_NAME() <> N'TelecomEnterprise' SET NOEXEC ON
GO

--
-- Create table [dbo].[log_consumo_red]
--
PRINT (N'Create table [dbo].[log_consumo_red]')
GO
CREATE TABLE dbo.log_consumo_red (
  id_log bigint IDENTITY,
  id_cliente int NULL,
  fecha_hora datetime NULL,
  megabytes_consumidos float NULL,
  duracion_segundos int NULL,
  id_antena_conexion int NULL,
  tipo_red varchar(20) NULL,
  PRIMARY KEY CLUSTERED (id_log)
)
ON [PRIMARY]
GO

--
-- Create foreign key on table [dbo].[log_consumo_red]
--
PRINT (N'Create foreign key on table [dbo].[log_consumo_red]')
GO
ALTER TABLE dbo.log_consumo_red
  ADD FOREIGN KEY (id_cliente) REFERENCES dbo.clientes (id_cliente)
GO

SET NOEXEC OFF
GO