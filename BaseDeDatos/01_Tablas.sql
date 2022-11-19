-- 01: base de datos, tablas, relaciones y tipos. No borra nada: solo crea lo que no existe.
USE master;
GO
IF DB_ID(N'BD_MINIMARKET') IS NULL
    CREATE DATABASE BD_MINIMARKET COLLATE Modern_Spanish_CI_AS;
GO
USE BD_MINIMARKET;
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.TB_ALMACENES', N'U') IS NULL
    CREATE TABLE dbo.TB_ALMACENES (
        codigo_al int IDENTITY(1,1) NOT NULL,
        descripcion_al varchar(50) NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_ALMACENES PRIMARY KEY CLUSTERED (codigo_al)
    );
GO

IF OBJECT_ID(N'dbo.TB_CATEGORIAS', N'U') IS NULL
    CREATE TABLE dbo.TB_CATEGORIAS (
        codigo_ca int IDENTITY(1,1) NOT NULL,
        descripcion_ca varchar(40) NULL,
        estado bit NOT NULL,
        CONSTRAINT PK_TB_CATEGORIAS PRIMARY KEY CLUSTERED (codigo_ca)
    );
GO

IF OBJECT_ID(N'dbo.TB_MARCAS', N'U') IS NULL
    CREATE TABLE dbo.TB_MARCAS (
        codigo_ma int IDENTITY(1,1) NOT NULL,
        descripcion_ma varchar(40) NULL,
        estado bit NOT NULL,
        CONSTRAINT PK_TB_MARCAS PRIMARY KEY CLUSTERED (codigo_ma)
    );
GO

IF OBJECT_ID(N'dbo.TB_UNIDADES_MEDIDAS', N'U') IS NULL
    CREATE TABLE dbo.TB_UNIDADES_MEDIDAS (
        codigo_um int IDENTITY(1,1) NOT NULL,
        abreviatura_um varchar(3) NULL,
        descripcion_um varchar(20) NULL,
        estado bit NOT NULL,
        CONSTRAINT PK_TB_UNIDADES_MEDIDAS PRIMARY KEY CLUSTERED (codigo_um)
    );
GO

IF OBJECT_ID(N'dbo.TB_RUBROS', N'U') IS NULL
    CREATE TABLE dbo.TB_RUBROS (
        codigo_ru int IDENTITY(1,1) NOT NULL,
        descripcion_ru varchar(60) NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_RUBROS PRIMARY KEY CLUSTERED (codigo_ru)
    );
GO

IF OBJECT_ID(N'dbo.TB_SEXOS', N'U') IS NULL
    CREATE TABLE dbo.TB_SEXOS (
        codigo_sx int IDENTITY(0,1) NOT NULL,
        descripcion_sx varchar(20) NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_SEXOS PRIMARY KEY CLUSTERED (codigo_sx)
    );
GO

IF OBJECT_ID(N'dbo.TB_TIPOS_DOCUMENTOS_PV_CL', N'U') IS NULL
    CREATE TABLE dbo.TB_TIPOS_DOCUMENTOS_PV_CL (
        codigo_tdpc int IDENTITY(0,1) NOT NULL,
        descripcion_tdpc varchar(30) NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_TIPOS_DOCUMENTOS_PV_CL PRIMARY KEY CLUSTERED (codigo_tdpc)
    );
GO

IF OBJECT_ID(N'dbo.TB_TIPOS_DOCUMENTOS_EMITIR', N'U') IS NULL
    CREATE TABLE dbo.TB_TIPOS_DOCUMENTOS_EMITIR (
        codigo_tde int IDENTITY(0,1) NOT NULL,
        descripcion_tde varchar(30) NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_TIPOS_DOCUMENTOS_EMITIR PRIMARY KEY CLUSTERED (codigo_tde)
    );
GO

