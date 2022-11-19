-- 02: procedimientos almacenados. Se puede volver a ejecutar: actualiza los existentes.
USE BD_MINIMARKET;
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_al   
@nCodigo_al int=0    
as    
update TB_ALMACENES set estado=0 where codigo_al=@nCodigo_al;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_ca
@nCodigo_ca int=0
as
update TB_CATEGORIAS set estado=0 where codigo_ca=@nCodigo_ca;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_cl       
@nCodigo_cl int=0        
as        
update tb_clientes set estado=0 where codigo_cl=@nCodigo_cl;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_de     
@nCodigo_de int=0      
as      
update TB_DEPARTAMENTOS set estado=0 where codigo_de=@nCodigo_de;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_di        
@nCodigo_di int=0          
as          
update tb_distritos set estado=0 where codigo_di=@nCodigo_di;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_ep         
@nCodigo_ep int=0          
as          
update tb_enc_entrada_productos set estado=0 where codigo_ep=@nCodigo_ep; 

-- Actualizar el stock actual por motivo de anulación de entrada  
 update a set a.stock_actual=(a.stock_actual-b.cantidad)  
 from tb_stock_productos             a             
 inner join tb_det_entrada_productos b on a.codigo_pr=b.codigo_pr  
 inner join tb_enc_entrada_productos c on b.codigo_ep=c.codigo_ep and a.codigo_al=c.codigo_al  
 where c.codigo_ep=@nCodigo_ep;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_ma  
@nCodigo_ma int=0  
as  
update TB_MARCAS set estado=0 where codigo_ma=@nCodigo_ma;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_po      
@nCodigo_po int=0        
as        
update TB_PROVINCIAS set estado=0 where codigo_po=@nCodigo_po;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_pr    
@nCodigo_pr int=0    
as    
update TB_PRODUCTOS set estado=0 where codigo_pr=@nCodigo_pr;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_pv     
@nCodigo_pv int=0      
as      
update TB_PROVEEDORES set estado=0 where codigo_pv=@nCodigo_pv;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_ru    
@nCodigo_ru int=0    
as    
update TB_RUBROS set estado=0 where codigo_ru=@nCodigo_ru;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_sp           
@nCodigo_sp int=0            
as            
update tb_enc_salida_productos set estado=0 where codigo_sp=@nCodigo_sp;   
  
-- Actualizar el stock actual por motivo de anulación de entrada    
 update a set a.stock_actual=(a.stock_actual+b.cantidad)    
 from tb_stock_productos             a               
 inner join tb_det_salida_productos b on a.codigo_pr=b.codigo_pr    
 inner join tb_enc_salida_productos c on b.codigo_sp=c.codigo_sp and a.codigo_al=1 -- Almacén Principal    
 where c.codigo_sp=@nCodigo_sp;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_um    
@nCodigo_um int=0    
as    
update TB_UNIDADES_MEDIDAS set estado=0 where codigo_um=@nCodigo_um;
GO

CREATE OR ALTER PROCEDURE USP_Eliminar_us      
@nCodigo_us int=0      
as      
update TB_USUARIOS set estado=0 where codigo_us=@nCodigo_us;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_al      
@nOpcion int=0,      
@nCodigo_al int=0,      
@cDescripcion_al varchar(50)=''      
as  
declare @xCodigo int=0
if @nOpcion=1 -- Nuevo Registro      
begin      
 insert into TB_ALMACENES(descripcion_al,estado) values(@cDescripcion_al,1);
 set @xCodigo= @@IDENTITY -- obtiene el código que se generó automáticamente 
 
 insert into TB_STOCK_PRODUCTOS(codigo_pr,
								codigo_al,
								stock_actual,
								pu_compra)
							select codigo_pr,
								   @xCodigo,
								   0.00,
								   0.00
									from TB_PRODUCTOS;

end;      
else -- Actualizar registro      
begin      
 update TB_ALMACENES set descripcion_al=@cDescripcion_al where codigo_al=@nCodigo_al;      
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_ca
@nOpcion int=0,
@nCodigo_ca int=0,
@cDescripcion_ca varchar(40)=''
as
if @nOpcion=1 -- Nuevo Registro
begin
	insert into TB_CATEGORIAS(descripcion_ca,estado) values(@cDescripcion_ca,1);
end;
else -- Actualizar registro
begin
	update TB_CATEGORIAS set descripcion_ca=@cDescripcion_ca where codigo_ca=@nCodigo_ca;
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_cl        
@nOpcion int=0,        
@nCodigo_cl int=0,        
@nCodigo_tdpc int=0,  
@cNrodocumento_cl varchar(20)='',  
@cRazon_social_cl varchar(150)='',  
@cNombres varchar(100)='',  
@cApellidos varchar(100)='',  
@nCodigo_sx int=0,  
@nCodigo_ru int=0,  
@cEmail_cl varchar(150)='',  
@cTelefono_cl varchar(20)='',  
@cMovil_cl varchar(20)='',  
@cDireccion text='',  
@nCodigo_di int=0,  
@cObservacion_cl text=''  
as        
declare @xCodigo int=0    
declare @fFecha as datetime    
set @fFecha = CONVERT(datetime,GETDATE())    
    
