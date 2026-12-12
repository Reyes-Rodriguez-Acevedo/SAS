Data Sinex_muestra;
	set div.Sinex_muestra (keep= id mo_movimiento 
	co_clave_alfab nu_ci_rif_mld nb_razon_social fe_movimiento fe_valor 
	ts_cambio_div ts_cambio_bs_div co_concepto co_moneda co_institucion 
	co_referencia in_tipo_operacion co_instrumento co_activ_econ co_entidad co_ciudad 
	fe_hora_conexion nb_archivo co_archivo st_archivo st_proc_archivo);
run;

Data Sinex_prod1;
set Sinex_muestra;

mo_movimiento_prod1=mo_movimiento;
	format mo_movimiento_prod1 commax14.2;
	drop mo_movimiento;
co_clave_alfab_prod1=co_clave_alfab;
	format co_clave_alfab_prod1 char3.;
	drop co_clave_alfab;
nu_ci_rif_mld_prod1=nu_ci_rif_mld;
	format nu_ci_rif_mld_prod1 varying60.;
	drop nu_ci_rif_mld;
nb_razon_social_prod1=nb_razon_social;
	format nb_razon_social_prod1 varying180.;
	drop nb_razon_social;
fe_movimiento_prod1=fe_movimiento;
	format fe_movimiento_prod1 datetime19.;
	drop fe_movimiento;
fe_valor_prod1=fe_valor;
	format fe_valor_prod1 datetime19.;
	drop fe_valor;
ts_cambio_div_prod1=ts_cambio_div;
	format ts_cambio_div_prod1 commax9.8;
	drop ts_cambio_div;
ts_cambio_bs_div_prod1=ts_cambio_bs_div;
	format ts_cambio_bs_div_prod1 commax9.8;
	drop ts_cambio_bs_div;
co_concepto_prod1=co_concepto;
	format co_concepto_prod1 commax3.;
	drop co_concepto;
co_moneda_prod1=co_moneda;
	format co_moneda_prod1 char9.;
	drop co_moneda;
co_institucion_prod1=co_institucion;
	format co_institucion_prod1 commax8.;
	drop co_institucion;

co_referencia_prod1=co_referencia;
	format co_referencia_prod1 varying45.;
	drop co_referencia;
in_tipo_operacion_prod1=in_tipo_operacion;
	format in_tipo_operacion_prod1 commax3.;
	drop in_tipo_operacion;
co_instrumento_prod1=co_instrumento;
	format co_instrumento_prod1 varying6.;
	drop co_instrumento;
co_activ_econ_prod1=co_activ_econ;
	format co_activ_econ_prod1 commax2.;
	drop co_activ_econ;
co_entidad_prod1=co_entidad;
	format co_entidad_prod1 varying9.;
	drop co_entidad;
co_ciudad_prod1=co_ciudad;
	format co_ciudad_prod1 varying12.;
	drop co_ciudad;

fe_hora_conexion_prod1=fe_hora_conexion;
	format fe_hora_conexion_prod1 datetime19.;
	drop fe_hora_conexion;
nb_archivo_prod1=nb_archivo;
	format nb_archivo_prod1 varying36.;
	drop nb_archivo;
co_archivo_prod1=co_archivo;
	format co_archivo_prod1 commax12.;
	drop co_archivo;
st_archivo_prod1=st_archivo;
	format st_archivo_prod1 varying3.;
	drop st_archivo;
st_proc_archivo_prod1=st_proc_archivo;
	format st_proc_archivo_prod1 varying3.;
	drop st_proc_archivo;

run;

proc sort data=Sinex_prod1;
   by id;
run;


********************************************;
*******   CONEXIÓN A CERTIFICACIÓN   *******;
********************************************;

Data movimientos_certificacion_full;
	set div.movimientos_certificacion_full (keep= id mo_movimiento nu_oper_movim 
	co_clave_alfab nu_ci_rif_mld nb_razon_social fe_movimiento fe_valor 
	ts_cambio_div ts_cambio_bs_div co_concepto co_moneda co_institucion 
	co_referencia in_tipo_operacion co_instrumento co_activ_econ co_entidad co_ciudad 
	fe_hora_conexion nb_archivo co_archivo st_archivo st_proc_archivo);
	id_1=Compress(id);
	format id_1 char50.;
	drop id;
run;
*se cambio el formato de id de char38. que tenia por defecto;

Data movimientos_certificacion_full;
set movimientos_certificacion_full;