IF OBJECT_ID(N'dbo.TB_DEPARTAMENTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_DEPARTAMENTOS (
        codigo_de int IDENTITY(1,1) NOT NULL,
        descripcion_de varchar(100) NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_DEPARTAMENTOS PRIMARY KEY CLUSTERED (codigo_de)
    );
GO

IF OBJECT_ID(N'dbo.TB_PROVINCIAS', N'U') IS NULL
    CREATE TABLE dbo.TB_PROVINCIAS (
        codigo_po int IDENTITY(1,1) NOT NULL,
        descripcion_po nchar(100) NULL,
        codigo_de int NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_PROVINCIAS PRIMARY KEY CLUSTERED (codigo_po)
    );
GO

IF OBJECT_ID(N'dbo.TB_DISTRITOS', N'U') IS NULL
    CREATE TABLE dbo.TB_DISTRITOS (
        codigo_di int IDENTITY(1,1) NOT NULL,
        descripcion_di varchar(100) NULL,
        codigo_po int NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_DISTRITOS PRIMARY KEY CLUSTERED (codigo_di)
    );
GO

IF OBJECT_ID(N'dbo.TB_USUARIOS', N'U') IS NULL
    CREATE TABLE dbo.TB_USUARIOS (
        codigo_us int IDENTITY(1,1) NOT NULL,
        login_us varchar(20) NULL,
        password_us varchar(20) NULL,
        nombres_us varchar(100) NULL,
        cargo_us varchar(50) NULL,
        admin bit NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_USUARIOS PRIMARY KEY CLUSTERED (codigo_us)
    );
GO

IF OBJECT_ID(N'dbo.TB_CLIENTES', N'U') IS NULL
    CREATE TABLE dbo.TB_CLIENTES (
        codigo_cl int IDENTITY(1,1) NOT NULL,
        codigo_tdpc int NULL,
        nrodocumento_cl varchar(20) NULL,
        razon_social_cl varchar(150) NULL,
        nombres varchar(100) NULL,
        apellidos varchar(100) NULL,
        codigo_sx int NULL,
        codigo_ru int NULL,
        email_cl varchar(150) NULL,
        telefono_cl varchar(20) NULL,
        movil_cl varchar(20) NULL,
        direccion_cl text NULL,
        codigo_di int NULL,
        observacion_cl text NULL,
        fecha_crea datetime NULL,
        fecha_modifica datetime NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_CLIENTES PRIMARY KEY CLUSTERED (codigo_cl)
    );
GO

IF OBJECT_ID(N'dbo.TB_PROVEEDORES', N'U') IS NULL
    CREATE TABLE dbo.TB_PROVEEDORES (
        codigo_pv int IDENTITY(1,1) NOT NULL,
        codigo_tdpc int NULL,
        nrodocumento_pv varchar(20) NULL,
        razon_social_pv varchar(150) NULL,
        nombres varchar(100) NULL,
        apellidos varchar(100) NULL,
        codigo_sx int NULL,
        codigo_ru int NULL,
        email_pv varchar(150) NULL,
        telefono_pv varchar(20) NULL,
        movil_pv varchar(20) NULL,
        direccion_pv text NULL,
        codigo_di int NULL,
        observacion_pv text NULL,
        fecha_crea datetime NULL,
        fecha_modifica datetime NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_PROVEEDORES PRIMARY KEY CLUSTERED (codigo_pv)
    );
GO

IF OBJECT_ID(N'dbo.TB_PRODUCTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_PRODUCTOS (
        codigo_pr int IDENTITY(1,1) NOT NULL,
        descripcion_pr varchar(100) NULL,
        codigo_ma int NULL,
        codigo_um int NOT NULL,
        codigo_ca int NOT NULL,
        stock_min decimal(10,2) NULL,
        stock_max decimal(10,2) NULL,
        pu_venta decimal(10,2) NULL,
        fecha_crea datetime NULL,
        fecha_modifica datetime NULL,
        estado bit NOT NULL,
        CONSTRAINT PK_TB_PRODUCTOS PRIMARY KEY CLUSTERED (codigo_pr)
    );