if @nOpcion=1 -- Nuevo Registro        
begin        
 insert into TB_CLIENTES(codigo_tdpc,  
          nrodocumento_cl,  
          razon_social_cl,  
          nombres,  
          apellidos,  
          codigo_sx,  
          codigo_ru,  
          email_cl,  
          telefono_cl,  
          movil_cl,  
          direccion_cl,  
          codigo_di,  
          observacion_cl,  
          fecha_crea,  
          fecha_modifica,  
          estado)  
      values(@nCodigo_tdpc,  
          @cNrodocumento_cl,  
          @cRazon_social_cl,  
          @cNombres,  
          @cApellidos,  
          @nCodigo_sx,  
          @nCodigo_ru,  
          @cEmail_cl,  
          @cTelefono_cl,  
          @cMovil_cl,  
          @cDireccion,  
          @nCodigo_di,  
          @cObservacion_cl,  
          @fFecha,  
          @fFecha,  
          1);  
      
end;        
else -- Actualizar registro        
begin        
   update TB_CLIENTES set codigo_tdpc=@nCodigo_tdpc,  
          nrodocumento_cl=@cNrodocumento_cl,  
          razon_social_cl=@cRazon_social_cl,  
          nombres=@cNombres,  
          apellidos=@cApellidos,  
          codigo_sx=@nCodigo_sx,  
          codigo_ru=@nCodigo_ru,  
          email_cl=@cEmail_cl,  
          telefono_cl=@cTelefono_cl,  
          movil_cl=@cMovil_cl,  
          direccion_cl=@cDireccion,  
          codigo_di=@nCodigo_di,  
          observacion_cl=@cObservacion_cl,  
          fecha_modifica=@fFecha  
      where codigo_cl=@nCodigo_cl;  
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_de     
@nOpcion int=0,      
@nCodigo_de int=0,      
@cDescripcion_de varchar(100)=''      
as      
if @nOpcion=1 -- Nuevo Registro      
begin      
 insert into TB_DEPARTAMENTOS(descripcion_de,estado) values(@cDescripcion_de,1);      
end;      
else -- Actualizar registro      
begin      
 update TB_DEPARTAMENTOS set descripcion_de=@cDescripcion_de where codigo_de=@nCodigo_de;      
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_di         
@nOpcion int=0,          
@nCodigo_di int=0,          
@cDescripcion_di varchar(100)='',  
@nCodigo_po int=0  
as          
if @nOpcion=1 -- Nuevo Registro          
begin          
 insert into tb_distritos(descripcion_di,codigo_po,estado) values(@cDescripcion_di,@nCodigo_po,1);          
end;          
else -- Actualizar registro          
begin          
 update TB_DISTRITOS set descripcion_di=@cDescripcion_di,  
        codigo_po=@nCodigo_po  
        where codigo_di=@nCodigo_di;          
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_ep          
@nCodigo_tde int=0,  
@cNrodocumento_ep varchar(30)='',  
@nCodigo_pv int=0,  
@fFecha_ep date,  
@nCodigo_al int=0,  
@cObservacion_ep text='',  
@nSubtotal decimal(10,2)=0,  
@nIgv decimal(10,2)=0,  
@nTotal_importe decimal(10,2)=0,  
@tDetalle Ty_detalle_ep READONLY  
as          
declare @xCodigo int=0      
declare @fFecha as datetime      
set @fFecha = CONVERT(datetime,GETDATE())      
    
begin          
 insert into TB_ENC_ENTRADA_PRODUCTOS(codigo_tde,  
           nrodocumento_ep,  
           codigo_pv,  
           fecha_ep,  
           codigo_al,  
           observacion_ep,  
           subtotal,  
           igv,  
           total_importe,  
           fecha_crea,  
           estado)  
        values(@nCodigo_tde,  
            @cNrodocumento_ep,  
            @nCodigo_pv,  
            @fFecha_ep,  
            @nCodigo_al,  
            @cObservacion_ep,  
            @nSubtotal,  
            @nIgv,  
            @nTotal_importe,  
            @fFecha,  
            1);  
  set @xCodigo= @@IDENTITY -- obtiene el código que se generó automáticamente    
  
 insert into TB_DET_ENTRADA_PRODUCTOS(codigo_ep,  
           codigo_pr,  
           cantidad,  
           pu_compra,  
           total)  
           select @xCodigo,  
            x.codigo_pr,  
            x.cantidad,  
            x.pu_compra,  
            x.total  
            from @tDetalle x;  
 -- Actualizar el stock actual + la nueva entrada de productos
 update a set a.stock_actual=a.stock_actual+b.cantidad, a.pu_compra=b.pu_compra
 from tb_stock_productos             a           
 inner join tb_det_entrada_productos b on a.codigo_pr=b.codigo_pr
 inner join tb_enc_entrada_productos c on b.codigo_ep=c.codigo_ep and a.codigo_al=c.codigo_al
 where c.codigo_ep=@xCodigo;
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_ma  
@nOpcion int=0,  
@nCodigo_ma int=0,  
@cDescripcion_ma varchar(40)=''  
as  
if @nOpcion=1 -- Nuevo Registro  
begin  
 insert into TB_MARCAS(descripcion_ma,estado) values(@cDescripcion_ma,1);  
end;  
else -- Actualizar registro  
begin  
 update TB_MARCAS set descripcion_ma=@cDescripcion_ma where codigo_ma=@nCodigo_ma;  
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_po       
@nOpcion int=0,        
@nCodigo_po int=0,        
@cDescripcion_po varchar(100)='',
@nCodigo_de int=0
as        
if @nOpcion=1 -- Nuevo Registro        
begin        
 insert into TB_PROVINCIAS(descripcion_po,codigo_de,estado) values(@cDescripcion_po,@nCodigo_de,1);        
