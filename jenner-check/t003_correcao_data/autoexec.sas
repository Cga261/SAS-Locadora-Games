/* cap input rows for the captured run */
options obs=100;

/* Point the 'alura' library at a local, writable path so the script's
   LIBNAME resolves in isolation. */
libname alura ".";

/* Seed alura.cadastro_produto_v2 with the shape the script reads: nome (char)
   and data (YYYYMM numeric) with some missing values, so the WHERE filters and
   the SELECT/WHEN missing-imputation logic have real rows to act on. */
data alura.cadastro_produto_v2;
    length nome $20 genero $12 plataforma $12;
    input nome $ genero $ plataforma $ data;
    datalines;
Soccer Esporte PS4 .
Forgotten_Echo Aventura Xbox .
Fireshock Acao PC .
Speed_Rivals Corrida PS4 201503
Galaxy_Quest Aventura PC 201812
Kart_Mania Corrida Switch 201406
Dungeon_Depths RPG PC 201311
Ocean_Blitz Esporte Xbox 201605
Mystic_Realm RPG PS4 201902
Pixel_Punch Luta Switch 201401
;
run;