GO

IF OBJECT_ID(N'dbo.TB_STOCK_PRODUCTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_STOCK_PRODUCTOS (
        codigo_pr int NULL,
        codigo_al int NULL,
        stock_actual decimal(10,2) NULL,
        pu_compra decimal(10,2) NULL
    );
GO

IF OBJECT_ID(N'dbo.TB_ENC_ENTRADA_PRODUCTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_ENC_ENTRADA_PRODUCTOS (
        codigo_ep int IDENTITY(1,1) NOT NULL,
        codigo_tde int NULL,
        nrodocumento_ep varchar(30) NULL,
        codigo_pv int NULL,
        fecha_ep date NULL,
        codigo_al int NULL,
        observacion_ep text NULL,
        subtotal decimal(10,2) NULL,
        igv decimal(10,2) NULL,
        total_importe decimal(10,2) NULL,
        fecha_crea datetime NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_ENC_ENTRADA_PRODUCTOS PRIMARY KEY CLUSTERED (codigo_ep)
    );
GO

IF OBJECT_ID(N'dbo.TB_DET_ENTRADA_PRODUCTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_DET_ENTRADA_PRODUCTOS (
        codigo_ep int NULL,
        codigo_pr int NULL,
        cantidad decimal(10,2) NULL,
        pu_compra decimal(10,2) NULL,
        total decimal(10,2) NULL
    );
GO

IF OBJECT_ID(N'dbo.TB_ENC_SALIDA_PRODUCTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_ENC_SALIDA_PRODUCTOS (
        codigo_sp int IDENTITY(1,1) NOT NULL,
        codigo_tde int NULL,
        nrodocumento_sp varchar(30) NULL,
        codigo_cl int NULL,
        nrodocumento_cl varchar(20) NULL,
        razon_social_cl varchar(150) NULL,
        fecha_sp date NULL,
        observacion_sp text NULL,
        subtotal decimal(10,2) NULL,
        igv decimal(10,2) NULL,
        total_importe decimal(10,2) NULL,
        fecha_crea datetime NULL,
        estado bit NULL,
        CONSTRAINT PK_TB_ENC_SALIDA_PRODUCTOS PRIMARY KEY CLUSTERED (codigo_sp)
    );
GO

IF OBJECT_ID(N'dbo.TB_DET_SALIDA_PRODUCTOS', N'U') IS NULL
    CREATE TABLE dbo.TB_DET_SALIDA_PRODUCTOS (
        codigo_sp int NULL,
        codigo_pr int NULL,
        cantidad decimal(10,2) NULL,
        pu_venta decimal(10,2) NULL,
        total decimal(10,2) NULL
    );
GO

-- Relaciones
IF OBJECT_ID(N'dbo.FK_TB_DET_ENTRADA_PRODUCTOS_TB_ENC_ENTRADA_PRODUCTOS', N'F') IS NULL
    ALTER TABLE dbo.TB_DET_ENTRADA_PRODUCTOS ADD CONSTRAINT FK_TB_DET_ENTRADA_PRODUCTOS_TB_ENC_ENTRADA_PRODUCTOS
        FOREIGN KEY (codigo_ep) REFERENCES dbo.TB_ENC_ENTRADA_PRODUCTOS (codigo_ep);
GO
IF OBJECT_ID(N'dbo.FK_TB_DET_SALIDA_PRODUCTOS_TB_ENC_SALIDA_PRODUCTOS', N'F') IS NULL
    ALTER TABLE dbo.TB_DET_SALIDA_PRODUCTOS ADD CONSTRAINT FK_TB_DET_SALIDA_PRODUCTOS_TB_ENC_SALIDA_PRODUCTOS
        FOREIGN KEY (codigo_sp) REFERENCES dbo.TB_ENC_SALIDA_PRODUCTOS (codigo_sp);