end;        
else -- Actualizar registro        
begin        
 update TB_PROVINCIAS set descripcion_po=@cDescripcion_po,
						  codigo_de=@nCodigo_de
						  where codigo_po=@nCodigo_po;        
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_pr      
@nOpcion int=0,      
@nCodigo_pr int=0,      
@cDescripcion_pr varchar(100)='',  
@nCodigo_ma int=0,  
@nCodigo_um int=0,  
@nCodigo_ca int=0,  
@nStock_min decimal(10,2)=0,  
@nStock_max decimal(10,2)=0,
@nPu_venta decimal(10,2)=0
as      
declare @xCodigo int=0  
declare @fFecha as datetime  
set @fFecha = CONVERT(datetime,GETDATE())  
  
if @nOpcion=1 -- Nuevo Registro      
begin      
 insert into TB_PRODUCTOS(descripcion_pr,  
        codigo_ma,  
        codigo_um,  
        codigo_ca,  
        stock_min,  
        stock_max,
		pu_venta,
        fecha_crea,  
        fecha_modifica,  
        estado)  
     values(@cDescripcion_pr,  
         @nCodigo_ma,  
         @nCodigo_um,  
         @nCodigo_ca,  
         @nStock_min,  
         @nStock_max,
		 @nPu_venta,
         @fFecha,  
         @fFecha,  
         1);  
 set @xCodigo= @@IDENTITY -- obtiene el código que se generó automáticamente  
   
 insert into TB_STOCK_PRODUCTOS(codigo_pr,  
           codigo_al,  
           stock_actual,  
           pu_compra)  
        select @xCodigo,  
            codigo_al,  
            0.00,  
            0.00  
        from TB_ALMACENES;  
    
end;      
else -- Actualizar registro      
begin      
 update TB_PRODUCTOS set descripcion_pr=@cDescripcion_pr,  
       codigo_ma=@nCodigo_ma,  
       codigo_um=@nCodigo_um,  
       codigo_ca=@nCodigo_ca,  
       stock_min=@nStock_min,  
       stock_max=@nStock_max, 
	   pu_venta=@nPu_venta,
       fecha_modifica=@fFecha  
     where codigo_pr=@nCodigo_pr;  
  
  insert into TB_STOCK_PRODUCTOS(codigo_pr,  
           codigo_al,  
           stock_actual,  
           pu_compra)  
        select @nCodigo_pr,  
            codigo_al,  
            0.00,  
            0.00  
        from TB_ALMACENES   
        where codigo_al not in (select codigo_al from TB_STOCK_PRODUCTOS where codigo_pr=@nCodigo_pr)  
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_pv      
@nOpcion int=0,      
@nCodigo_pv int=0,      
@nCodigo_tdpc int=0,
@cNrodocumento_pv varchar(20)='',
@cRazon_social_pv varchar(150)='',
@cNombres varchar(100)='',
@cApellidos varchar(100)='',
@nCodigo_sx int=0,
@nCodigo_ru int=0,
@cEmail_pv varchar(150)='',
@cTelefono_pv varchar(20)='',
@cMovil_pv varchar(20)='',
@cDireccion text='',
@nCodigo_di int=0,
@cObservacion_pv text=''
as      
declare @xCodigo int=0  
declare @fFecha as datetime  
set @fFecha = CONVERT(datetime,GETDATE())  
  
if @nOpcion=1 -- Nuevo Registro      
begin      
	insert into TB_PROVEEDORES(codigo_tdpc,
							   nrodocumento_pv,
							   razon_social_pv,
							   nombres,
							   apellidos,
							   codigo_sx,
							   codigo_ru,
							   email_pv,
							   telefono_pv,
							   movil_pv,
							   direccion_pv,
							   codigo_di,
							   observacion_pv,
							   fecha_crea,
							   fecha_modifica,
							   estado)
						values(@nCodigo_tdpc,
							   @cNrodocumento_pv,
							   @cRazon_social_pv,
							   @cNombres,
							   @cApellidos,
							   @nCodigo_sx,
							   @nCodigo_ru,
							   @cEmail_pv,
							   @cTelefono_pv,
							   @cMovil_pv,
							   @cDireccion,
							   @nCodigo_di,
							   @cObservacion_pv,
							   @fFecha,
							   @fFecha,
							   1);
    
end;      
else -- Actualizar registro      
begin      
   update TB_PROVEEDORES set codigo_tdpc=@nCodigo_tdpc,
							   nrodocumento_pv=@cNrodocumento_pv,
							   razon_social_pv=@cRazon_social_pv,
							   nombres=@cNombres,
							   apellidos=@cApellidos,
							   codigo_sx=@nCodigo_sx,
							   codigo_ru=@nCodigo_ru,
							   email_pv=@cEmail_pv,
							   telefono_pv=@cTelefono_pv,
							   movil_pv=@cMovil_pv,
							   direccion_pv=@cDireccion,
							   codigo_di=@nCodigo_di,
							   observacion_pv=@cObservacion_pv,
							   fecha_modifica=@fFecha
						where codigo_pv=@nCodigo_pv;
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_ru    
@nOpcion int=0,    
@nCodigo_ru int=0,    
@cDescripcion_ru varchar(60)=''    
as    
if @nOpcion=1 -- Nuevo Registro    
begin    
 insert into TB_RUBROS(descripcion_ru,estado) values(@cDescripcion_ru,1);    
end;    
else -- Actualizar registro    
begin    
 update TB_RUBROS set descripcion_ru=@cDescripcion_ru where codigo_ru=@nCodigo_ru;    
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_sp              
@nCodigo_tde int=0,      
@cNrodocumento_sp varchar(30)='',      
@nCodigo_cl int=0,  
@cNrodocumento_cl varchar(20)='',  
@cRazon_social_cl varchar(150)='',  
@fFecha_sp date,  
@cObservacion_sp text='',      
@nSubtotal decimal(10,2)=0,      
@nIgv decimal(10,2)=0,      
@nTotal_importe decimal(10,2)=0,      
@tDetalle Ty_detalle_sp READONLY,
@nCodigo_sp int =0 output
as              
declare @xCodigo int=0          
declare @fFecha as datetime          
set @fFecha = CONVERT(datetime,GETDATE())          
        