mo_movimiento_test1=mo_movimiento;
	format mo_movimiento_test1 commax14.2;
	drop mo_movimiento;
co_clave_alfab_test1=co_clave_alfab;
	format co_clave_alfab_test1 char3.;
	drop co_clave_alfab;
nu_ci_rif_mld_test1=nu_ci_rif_mld;
	format nu_ci_rif_mld_test1 varying60.;
	drop nu_ci_rif_mld;
nb_razon_social_test1=nb_razon_social;
	format nb_razon_social_test1 varying180.;
	drop nb_razon_social;
fe_movimiento_test1=fe_movimiento;
	format fe_movimiento_test1 datetime19.;
	drop fe_movimiento;
fe_valor_test1=fe_valor;
	format fe_valor_test1 datetime19.;
	drop fe_valor;
ts_cambio_div_test1=ts_cambio_div;
	format ts_cambio_div_test1 commax9.8;
	drop ts_cambio_div;
ts_cambio_bs_div_test1=ts_cambio_bs_div;
	format ts_cambio_bs_div_test1 commax9.8;
	drop ts_cambio_bs_div;
co_concepto_test1=co_concepto;
	format co_concepto_test1 commax3.;
	drop co_concepto;
co_moneda_test1=co_moneda;
	format co_moneda_test1 char9.;
	drop co_moneda;
co_institucion_test1=co_institucion;
	format co_institucion_test1 commax8.;
	drop co_institucion;

co_referencia_test1=co_referencia;
	format co_referencia_test1 varying45.;
	drop co_referencia;
in_tipo_operacion_test1=in_tipo_operacion;
	format in_tipo_operacion_test1 commax3.;
	drop in_tipo_operacion;
co_instrumento_test1=co_instrumento;
	format co_instrumento_test1 varying6.;
	drop co_instrumento;
co_activ_econ_test1=co_activ_econ;
	format co_activ_econ_test1 commax2.;
	drop co_activ_econ;
co_entidad_test1=co_entidad;
	format co_entidad_test1 varying9.;
	drop co_entidad;
co_ciudad_test1=co_ciudad;
	format co_ciudad_test1 varying12.;
	drop co_ciudad;

fe_hora_conexion_test1=fe_hora_conexion;
	format fe_hora_conexion_test1 datetime19.;
	drop fe_hora_conexion;
nb_archivo_test1=nb_archivo;
	format nb_archivo_test1 varying36.;
	drop nb_archivo;
co_archivo_test1=co_archivo;
	format co_archivo_test1 commax12.;
	drop co_archivo;
st_archivo_test1=st_archivo;
	format st_archivo_test1 varying3.;
	drop st_archivo;
st_proc_archivo_test1=st_proc_archivo;
	format st_proc_archivo_test1 varying3.;
	drop st_proc_archivo;

nu_oper_movim_test1=nu_oper_movim;
	format nu_oper_movim_test1 commax12.;
	drop nu_oper_movim; 

id=Compress(id_1);
	drop id_1;
	format id char50.;

run;

proc sort data=movimientos_certificacion_full;
   by id;
run;


********   principales variables   *********;

********************************************;
*************   mo_movimiento   ************;
********************************************;

data mo_movimiento_prod1;
set Sinex_prod1 (keep= id mo_movimiento_prod1);
run;

proc sort data=mo_movimiento_prod1;
   by id;
run;

data mo_movimiento_test1;
set movimientos_certificacion_full (keep= id mo_movimiento_test1
	fe_hora_conexion_test1 nb_archivo_test1 nu_oper_movim_test1 co_archivo_test1 st_archivo_test1 st_proc_archivo_test1);
run;

proc sort data=mo_movimiento_test1;
   by id;
run;

data mo_movimiento_m;
	merge mo_movimiento_prod1(in=a) mo_movimiento_test1(in=b);
	by id;
	if a=1;
run;

data mo_movimiento_m;
set mo_movimiento_m;
	mo_movimiento_dif=mo_movimiento_prod1-mo_movimiento_test1;
	format mo_movimiento_dif commax14.2;
run;

data mo_movimiento_gt_1 mo_movimiento_lt_1 mo_movimiento_eq_1;
set mo_movimiento_m;
	if mo_movimiento_dif>1 then output mo_movimiento_gt_1;
	if mo_movimiento_dif<-1 then output mo_movimiento_lt_1;
	if mo_movimiento_dif=>-1 and mo_movimiento_dif<=1 and mo_movimiento_dif^=0 then output mo_movimiento_eq_1;
run;
