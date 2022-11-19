-- 04 (OPCIONAL): clientes, proveedores, productos y movimientos ficticios. No usar en producción.
-- Cada tabla se llena solo si está vacía.
USE BD_MINIMARKET;
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_CLIENTES)
BEGIN
    SET IDENTITY_INSERT dbo.TB_CLIENTES ON;
    INSERT INTO dbo.TB_CLIENTES (codigo_cl, codigo_tdpc, nrodocumento_cl, razon_social_cl, nombres, apellidos, codigo_sx, codigo_ru, email_cl, telefono_cl, movil_cl, direccion_cl, codigo_di, observacion_cl, fecha_crea, fecha_modifica, estado)
    VALUES
        (1, 1, N'10101010', N'CLIENTE VARIOS', N'MI NOMBRE', N'MI APELLIDO', 0, 2, N'', N'', N'', N'SIN DIRECCIÓN', 1, N'', '2022-06-24T00:53:16.870', '2022-06-29T07:34:24.680', 1),
        (2, 2, N'20202020201', N'EMPRESA N1', N'', N'', 0, 1, N'', N'', N'', N'MI DIRECCIÓN', 1, N'', '2022-06-29T07:35:40.750', '2022-06-29T07:35:40.750', 1),
        (3, 2, N'30303030301', N'EMPRESA N2', N'', N'', 0, 1, N'', N'', N'', N'MI DIRECCIÓN', 1, N'', '2022-06-29T07:40:30.120', '2022-06-29T07:40:30.120', 1);
    SET IDENTITY_INSERT dbo.TB_CLIENTES OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_PROVEEDORES)
BEGIN
    SET IDENTITY_INSERT dbo.TB_PROVEEDORES ON;
    INSERT INTO dbo.TB_PROVEEDORES (codigo_pv, codigo_tdpc, nrodocumento_pv, razon_social_pv, nombres, apellidos, codigo_sx, codigo_ru, email_pv, telefono_pv, movil_pv, direccion_pv, codigo_di, observacion_pv, fecha_crea, fecha_modifica, estado)
    VALUES
        (1, 1, N'10101010', N'PROVEEDOR DE PRUEBA', N'PROVEEDOR', N'DE PRUEBA', 0, 1, N'proveedor@example.com', N'SIN TELÉFONO', N'', N'MI DIRECCIÓN', 1, N'SIN OBSERVACION', '2022-06-18T13:34:35.657', '2022-06-18T13:49:31.770', 1),
        (2, 2, N'20202020201', N'MI EMPRESA', N'', N'', 0, 3, N'', N'', N'', N'MI DIRECCION', 3, N'', '2022-06-18T13:58:05.630', '2022-06-18T13:58:05.630', 1);
    SET IDENTITY_INSERT dbo.TB_PROVEEDORES OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_PRODUCTOS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_PRODUCTOS ON;
    INSERT INTO dbo.TB_PRODUCTOS (codigo_pr, descripcion_pr, codigo_ma, codigo_um, codigo_ca, stock_min, stock_max, pu_venta, fecha_crea, fecha_modifica, estado)
    VALUES
        (1, N'producto 1', 1, 1, 1, 3.00, 10.00, 2.80, '2022-06-12T14:46:15.337', '2022-06-29T15:22:04.370', 1),
        (2, N'producto 2', 1, 2, 2, 1.00, 5.00, 3.60, '2022-06-12T14:51:15.353', '2022-06-29T15:22:26.353', 1),
        (3, N'producto 3', 2, 2, 4, 2.00, 20.00, 2.50, '2022-06-30T09:21:40.857', '2022-06-30T09:21:40.857', 1);
    SET IDENTITY_INSERT dbo.TB_PRODUCTOS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_STOCK_PRODUCTOS)
BEGIN
    INSERT INTO dbo.TB_STOCK_PRODUCTOS (codigo_pr, codigo_al, stock_actual, pu_compra)
    VALUES
        (1, 1, 2.00, 2.50),
        (1, 2, 0.00, 0.00),
        (1, 3, 0.00, 0.00),
        (2, 1, 8.00, 3.20),
        (2, 2, 0.00, 0.00),
        (2, 3, 0.00, 0.00),
        (3, 1, 3.00, 2.10),
        (3, 2, 0.00, 0.00),
        (3, 3, 0.00, 0.00);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_ENC_ENTRADA_PRODUCTOS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_ENC_ENTRADA_PRODUCTOS ON;
    INSERT INTO dbo.TB_ENC_ENTRADA_PRODUCTOS (codigo_ep, codigo_tde, nrodocumento_ep, codigo_pv, fecha_ep, codigo_al, observacion_ep, subtotal, igv, total_importe, fecha_crea, estado)
    VALUES
        (1, 1, N'BOL-0001', 1, '20220623', 1, N'', 50.34, 9.06, 59.40, '2022-06-23T09:38:29.540', 0),
        (2, 2, N'FAC-0001', 1, '20220623', 1, N'', 27.12, 4.88, 32.00, '2022-06-23T09:43:42.100', 1),
        (3, 1, N'BOL-00035', 1, '20220623', 1, N'', 51.27, 9.23, 60.50, '2022-06-29T15:21:18.283', 1),
        (4, 2, N'FAC-000135', 2, '20220629', 1, N'', 5.34, 0.96, 6.30, '2022-06-30T09:22:39.057', 1);
    SET IDENTITY_INSERT dbo.TB_ENC_ENTRADA_PRODUCTOS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_DET_ENTRADA_PRODUCTOS)
