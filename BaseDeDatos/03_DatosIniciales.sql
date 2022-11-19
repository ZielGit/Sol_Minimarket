-- 03: datos iniciales necesarios para usar el sistema.
-- Cada tabla se llena solo si está vacía.
USE BD_MINIMARKET;
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_ALMACENES)
BEGIN
    SET IDENTITY_INSERT dbo.TB_ALMACENES ON;
    INSERT INTO dbo.TB_ALMACENES (codigo_al, descripcion_al, estado)
    VALUES
        (1, N'ALMACÉN PRINCIPAL', 1),
        (2, N'ALMACÉN SECUNDARIO', 1),
        (3, N'ALMACÉN TEMPORAL', 1);
    SET IDENTITY_INSERT dbo.TB_ALMACENES OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_CATEGORIAS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_CATEGORIAS ON;
    INSERT INTO dbo.TB_CATEGORIAS (codigo_ca, descripcion_ca, estado)
    VALUES
        (1, N'ABARROTES', 1),
        (2, N'BEBIDAS NO ALCOHÓLICAS', 1),
        (3, N'BEBIDAS ALCOHÓLICAS', 1),
        (4, N'GOLOSINAS', 1),
        (5, N'OTROS', 1);
    SET IDENTITY_INSERT dbo.TB_CATEGORIAS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_MARCAS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_MARCAS ON;
    INSERT INTO dbo.TB_MARCAS (codigo_ma, descripcion_ma, estado)
    VALUES
        (1, N'GENÉRICA', 1),
        (2, N'GLORIA', 1),
        (3, N'LAIVE', 1);
    SET IDENTITY_INSERT dbo.TB_MARCAS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_UNIDADES_MEDIDAS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_UNIDADES_MEDIDAS ON;
    INSERT INTO dbo.TB_UNIDADES_MEDIDAS (codigo_um, abreviatura_um, descripcion_um, estado)
    VALUES
        (1, N'UN', N'UNIDADES', 1),
        (2, N'KG', N'KILOGRAMOS', 1),
        (3, N'LT', N'LITROS', 1),
        (4, N'MT', N'METROS', 1),
        (5, N'CJ', N'CAJAS', 1);
    SET IDENTITY_INSERT dbo.TB_UNIDADES_MEDIDAS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_RUBROS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_RUBROS ON;
    INSERT INTO dbo.TB_RUBROS (codigo_ru, descripcion_ru, estado)
    VALUES
        (1, N'ABARROTES', 1),
        (2, N'LICORERIAS', 1),
        (3, N'VERDURAS', 1);
    SET IDENTITY_INSERT dbo.TB_RUBROS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_SEXOS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_SEXOS ON;
    INSERT INTO dbo.TB_SEXOS (codigo_sx, descripcion_sx, estado)
    VALUES
        (0, N'NO DEFINIDO', 1),
        (1, N'MASCULINO', 1),
        (2, N'FEMENINO', 1);
    SET IDENTITY_INSERT dbo.TB_SEXOS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_TIPOS_DOCUMENTOS_PV_CL)
BEGIN
    SET IDENTITY_INSERT dbo.TB_TIPOS_DOCUMENTOS_PV_CL ON;
    INSERT INTO dbo.TB_TIPOS_DOCUMENTOS_PV_CL (codigo_tdpc, descripcion_tdpc, estado)
    VALUES
        (0, N'SIN DOCUMENTO', 1),
        (1, N'DNI', 1),
        (2, N'RUC', 1);
    SET IDENTITY_INSERT dbo.TB_TIPOS_DOCUMENTOS_PV_CL OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_TIPOS_DOCUMENTOS_EMITIR)
BEGIN
    SET IDENTITY_INSERT dbo.TB_TIPOS_DOCUMENTOS_EMITIR ON;
    INSERT INTO dbo.TB_TIPOS_DOCUMENTOS_EMITIR (codigo_tde, descripcion_tde, estado)
    VALUES
        (0, N'SIN DOCUMENTO', 1),
        (1, N'BOLETA', 1),
        (2, N'FACTURA', 1);
    SET IDENTITY_INSERT dbo.TB_TIPOS_DOCUMENTOS_EMITIR OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_DEPARTAMENTOS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_DEPARTAMENTOS ON;
    INSERT INTO dbo.TB_DEPARTAMENTOS (codigo_de, descripcion_de, estado)
    VALUES
        (1, N'ICA', 1),
        (2, N'LIMA', 1),
        (3, N'AREQUIPA', 1);
    SET IDENTITY_INSERT dbo.TB_DEPARTAMENTOS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_PROVINCIAS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_PROVINCIAS ON;
    INSERT INTO dbo.TB_PROVINCIAS (codigo_po, descripcion_po, codigo_de, estado)
    VALUES
        (1, N'ICA', 1, 1),
        (2, N'PISCO', 1, 1),
        (4, N'CHINCHA', 1, 1);
    SET IDENTITY_INSERT dbo.TB_PROVINCIAS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_DISTRITOS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_DISTRITOS ON;
    INSERT INTO dbo.TB_DISTRITOS (codigo_di, descripcion_di, codigo_po, estado)
    VALUES
        (1, N'CHINCHA ALTA', 4, 1),
        (2, N'CHINCHA BAJA', 4, 1),
        (3, N'GROCIO PRADO', 4, 1),
        (4, N'SUNAMPE', 4, 1),
        (5, N'PUEBLO NUEVO', 4, 1);
    SET IDENTITY_INSERT dbo.TB_DISTRITOS OFF;
END
GO

-- Usuario inicial. Cambie la contraseña después del primer ingreso.
IF NOT EXISTS (SELECT 1 FROM dbo.TB_USUARIOS)
    INSERT INTO dbo.TB_USUARIOS (login_us, password_us, nombres_us, cargo_us, admin, estado)
    VALUES (N'ADMIN', N'Admin123', N'ADMINISTRADOR', N'ADMINISTRADOR', 1, 1);
GO