begin              
 insert into TB_ENC_SALIDA_PRODUCTOS(codigo_tde,      
            nrodocumento_sp,      
            codigo_cl,  
            nrodocumento_cl,  
            razon_social_cl,  
            fecha_sp,  
            observacion_sp,      
            subtotal,      
            igv,      
            total_importe,      
            fecha_crea,      
            estado)      
         values(@nCodigo_tde,      
          @cNrodocumento_sp,      
          @nCodigo_cl,   
          @cNrodocumento_cl,  
          @cRazon_social_cl,  
          @fFecha_sp,  
          @cObservacion_sp,      
          @nSubtotal,      
          @nIgv,      
          @nTotal_importe,      
          @fFecha,      
          1);      
  set @xCodigo= @@IDENTITY -- obtiene el código que se generó automáticamente        
      
 insert into TB_DET_SALIDA_PRODUCTOS(codigo_sp,      
           codigo_pr,      
           cantidad,      
           pu_venta,      
           total)      
           select @xCodigo,      
     x.codigo_pr,      
     x.cantidad,      
     x.pu_venta,      
     x.total      
     from @tDetalle x;      
 -- Actualizar el stock actual - la nueva salida de productos    
 update a set a.stock_actual=a.stock_actual-b.cantidad --a.pu_compra=b.pu_compra    
 from tb_stock_productos             a               
 inner join TB_DET_SALIDA_PRODUCTOS b on a.codigo_pr=b.codigo_pr    
 inner join TB_ENC_SALIDA_PRODUCTOS c on b.codigo_sp=c.codigo_sp and a.codigo_al=1 --Almacén principal    
 where c.codigo_sp=@xCodigo;
 
 set @nCodigo_sp= @xCodigo;
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_um   
@nOpcion int=0,    
@nCodigo_um int=0, 
@cAbreviatura_um varchar(3)='',
@cDescripcion_um varchar(20)=''    
as    
if @nOpcion=1 -- Nuevo Registro    
begin    
 insert into TB_UNIDADES_MEDIDAS(abreviatura_um,
								 descripcion_um,
								 estado) 
						  values(@cAbreviatura_um,
								 @cDescripcion_um,
								 1);    
end;    
else -- Actualizar registro    
begin    
 update TB_UNIDADES_MEDIDAS set abreviatura_um=@cAbreviatura_um,
								descripcion_um=@cDescripcion_um
						where codigo_um=@nCodigo_um;    
end;
GO

CREATE OR ALTER PROCEDURE USP_Guardar_us       
@nOpcion int=0,        
@nCodigo_us int=0,     
@cLogin_us varchar(20)='',  
@cPassword_us varchar(20)='',  
@cNombres_us varchar(100)='',  
@cCargo_us varchar(50)='',  
@bAdmin bit  
as        
if @nOpcion=1 -- Nuevo Registro        
begin        
 insert into TB_USUARIOS(login_us,  
       password_us,  
       nombres_us,  
       cargo_us,  
       admin,  
       estado)  
      values(@cLogin_us,  
       @cPassword_us,  
       @cNombres_us,  
       @cCargo_us,  
       @bAdmin,  
       1);  
end;        
else -- Actualizar registro        
begin        
 update TB_USUARIOS set password_us=iif(len(trim(@cPassword_us))=0,password_us,@cPassword_us),  
						  nombres_us=@cNombres_us,  
						  cargo_us=@cCargo_us,  
						  admin=@bAdmin  
						where codigo_us=@nCodigo_us;  
end;
GO

CREATE OR ALTER PROCEDURE USP_Imprimir_Venta_Generada
@nCodigo_sp int=0
as
select a.codigo_pr,
	   d.descripcion_pr,
	   e.descripcion_ma,
	   f.descripcion_um,
	   a.cantidad,
	   a.pu_venta,
	   a.total,
	   a.codigo_sp,
	   c.descripcion_tde,
	   b.nrodocumento_sp,
	   b.nrodocumento_cl,
	   b.razon_social_cl,
	   b.fecha_sp,
	   b.subtotal,
	   b.igv,
	   b.total_importe
from TB_DET_SALIDA_PRODUCTOS          a
inner join TB_ENC_SALIDA_PRODUCTOS    b on a.codigo_sp=b.codigo_sp
inner join TB_TIPOS_DOCUMENTOS_EMITIR c on b.codigo_tde=c.codigo_tde
inner join TB_PRODUCTOS               d on a.codigo_pr=d.codigo_pr
inner join TB_MARCAS                  e on d.codigo_ma=e.codigo_ma
inner join TB_UNIDADES_MEDIDAS        f on d.codigo_um=f.codigo_um
where b.codigo_sp=@nCodigo_sp;
GO

