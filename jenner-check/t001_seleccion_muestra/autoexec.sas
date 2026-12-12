/* cap input rows for the captured run */
options obs=100;

/* stand-in for the external DIV library: a small mock of div.archivo_test1 */
libname div ".";
data div.archivo_test1;
  length nb_archivo $12;
  do co_archivo = 1 to 20;
    nb_archivo = cats('arch', put(co_archivo, z4.), '.txt');
    st_archivo = 5;
    st_proc_archivo = 1;
    co_origen_archivo = 3;
    if mod(co_archivo, 7) = 0 then st_archivo = 4;
    output;
  end;
run;