GO
IF OBJECT_ID(N'dbo.FK_TB_DISTRITOS_TB_PROVINCIAS', N'F') IS NULL
    ALTER TABLE dbo.TB_DISTRITOS ADD CONSTRAINT FK_TB_DISTRITOS_TB_PROVINCIAS
        FOREIGN KEY (codigo_po) REFERENCES dbo.TB_PROVINCIAS (codigo_po);
GO
IF OBJECT_ID(N'dbo.FK_TB_ENC_ENTRADA_PRODUCTOS_TB_ALMACENES', N'F') IS NULL
    ALTER TABLE dbo.TB_ENC_ENTRADA_PRODUCTOS ADD CONSTRAINT FK_TB_ENC_ENTRADA_PRODUCTOS_TB_ALMACENES
        FOREIGN KEY (codigo_al) REFERENCES dbo.TB_ALMACENES (codigo_al);
GO
IF OBJECT_ID(N'dbo.FK_TB_ENC_ENTRADA_PRODUCTOS_TB_PROVEEDORES', N'F') IS NULL
    ALTER TABLE dbo.TB_ENC_ENTRADA_PRODUCTOS ADD CONSTRAINT FK_TB_ENC_ENTRADA_PRODUCTOS_TB_PROVEEDORES
        FOREIGN KEY (codigo_pv) REFERENCES dbo.TB_PROVEEDORES (codigo_pv);
GO
IF OBJECT_ID(N'dbo.FK_TB_ENC_ENTRADA_PRODUCTOS_TB_TIPOS_DOCUMENTOS_EMITIR', N'F') IS NULL
    ALTER TABLE dbo.TB_ENC_ENTRADA_PRODUCTOS ADD CONSTRAINT FK_TB_ENC_ENTRADA_PRODUCTOS_TB_TIPOS_DOCUMENTOS_EMITIR
        FOREIGN KEY (codigo_tde) REFERENCES dbo.TB_TIPOS_DOCUMENTOS_EMITIR (codigo_tde);
GO
IF OBJECT_ID(N'dbo.FK_TB_ENC_SALIDA_PRODUCTOS_TB_CLIENTES', N'F') IS NULL
    ALTER TABLE dbo.TB_ENC_SALIDA_PRODUCTOS ADD CONSTRAINT FK_TB_ENC_SALIDA_PRODUCTOS_TB_CLIENTES
        FOREIGN KEY (codigo_cl) REFERENCES dbo.TB_CLIENTES (codigo_cl);
GO
IF OBJECT_ID(N'dbo.FK_TB_PRODUCTOS_TB_CATEGORIAS', N'F') IS NULL
    ALTER TABLE dbo.TB_PRODUCTOS ADD CONSTRAINT FK_TB_PRODUCTOS_TB_CATEGORIAS
        FOREIGN KEY (codigo_ca) REFERENCES dbo.TB_CATEGORIAS (codigo_ca);
GO
IF OBJECT_ID(N'dbo.FK_TB_PRODUCTOS_TB_MARCAS', N'F') IS NULL
    ALTER TABLE dbo.TB_PRODUCTOS ADD CONSTRAINT FK_TB_PRODUCTOS_TB_MARCAS
        FOREIGN KEY (codigo_ma) REFERENCES dbo.TB_MARCAS (codigo_ma);
GO
IF OBJECT_ID(N'dbo.FK_TB_PRODUCTOS_TB_UNIDADES_MEDIDAS', N'F') IS NULL
    ALTER TABLE dbo.TB_PRODUCTOS ADD CONSTRAINT FK_TB_PRODUCTOS_TB_UNIDADES_MEDIDAS
        FOREIGN KEY (codigo_um) REFERENCES dbo.TB_UNIDADES_MEDIDAS (codigo_um);
GO
IF OBJECT_ID(N'dbo.FK_TB_PROVEEDORES_TB_DISTRITOS', N'F') IS NULL
    ALTER TABLE dbo.TB_PROVEEDORES ADD CONSTRAINT FK_TB_PROVEEDORES_TB_DISTRITOS
        FOREIGN KEY (codigo_di) REFERENCES dbo.TB_DISTRITOS (codigo_di);