BEGIN
    INSERT INTO dbo.TB_DET_ENTRADA_PRODUCTOS (codigo_ep, codigo_pr, cantidad, pu_compra, total)
    VALUES
        (1, 1, 15.00, 1.20, 18.00),
        (1, 2, 23.00, 1.80, 41.40),
        (2, 2, 10.00, 3.20, 32.00),
        (3, 1, 5.00, 2.50, 12.50),
        (3, 2, 15.00, 3.20, 48.00),
        (4, 3, 3.00, 2.10, 6.30);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_ENC_SALIDA_PRODUCTOS)
BEGIN
    SET IDENTITY_INSERT dbo.TB_ENC_SALIDA_PRODUCTOS ON;
    INSERT INTO dbo.TB_ENC_SALIDA_PRODUCTOS (codigo_sp, codigo_tde, nrodocumento_sp, codigo_cl, nrodocumento_cl, razon_social_cl, fecha_sp, observacion_sp, subtotal, igv, total_importe, fecha_crea, estado)
    VALUES
        (1, 1, N'BOL-0001', 1, N'10101010', N'CLIENTE 01', '20220629', N'', 5.93, 1.07, 7.00, '2022-06-29T07:03:25.570', 0),
        (2, 2, N'FAC-0001', 1, N'10101010', N'CLIENTE 01', '20220629', N'', 11.86, 2.14, 14.00, '2022-06-29T07:14:11.980', 0),
        (3, 1, N'BOL-0002', 1, N'12121212', N'CLIENTE 02', '20220629', N'', 2.97, 0.53, 3.50, '2022-06-29T07:46:19.260', 1),
        (4, 1, N'BOL-0003', 3, N'30303030301', N'EMPRESA N2', '20220629', N'', 8.90, 1.60, 10.50, '2022-06-29T13:44:17.517', 1),
        (5, 1, N'BOL-0004', 2, N'20202020201', N'EMPRESA N1', '20220629', N'', 14.83, 2.67, 17.50, '2022-06-29T15:10:24.050', 1),
        (6, 2, N'FAC-0003', 2, N'20202020201', N'EMPRESA N1', '20220629', N'', 2.97, 0.53, 3.50, '2022-06-29T15:16:33.313', 1),
        (7, 1, N'BOL-0007', 3, N'30303030301', N'EMPRESA N2', '20220629', N'', 11.53, 2.07, 13.60, '2022-06-29T15:23:40.397', 1),
        (8, 2, N'FAC-00010', 3, N'30303030301', N'EMPRESA N2', '20220629', N'', 8.47, 1.53, 10.00, '2022-06-29T15:32:21.017', 1),
        (9, 1, N'BOL-000010', 1, N'10101010', N'CLIENTE VARIOS', '20220630', N'', 8.47, 1.53, 10.00, '2022-06-30T11:38:22.747', 1);
    SET IDENTITY_INSERT dbo.TB_ENC_SALIDA_PRODUCTOS OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TB_DET_SALIDA_PRODUCTOS)
BEGIN
    INSERT INTO dbo.TB_DET_SALIDA_PRODUCTOS (codigo_sp, codigo_pr, cantidad, pu_venta, total)
    VALUES
        (1, 2, 2.00, 3.50, 7.00),
        (2, 2, 4.00, 3.50, 14.00),
        (3, 2, 1.00, 3.50, 3.50),
        (4, 2, 3.00, 3.50, 10.50),
        (5, 2, 5.00, 3.50, 17.50),
        (6, 2, 1.00, 3.50, 3.50),
        (7, 1, 1.00, 2.80, 2.80),
        (7, 2, 3.00, 3.60, 10.80),
        (8, 1, 1.00, 2.80, 2.80),
        (8, 2, 2.00, 3.60, 7.20),
        (9, 1, 1.00, 2.80, 2.80),
        (9, 2, 2.00, 3.60, 7.20);
END
GO
