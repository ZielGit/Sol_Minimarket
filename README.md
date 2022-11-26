# Sistema de MiniMarket

Aplicación de escritorio para Windows que administra un minimarket: productos,
stock por almacén, compras, ventas, clientes, proveedores y reportes.

## Funcionalidades

| Módulo | Opciones | Administrador | Usuario |
|---|---|:---:|:---:|
| Procesos | Entrada de productos (compras) y salida de productos (ventas) | Sí | Sí |
| Reportes | Compras y ventas por producto, detalladas y acumuladas | Sí | Sí |
| Datos maestros | Productos, marcas, unidades de medida, categorías, almacenes, clientes, proveedores, rubros, distritos, provincias y departamentos | Sí | No |
| Sistemas | Usuarios del sistema | Sí | No |

- **Datos maestros:** permiten buscar, crear, actualizar, eliminar e imprimir un listado.
- **Compras:** aumentan el stock del almacén elegido y actualizan el precio de compra.
- **Ventas:** descuentan el stock del almacén principal (código 1) y muestran el
  comprobante para imprimir.
- **Anulaciones:** anular una compra o una venta revierte su efecto en el stock.
- **IGV:** se calcula con una tasa del 18 %, incluida en los precios.
- **Eliminaciones:** son lógicas. El registro queda inactivo (`estado = 0`), no se borra.

## Tecnologías

| Componente | Versión |
|---|---|
| C# / .NET Framework | 4.7.2 |
| Windows Forms | Incluido en .NET Framework |
| SQL Server | 2017 o superior (probado en 2022) |
| ADO.NET (`System.Data.SqlClient`) | Incluido en .NET Framework |
| FontAwesome.Sharp | 6.1.1 |
| ReportViewer WinForms (reportes RDLC) | 150.1484.0 |
| Microsoft.SqlServer.Types | 14.0.314.76 |

## Arquitectura

La solución usa cuatro capas. El acceso a datos se hace con procedimientos almacenados.

```
Presentación  →  Negocio  →  Datos  →  SQL Server
       └────────────┴──────────┴──→  Entidades
```

| Carpeta | Contenido |
|---|---|
| `Sol_Minimarket.Presentacion` | Formularios, reportes y punto de entrada |
| `Sol_Minimarket.Negocio` | Clases `N_*`, intermediarias entre Presentación y Datos |
| `Sol_Minimarket.Datos` | Clases `D_*` y conexión a SQL Server |
| `Sol_Minimarket.Entidades` | Clases `E_*` con los datos de cada entidad |
| `BaseDeDatos` | Scripts SQL para crear la base |

## Requisitos

- Windows.
- Visual Studio 2022 o superior con la carga de trabajo **Desarrollo de escritorio de .NET**.
- Paquete de compatibilidad (targeting pack) de .NET Framework 4.7.2.
- Extensión [Microsoft RDLC Report Designer 2022](https://marketplace.visualstudio.com/items?itemName=ProBITools.MicrosoftRdlcReportDesignerforVisualStudio2022)
  para ver y editar el diseño de los informes (`.rdlc`) en Visual Studio. No hace falta
  para compilar ni para ver los informes desde la aplicación.
- SQL Server 2017 o superior.
- Un cliente SQL, como DBeaver o SQL Server Management Studio.

## Instalación

1. **Clonar el repositorio**

   ```bash
   git clone https://github.com/ZielGit/Sol_Minimarket.git
   ```

2. **Crear la base de datos** con los scripts de `BaseDeDatos`, como se explica en
   [Base de datos](#base-de-datos).

3. **Configurar la conexión.** Hay que cambiar el servidor, el usuario y la contraseña
   en dos archivos, con los mismos valores:

   | Archivo | Se usa para |
   |---|---|
   | `Sol_Minimarket.Datos/Conexion.cs` | Las operaciones del sistema |
   | `Sol_Minimarket.Presentacion/App.config` | Los reportes |

   Ejemplos de servidor: `localhost`, `localhost,1433` o `localhost\SQLEXPRESS`.
   En `Conexion.cs` la barra invertida se escribe doble: `localhost\\SQLEXPRESS`.

4. **Abrir `Sol_Minimarket.sln`** en Visual Studio y restaurar los paquetes NuGet
   (clic derecho en la solución → **Restaurar paquetes NuGet**).

5. **Compilar y ejecutar.** Marcar `Sol_Minimarket.Presentacion` como proyecto de
   inicio y presionar `F5`.

6. **Iniciar sesión** con el usuario inicial `ADMIN` y la contraseña `Admin123`.
   Cambiar la contraseña después del primer ingreso.

## Base de datos

La base se llama `BD_MINIMARKET`. Ejecutar los scripts de `BaseDeDatos` en este orden:

| Script | Contenido |
|---|---|
| `01_Tablas.sql` | Crea la base, las tablas, las relaciones y los tipos de tabla |
| `02_Procedimientos.sql` | Procedimientos almacenados |
| `03_DatosIniciales.sql` | Catálogos, ubicaciones y usuario inicial |
| `04_DatosPrueba.sql` | Opcional: clientes, proveedores, productos y movimientos ficticios |

Ejecutarlos con `sqlcmd` en PowerShell, desde la raíz del proyecto:

```powershell
$env:SQLCMDPASSWORD = Read-Host "Clave de SQL Server"
foreach ($f in "01_Tablas","02_Procedimientos","03_DatosIniciales","04_DatosPrueba") {
    sqlcmd -S localhost -U sa -C -b -f 65001 -i "BaseDeDatos\$f.sql"
    if ($LASTEXITCODE -ne 0) { "Error en $f"; break }
}
Remove-Item Env:SQLCMDPASSWORD
```

Quitar `"04_DatosPrueba"` si no se quieren los datos de ejemplo.

> **No ejecutar `02_Procedimientos.sql` con DBeaver.** Con su configuración
> predeterminada corta los procedimientos en cada `;` y los guarda incompletos.

Los scripts se pueden volver a ejecutar: no borran datos y solo llenan las tablas
vacías. `02_Procedimientos.sql` actualiza los procedimientos existentes.

## Solución de problemas

| Problema | Qué revisar |
|---|---|
| Faltan referencias a FontAwesome o ReportViewer | Restaurar los paquetes NuGet y recompilar |
| No se ven los diseños de los formularios | Recompilar la solución y volver a abrir el formulario en Visual Studio. VS Code no incluye el diseñador |
| Los archivos `.rdlc` se abren como XML | Instalar la extensión Microsoft RDLC Report Designer (**Extensiones → Administrar extensiones**) y reiniciar Visual Studio |
| El sistema funciona, pero los reportes fallan | La conexión de `App.config` |
| `Login failed for user` | El usuario y la contraseña en ambos archivos de conexión |

## Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo [LICENSE](LICENSE.md) para más detalles.

## Autor

**Frans J. Vilcahuamán Rojas**
- GitHub: [@ZielGit](https://github.com/ZielGit)
- LinkedIn: [in/frans-vilcahuaman](https://www.linkedin.com/in/frans-vilcahuaman/)