GO
IF OBJECT_ID(N'dbo.FK_TB_PROVEEDORES_TB_RUBROS', N'F') IS NULL
    ALTER TABLE dbo.TB_PROVEEDORES ADD CONSTRAINT FK_TB_PROVEEDORES_TB_RUBROS
        FOREIGN KEY (codigo_ru) REFERENCES dbo.TB_RUBROS (codigo_ru);
GO
IF OBJECT_ID(N'dbo.FK_TB_PROVEEDORES_TB_SEXOS', N'F') IS NULL
    ALTER TABLE dbo.TB_PROVEEDORES ADD CONSTRAINT FK_TB_PROVEEDORES_TB_SEXOS
        FOREIGN KEY (codigo_sx) REFERENCES dbo.TB_SEXOS (codigo_sx);
GO
IF OBJECT_ID(N'dbo.FK_TB_PROVEEDORES_TB_TIPOS_DOCUMENTOS_PV_CL', N'F') IS NULL
    ALTER TABLE dbo.TB_PROVEEDORES ADD CONSTRAINT FK_TB_PROVEEDORES_TB_TIPOS_DOCUMENTOS_PV_CL
        FOREIGN KEY (codigo_tdpc) REFERENCES dbo.TB_TIPOS_DOCUMENTOS_PV_CL (codigo_tdpc);
GO
IF OBJECT_ID(N'dbo.FK_TB_PROVINCIAS_TB_DEPARTAMENTOS', N'F') IS NULL
    ALTER TABLE dbo.TB_PROVINCIAS ADD CONSTRAINT FK_TB_PROVINCIAS_TB_DEPARTAMENTOS
        FOREIGN KEY (codigo_de) REFERENCES dbo.TB_DEPARTAMENTOS (codigo_de);
GO
IF OBJECT_ID(N'dbo.FK_TB_STOCK_PRODUCTOS_TB_ALMACENES', N'F') IS NULL
    ALTER TABLE dbo.TB_STOCK_PRODUCTOS ADD CONSTRAINT FK_TB_STOCK_PRODUCTOS_TB_ALMACENES
        FOREIGN KEY (codigo_al) REFERENCES dbo.TB_ALMACENES (codigo_al);
GO
IF OBJECT_ID(N'dbo.FK_TB_STOCK_PRODUCTOS_TB_PRODUCTOS', N'F') IS NULL
    ALTER TABLE dbo.TB_STOCK_PRODUCTOS ADD CONSTRAINT FK_TB_STOCK_PRODUCTOS_TB_PRODUCTOS
        FOREIGN KEY (codigo_pr) REFERENCES dbo.TB_PRODUCTOS (codigo_pr);
GO

-- Tipos de tabla usados por USP_Guardar_ep y USP_Guardar_sp
IF TYPE_ID(N'dbo.Ty_detalle_ep') IS NULL
    CREATE TYPE dbo.Ty_detalle_ep AS TABLE (
        descripcion_pr varchar(100) NULL,
        descripcion_ma varchar(40) NULL,
        descripcion_um varchar(20) NULL,
        cantidad decimal(10,2) NULL,
        pu_compra decimal(10,2) NULL,
        total decimal(10,2) NULL,
        codigo_pr int NULL
    );
GO

IF TYPE_ID(N'dbo.Ty_detalle_sp') IS NULL
    CREATE TYPE dbo.Ty_detalle_sp AS TABLE (
        descripcion_pr varchar(100) NULL,
        descripcion_ma varchar(40) NULL,
        descripcion_um varchar(20) NULL,
        cantidad decimal(10,2) NULL,
        pu_venta decimal(10,2) NULL,
        total decimal(10,2) NULL,
        codigo_pr int NULL
    );
GO
