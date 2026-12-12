/* cap input rows for the captured run */
options obs=100;

/* stand-in for the external DIV library: small mocks of the two tables the script reads */
libname div ".";
data div.Sinex_muestra;
  length id $50 nb_archivo $12 co_moneda $3 co_referencia $10 nb_razon_social $40
         nu_ci_rif_mld $14 co_clave_alfab $1 co_instrumento $1 co_entidad $2 co_ciudad $2;
  do n = 1 to 12;
    id = cats('ID', put(n, z3.));
    nb_archivo = 'ARCH0001.TXT';
    co_archivo = 1; st_archivo = '5'; st_proc_archivo = '1';
    fe_hora_conexion = dhms('01JAN2016'd, 9, 0, 0);
    co_institucion = 101; co_referencia = cats('REF', put(n, z4.));
    co_concepto = 12; nb_razon_social = cats('EMPRESA ', n);
    co_clave_alfab = 'J'; nu_ci_rif_mld = cats('J0000', put(n, z4.));
    in_tipo_operacion = 1; co_instrumento = 'D'; co_moneda = 'USD';
    mo_movimiento = 1000 + n * 10.5;
    ts_cambio_bs_div = 6.3; ts_cambio_div = 1;
    fe_movimiento = dhms('01JAN2016'd, 0, 0, 0); fe_valor = dhms('02JAN2016'd, 0, 0, 0);
    co_activ_econ = 5; co_entidad = '01'; co_ciudad = '02';
    output;
  end;
  drop n;
run;

data div.movimientos_certificacion_full;
  set div.Sinex_muestra;
  nu_oper_movim = _n_;
  if _n_ = 3 then mo_movimiento = mo_movimiento + 5;
  if _n_ = 6 then mo_movimiento = mo_movimiento - 0.5;
  if _n_ = 9 then mo_movimiento = mo_movimiento - 20;
run;
