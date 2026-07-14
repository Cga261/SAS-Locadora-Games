/* cap input rows for the captured run */
options obs=100;

/* Point the 'alura' library at a local, writable path so the script's
   LIBNAME statement and its permanent-dataset writes resolve in isolation. */
libname alura ".";

/* Seed a small sample of alura.cadastro_produto that matches the shape the
   script reads: nome/genero/plataforma (char) and data (YYYYMM numeric). */
data alura.cadastro_produto;
    length nome $20 genero $12 plataforma $12;
    input nome $ genero $ plataforma $ data;
    datalines;
Soccer Esporte PS4 201709
Forgotten_Echo Aventura Xbox .
Fireshock Acao PC 201706
Speed_Rivals Corrida PS4 201503
Galaxy_Quest Aventura PC 201812
Kart_Mania Corrida Switch 201406
Dungeon_Depths RPG PC 201311
Ocean_Blitz Esporte Xbox 201605
Mystic_Realm RPG PS4 201902
Pixel_Punch Luta Switch 201401
Star_Voyager Aventura PC 201607
Cyber_Strike Acao Xbox 201310
;
run;