CREATE OR ALTER PROCEDURE USP_Listado_al    
@cTexto varchar(50)=''    
as    
 select codigo_al, descripcion_al     
 from TB_ALMACENES     
 where estado=1 and     
 upper(trim(cast(codigo_al as char))+trim(descripcion_al)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_al_ep  
as  
select descripcion_al,codigo_al from tb_almacenes where estado=1 and codigo_al=1 --fijando el almacén principal
GO

CREATE OR ALTER PROCEDURE USP_Listado_ca
@cTexto varchar(100)=''
as
	select codigo_ca, descripcion_ca 
	from tb_categorias 
	where estado=1 and 
	upper(trim(cast(codigo_ca as char))+trim(descripcion_ca)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_ca_pr     
@cTexto varchar(20)=''      
as      
 select descripcion_ca,  
  codigo_ca  
 from TB_CATEGORIAS       
 where estado=1 and       
 upper(trim(descripcion_ca)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_cl         
@cTexto varchar(150)=''          
as    
select a.codigo_cl,    
    b.descripcion_tdpc,    
    a.nrodocumento_cl,    
    a.razon_social_cl,    
    a.nombres,    
    a.apellidos,    
    c.descripcion_ru,    
    a.email_cl,    
    a.telefono_cl,    
    a.movil_cl,    
    a.codigo_sx,    
    d.descripcion_sx,    
    a.direccion_cl,    
    a.codigo_di,    
    e.descripcion_di,    
    f.descripcion_po,    
    g.descripcion_de,    
    a.observacion_cl,  
 a.codigo_tdpc,  
 a.codigo_ru  
from TB_CLIENTES                     a    
inner join TB_TIPOS_DOCUMENTOS_PV_CL b on a.codigo_tdpc=b.codigo_tdpc    
inner join TB_RUBROS                 c on a.codigo_ru=c.codigo_ru    
inner join TB_SEXOS                  d on a.codigo_sx=d.codigo_sx    
inner join TB_DISTRITOS              e on a.codigo_di=e.codigo_di    
inner join TB_PROVINCIAS             f on e.codigo_po=f.codigo_po    
inner join TB_DEPARTAMENTOS          g on f.codigo_de=g.codigo_de    
where  a.estado=1 and  
 upper(trim(cast(a.codigo_cl as char))+    
    trim(b.descripcion_tdpc)+    
    trim(a.nrodocumento_cl)+    
    trim(a.razon_social_cl)+    
    trim(a.nombres)+    
    trim(a.apellidos)+    
    trim(c.descripcion_ru)+    
    trim(a.email_cl)+    
    trim(a.telefono_cl)+    
    trim(a.movil_cl)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_cl_ep  
@cTexto varchar(150)=''  
as  
select a.razon_social_cl,  
    b.descripcion_tdpc,  
    a.nrodocumento_cl,  
    a.codigo_cl  
from TB_CLIENTES                  a  
inner join TB_TIPOS_DOCUMENTOS_PV_CL b on a.codigo_tdpc=b.codigo_tdpc  
where a.estado=1 and  
  upper(trim(a.razon_social_cl)+  
  trim(b.descripcion_tdpc)+  
  trim(a.nrodocumento_cl)) like '%'+upper(trim(@cTexto))+'%'  
order by a.codigo_cl;
GO

CREATE OR ALTER PROCEDURE USP_Listado_de     
@cTexto varchar(100)=''      
as      
 select codigo_de, descripcion_de       
 from TB_DEPARTAMENTOS       
 where estado=1 and       
 upper(trim(cast(codigo_de as char))+trim(descripcion_de)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_de_po      
@cTexto varchar(100)=''        
as        
 select descripcion_de,codigo_de         
 from TB_DEPARTAMENTOS         
 where estado=1 and         
 upper(trim(descripcion_de)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_Detalle_ep
@nCodigo_ep int=0
as
select b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um,
	   a.cantidad,
	   a.pu_compra,
	   a.total,
	   a.codigo_pr
from TB_DET_ENTRADA_PRODUCTOS  a
inner join TB_PRODUCTOS        b on a.codigo_pr=b.codigo_pr
inner join TB_MARCAS           c on b.codigo_ma=c.codigo_ma
inner join TB_UNIDADES_MEDIDAS d on b.codigo_um=d.codigo_um
where codigo_ep=@nCodigo_ep;
GO

CREATE OR ALTER PROCEDURE USP_Listado_Detalle_sp  
@nCodigo_sp int=0  
as  
select b.descripcion_pr,  
    c.descripcion_ma,  
    d.descripcion_um,  
    a.cantidad,  
    a.pu_venta,  
    a.total,  
    a.codigo_pr  
from TB_DET_SALIDA_PRODUCTOS  a  
inner join TB_PRODUCTOS        b on a.codigo_pr=b.codigo_pr  
inner join TB_MARCAS           c on b.codigo_ma=c.codigo_ma  
inner join TB_UNIDADES_MEDIDAS d on b.codigo_um=d.codigo_um  
where codigo_sp=@nCodigo_sp;
GO

CREATE OR ALTER PROCEDURE USP_Listado_di          
@cTexto varchar(100)=''            
as            
 select a.codigo_di,     
  trim(a.descripcion_di) as descripcion_di,    
  trim(b.descripcion_po) as descripcion_po,
  trim(c.descripcion_de) as descripcion_de,
  a.codigo_po    
 from TB_DISTRITOS           a    
 inner join TB_PROVINCIAS    b on a.codigo_po=b.codigo_po
 inner join TB_DEPARTAMENTOS c on b.codigo_de=c.codigo_de
 where a.estado=1 and             
 upper(trim(cast(a.codigo_di as char))+    
    trim(a.descripcion_di)+    
    trim(b.descripcion_po)+
	trim(c.descripcion_de)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_di_pv         
@cTexto varchar(100)=''          
as          
 select trim(a.descripcion_di) as descripcion_di,  
  trim(b.descripcion_po) as descripcion_po,  
  trim(c.descripcion_de) as descripcion_de,  
  a.codigo_di      
 from TB_DISTRITOS           a    
 inner join TB_PROVINCIAS    b on a.codigo_po=b.codigo_po  
 inner join TB_DEPARTAMENTOS c on b.codigo_de=c.codigo_de  
 where a.estado=1 and           
 upper(trim(a.descripcion_di)+  
    trim(b.descripcion_po)+  
    trim(c.descripcion_de)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_ep             
@cTexto varchar(150)=''              
as    
select a.codigo_ep,    
    b.descripcion_tde,    
    a.nrodocumento_ep,    
    a.fecha_ep,    
    c.razon_social_pv,    
    d.descripcion_al,    
    a.total_importe,  
 a.codigo_tde,  
 a.codigo_pv,  
 a.codigo_al,  
 a.subtotal,  
 a.igv,
 a.observacion_ep
from TB_ENC_ENTRADA_PRODUCTOS         a    
inner join TB_TIPOS_DOCUMENTOS_EMITIR b on a.codigo_tde=b.codigo_tde    
inner join TB_PROVEEDORES             c on a.codigo_pv=c.codigo_pv    
inner join TB_ALMACENES               d on a.codigo_al=d.codigo_al    
where a.estado=1 and    
 upper(trim(cast(a.codigo_ep as char))+    
 trim( b.descripcion_tde)+    
 trim(a.nrodocumento_ep)+    
 trim(c.razon_social_pv)+    
 trim(d.descripcion_al)) like '%'+upper(trim(@cTexto))+'%'    
order by a.codigo_ep;
GO

CREATE OR ALTER PROCEDURE USP_Listado_ma  
@cTexto varchar(40)=''  
as  
 select codigo_ma, descripcion_ma   
 from tb_marcas   
 where estado=1 and   
 upper(trim(cast(codigo_ma as char))+trim(descripcion_ma)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_ma_pr   
@cTexto varchar(40)=''    
as    
 select descripcion_ma,
		codigo_ma
 from tb_marcas     
 where estado=1 and     
 upper(trim(descripcion_ma)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_po         
@cTexto varchar(100)=''          
as          
 select a.codigo_po,   
  trim(a.descripcion_po) as descripcion_po,  
  trim(b.descripcion_de) as descripcion_de,  
  a.codigo_de  
 from TB_PROVINCIAS          a  
 inner join TB_DEPARTAMENTOS b on a.codigo_de=b.codigo_de  
 where a.estado=1 and           
 upper(trim(cast(a.codigo_po as char))+  
    trim(a.descripcion_po)+  
    trim(b.descripcion_de)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_po_personalizado       
@cTexto varchar(100)=''          
as          
 select trim(a.descripcion_po) as descripcion_po,
		trim(b.descripcion_de) as descripcion_de,
		a.codigo_po           
 from TB_PROVINCIAS          a
 inner join TB_DEPARTAMENTOS b on a.codigo_de=b.codigo_de
 where a.estado=1 and           
 upper(trim(a.descripcion_po)+
	   trim(b.descripcion_de)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_pr     
@cTexto varchar(100)=''      
as      
 select a.codigo_pr,  
  a.descripcion_pr,  
  b.descripcion_ma,  
  c.descripcion_um,  
  d.descripcion_ca,  
  a.stock_min,  
  a.stock_max,  
  a.codigo_ma,  
  a.codigo_um,  
  a.codigo_ca,
  a.pu_venta
 from TB_PRODUCTOS              a     
 inner join tb_marcas           b on a.codigo_ma=b.codigo_ma  
 inner join TB_UNIDADES_MEDIDAS c on a.codigo_um=c.codigo_um  
 inner join TB_CATEGORIAS       d on a.codigo_ca=d.codigo_ca  
 where a.estado=1 and       
 upper(trim(cast(a.codigo_pr as char))+  
    trim(a.descripcion_pr)+  
    trim(b.descripcion_ma)+  
    trim(c.descripcion_um)+  
    trim(d.descripcion_ca)) like '%'+upper(trim(@cTexto))+'%'   
order by a.codigo_pr;
GO

CREATE OR ALTER PROCEDURE USP_Listado_pr_ep  
@cTexto varchar(100)=''  
as
	select a.descripcion_pr,
		   b.descripcion_ma,
		   c.descripcion_um,
		   d.descripcion_ca,
		   a.codigo_pr
	from TB_PRODUCTOS              a
	inner join TB_MARCAS           b on a.codigo_ma=b.codigo_ma
	inner join TB_UNIDADES_MEDIDAS c on a.codigo_um=c.codigo_um
	inner join TB_CATEGORIAS       d on a.codigo_ca=d.codigo_ca
	where a.estado=1 and
	upper(trim(a.descripcion_pr)+
	TRIM(b.descripcion_ma)+
	trim(c.descripcion_um)+
	trim(d.descripcion_ca)) like '%'+upper(trim(@cTexto))+'%'
	order by a.codigo_pr;
GO

CREATE OR ALTER PROCEDURE USP_Listado_pr_sp      
@cTexto varchar(100)=''      
as    
 select a.descripcion_pr,    
     b.descripcion_ma,    
     c.descripcion_um,    
     d.descripcion_ca,  
    e.stock_actual,
	a.pu_venta,
     a.codigo_pr    
 from TB_PRODUCTOS              a    
 inner join TB_MARCAS           b on a.codigo_ma=b.codigo_ma    
 inner join TB_UNIDADES_MEDIDAS c on a.codigo_um=c.codigo_um    
 inner join TB_CATEGORIAS       d on a.codigo_ca=d.codigo_ca  
 inner join TB_STOCK_PRODUCTOS  e on a.codigo_pr=e.codigo_pr and e.codigo_al=1 --Almacén Principal  
 where a.estado=1 and  e.stock_actual>0 and  
 upper(trim(a.descripcion_pr)+    
 TRIM(b.descripcion_ma)+    
 trim(c.descripcion_um)+    
 trim(d.descripcion_ca)) like '%'+upper(trim(@cTexto))+'%'    
 order by a.codigo_pr;
GO

CREATE OR ALTER PROCEDURE USP_Listado_pv       
@cTexto varchar(150)=''        
as  
select a.codigo_pv,  
    b.descripcion_tdpc,  
    a.nrodocumento_pv,  
    a.razon_social_pv,  
    a.nombres,  
    a.apellidos,  
    c.descripcion_ru,  
    a.email_pv,  
    a.telefono_pv,  
    a.movil_pv,  
    a.codigo_sx,  
    d.descripcion_sx,  
    a.direccion_pv,  
    a.codigo_di,  
    e.descripcion_di,  
    f.descripcion_po,  
    g.descripcion_de,  
    a.observacion_pv,
	a.codigo_tdpc,
	a.codigo_ru
from TB_PROVEEDORES                  a  
inner join TB_TIPOS_DOCUMENTOS_PV_CL b on a.codigo_tdpc=b.codigo_tdpc  
inner join TB_RUBROS                 c on a.codigo_ru=c.codigo_ru  
inner join TB_SEXOS                  d on a.codigo_sx=d.codigo_sx  
inner join TB_DISTRITOS              e on a.codigo_di=e.codigo_di  
inner join TB_PROVINCIAS             f on e.codigo_po=f.codigo_po  
inner join TB_DEPARTAMENTOS          g on f.codigo_de=g.codigo_de  
where  a.estado=1 and
	upper(trim(cast(a.codigo_pv as char))+  
    trim(b.descripcion_tdpc)+  
    trim(a.nrodocumento_pv)+  
    trim(a.razon_social_pv)+  
    trim(a.nombres)+  
    trim(a.apellidos)+  
    trim(c.descripcion_ru)+  
    trim(a.email_pv)+  
    trim(a.telefono_pv)+  
    trim(a.movil_pv)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_pv_ep
@cTexto varchar(150)=''
as
select a.razon_social_pv,
	   b.descripcion_tdpc,
	   a.nrodocumento_pv,
	   a.codigo_pv
from tb_proveedores                  a
inner join TB_TIPOS_DOCUMENTOS_PV_CL b on a.codigo_tdpc=b.codigo_tdpc
where a.estado=1 and
	 upper(trim(a.razon_social_pv)+
	 trim(b.descripcion_tdpc)+
	 trim(a.nrodocumento_pv)) like '%'+upper(trim(@cTexto))+'%'
order by a.codigo_pv;
GO

CREATE OR ALTER PROCEDURE USP_Listado_ru    
@cTexto varchar(60)=''    
as    
 select codigo_ru, descripcion_ru     
 from tb_rubros     
 where estado=1 and     
 upper(trim(cast(codigo_ru as char))+trim(descripcion_ru)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_ru_pv       
@cTexto varchar(60)=''        
as        
 select descripcion_ru,    
  codigo_ru    
 from TB_RUBROS         
 where estado=1 and         
 upper(trim(descripcion_ru)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_sp               
@cTexto varchar(150)=''                
as      
select a.codigo_sp,      
     b.descripcion_tde,      
     a.nrodocumento_sp,      
     a.fecha_sp,
	 a.nrodocumento_cl,
     a.razon_social_cl,
     a.total_importe,    
	 a.codigo_tde,    
	 a.codigo_cl,
	 a.subtotal,    
	 a.igv,  
	 a.observacion_sp  
from TB_ENC_SALIDA_PRODUCTOS         a      
inner join TB_TIPOS_DOCUMENTOS_EMITIR b on a.codigo_tde=b.codigo_tde 
where a.estado=1 and      
 upper(trim(cast(a.codigo_sp as char))+      
 trim( b.descripcion_tde)+      
 trim(a.nrodocumento_sp)+      
 trim(a.razon_social_cl)+
 trim(a.nrodocumento_cl)) like '%'+upper(trim(@cTexto))+'%'      
order by a.codigo_sp;
GO

CREATE OR ALTER PROCEDURE USP_Listado_sx         
as      
 select descripcion_sx,  
  codigo_sx  
 from TB_SEXOS       
 where estado=1;
GO

CREATE OR ALTER PROCEDURE USP_Listado_tde           
as        
 select descripcion_tde,    
  codigo_tde   
 from TB_TIPOS_DOCUMENTOS_EMITIR         
 where estado=1;
GO

CREATE OR ALTER PROCEDURE USP_Listado_tdpc         
as      
 select descripcion_tdpc,  
  codigo_tdpc  
 from TB_TIPOS_DOCUMENTOS_PV_CL       
 where estado=1;
GO

CREATE OR ALTER PROCEDURE USP_Listado_um    
@cTexto varchar(20)=''    
as    
 select codigo_um,
		abreviatura_um,
		descripcion_um     
 from tb_unidades_medidas     
 where estado=1 and     
 upper(trim(cast(codigo_um as char))+
	   trim(abreviatura_um)+
	   trim(descripcion_um)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_um_pr     
@cTexto varchar(20)=''      
as      
 select descripcion_um,  
  codigo_um  
 from tb_unidades_medidas       
 where estado=1 and       
 upper(trim(descripcion_um)) like '%'+upper(trim(@cTexto))+'%';
GO

CREATE OR ALTER PROCEDURE USP_Listado_us
@cTexto varchar(100)=''
as
select codigo_us,
	   login_us,
	   nombres_us,
	   cargo_us,
	   admin
from tb_usuarios
where estado=1 and upper(trim(cast(codigo_us as char))+
				   trim(login_us)+
				   trim(nombres_us)+
				   trim(cargo_us)) like '%'+upper(trim(@cTexto))+'%'
order by codigo_us;
GO

CREATE OR ALTER PROCEDURE USP_Login_us
@cLogin_us varchar(20)='',
@cPassword_us varchar(20)=''
as
select * from tb_usuarios 
where estado=1 and
	 upper(trim(login_us))=upper(trim(@cLogin_us)) and
	 trim(password_us)=trim(@cPassword_us);
GO

CREATE OR ALTER PROCEDURE USP_Reporte_Ingreso_AcumuladoxProducto
@Fecha_ini date,
@Fecha_fin date
as
select a.codigo_pr,
	   b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um,
	   sum(a.cantidad) as total_cantidad,
	   @Fecha_ini as fecha_ini,
	   @Fecha_fin as fecha_fin
from TB_DET_ENTRADA_PRODUCTOS       a
inner join TB_PRODUCTOS             b on a.codigo_pr=b.codigo_pr
inner join TB_MARCAS                c on b.codigo_ma=c.codigo_ma
inner join TB_UNIDADES_MEDIDAS      d on b.codigo_um=d.codigo_um
inner join TB_ENC_ENTRADA_PRODUCTOS e on a.codigo_ep=e.codigo_ep
where e.estado=1 and e.fecha_ep between @Fecha_ini and @Fecha_fin
group by a.codigo_pr,
	   b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um
order by total_cantidad desc;
GO

CREATE OR ALTER PROCEDURE USP_Reporte_Ingresos_ComprasxProductos
@Fecha_ini date,
@Fecha_fin date
as
select a.codigo_pr,
	   b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um,
	   a.cantidad,
	   a.pu_compra,
	   a.total,
	   f.descripcion_al,
	   g.descripcion_tde,
	   e.nrodocumento_ep,
	   e.fecha_ep,
	   @Fecha_ini as fecha_ini,
	   @Fecha_fin as fecha_fin
from TB_DET_ENTRADA_PRODUCTOS         a
inner join TB_PRODUCTOS               b on a.codigo_pr=b.codigo_pr
inner join TB_MARCAS                  c on b.codigo_ma=c.codigo_ma
inner join TB_UNIDADES_MEDIDAS        d on b.codigo_um=d.codigo_um
inner join TB_ENC_ENTRADA_PRODUCTOS   e on a.codigo_ep=e.codigo_ep
inner join TB_ALMACENES               f on e.codigo_al=f.codigo_al
inner join TB_TIPOS_DOCUMENTOS_EMITIR g on e.codigo_tde=g.codigo_tde
where e.estado=1 and e.fecha_ep between @Fecha_ini and @Fecha_fin
order by b.descripcion_pr, e.fecha_ep;
GO

CREATE OR ALTER PROCEDURE USP_Reporte_Salida_AcumuladoxProducto 
@Fecha_ini date,
@Fecha_fin date
as
select a.codigo_pr,
	   b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um,
	   sum(a.cantidad) as total_cantidad,
	   @Fecha_ini as fecha_ini,
	   @Fecha_fin as fecha_fin
from TB_DET_SALIDA_PRODUCTOS       a
inner join TB_PRODUCTOS             b on a.codigo_pr=b.codigo_pr
inner join TB_MARCAS                c on b.codigo_ma=c.codigo_ma
inner join TB_UNIDADES_MEDIDAS      d on b.codigo_um=d.codigo_um
inner join TB_ENC_SALIDA_PRODUCTOS e on a.codigo_sp=e.codigo_sp
where e.estado=1 and e.fecha_sp between @Fecha_ini and @Fecha_fin
group by a.codigo_pr,
	   b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um
order by total_cantidad desc;
GO

CREATE OR ALTER PROCEDURE USP_Reporte_Salidas_VentasxProductos
@Fecha_ini date,
@Fecha_fin date
as
select a.codigo_pr,
	   b.descripcion_pr,
	   c.descripcion_ma,
	   d.descripcion_um,
	   a.cantidad,
	   a.pu_venta,
	   a.total,	   
	   g.descripcion_tde,
	   e.nrodocumento_sp,
	   e.fecha_sp,
	   @Fecha_ini as fecha_ini,
	   @Fecha_fin as fecha_fin
from TB_DET_SALIDA_PRODUCTOS         a
inner join TB_PRODUCTOS               b on a.codigo_pr=b.codigo_pr
inner join TB_MARCAS                  c on b.codigo_ma=c.codigo_ma
inner join TB_UNIDADES_MEDIDAS        d on b.codigo_um=d.codigo_um
inner join TB_ENC_SALIDA_PRODUCTOS   e on a.codigo_sp=e.codigo_sp
inner join TB_TIPOS_DOCUMENTOS_EMITIR g on e.codigo_tde=g.codigo_tde
where e.estado=1 and e.fecha_sp between @Fecha_ini and @Fecha_fin
order by b.descripcion_pr, e.fecha_sp;
GO

CREATE OR ALTER PROCEDURE USP_Ver_Stock_actual_ProductoxAlmacenes
@nCodigo_pr int=0
as
select b.descripcion_al,
	   a.stock_actual,
	   a.pu_compra
from TB_STOCK_PRODUCTOS a 
inner join TB_ALMACENES b on a.codigo_al=b.codigo_al
where a.codigo_pr=@nCodigo_pr
order by b.codigo_al;
GO
