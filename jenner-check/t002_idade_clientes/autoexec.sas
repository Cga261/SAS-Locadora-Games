/* cap input rows for the captured run */
options obs=100;

/* Point the 'alura' library at a local, writable path so the script's
   LIBNAME statement resolves in isolation. */
libname alura ".";

/* Seed a small sample of alura.cadastro_cliente_v2 matching the shape the
   script reads: nascimento is a CHAR date in YYYY-MM-DD, which the script
   converts with input(nascimento, YYMMDD10.). */
data alura.cadastro_cliente_v2;
    length nome $20 sexo $1 estado_civil $12 nascimento $10 email $30;
    input nome $ sexo $ estado_civil $ nascimento $ email $;
    datalines;
Ana F Solteiro 1991-03-06 ana@play.com
Bruno M Casado 1985-11-20 bruno@play.com
Carla F Casado 1978-01-15 carla@play.com
Diego M Solteiro 2001-07-31 diego@play.com
Elisa F Solteiro 1996-12-25 elisa@play.com
Felipe M Casado 1969-05-02 felipe@play.com
Gabi F Solteiro 1988-10-25 gabi@play.com
Hugo M Solteiro 1993-08-09 hugo@play.com
Ines F Casado 1974-02-28 ines@play.com
Joao M Solteiro 2000-01-01 joao@play.com
;
run;
