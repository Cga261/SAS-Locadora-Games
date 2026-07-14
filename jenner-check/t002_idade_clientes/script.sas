*ANÁLISE DAS CARACTERÍSTICAS DO CLIENTES
Qual perfil de idade dos clientes?
Estimativa e caracteríticas das pessoas que alugam games com a empresa;

* 1) Fazer a declaração da biblioteca;
LIBNAME alura ".";

*Relembrando o conteúdo da base de clientes: CEP, email, estado civil, nascimento, nome, sexo e telefone;
PROC CONTENTS data=alura.cadastro_cliente_v2; RUN;

*Podemos também dar uma olhada na base clientes com o código abaixo:;
PROC PRINT data=alura.cadastro_cliente_v2;RUN;

*Verifica-se que a data de nascimento dos clientes está como Char, ou seja, texto.
Para cálculo da idade, precisamos trasnformar esses valores em número.
Para transforma char em número, usa-se o DATA para criar uma variável chamada data_nascimento;

DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
FORMAT data_nascimento YYMMDD10.;
PROC PRINT data=cad_cli_idade;RUN;

*Podemos também deixar no formato que estamos acostumados: DDMMYY;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
FORMAT data_nascimento DDMMYYD10.;
PROC PRINT data=cad_cli_idade;RUN;

*Para calcularmos uma idade também é necessário criar a data de hoje;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
hoje = today();
FORMAT data_nascimento DDMMYYD10.;
PROC PRINT data=cad_cli_idade;RUN;

*Devemos colocar uma data de referência fixa para efeito de estudo - 01/12/2017;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
hoje = mdy(12,1,2017);
FORMAT data_nascimento DDMMYYD10. hoje DDMMYYD10. ;
PROC PRINT data=cad_cli_idade;RUN;

*Cálculo da idade dividindo por 365 e pegando parte inteira;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
hoje = mdy(12,1,2017);
idade = int((hoje-data_nascimento)/365);
FORMAT data_nascimento DDMMYYD10. hoje DDMMYYD10. ;
PROC PRINT data=cad_cli_idade;RUN;

*O SAS já tem função para cálculo de intervalo de tempos: INTCK;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
hoje = mdy(12,1,2017);
idade = intck ('YEAR', data_nascimento, hoje);
FORMAT data_nascimento DDMMYYD10. hoje DDMMYYD10. ;
PROC PRINT data=cad_cli_idade;RUN;

*Contagem contínua com o argumento 'c';
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
hoje = mdy(12,1,2017);
idade = intck ('YEAR', data_nascimento, hoje, 'c');
FORMAT data_nascimento DDMMYYD10. hoje DDMMYYD10. ;
PROC PRINT data=cad_cli_idade;RUN;

*Comparando os dois tipos de contagem através de um FILTRO;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
data_nascimento = input(nascimento, YYMMDD10.);
hoje = mdy(12,1,2017);
idade1 = intck ('YEAR', data_nascimento, hoje);
idade2 = intck ('YEAR', data_nascimento, hoje, 'c');
FORMAT data_nascimento DDMMYYD10. hoje DDMMYYD10. ;
if idade1 ~= idade2;
PROC PRINT data=cad_cli_idade;RUN;

*Simplificando o código com a contagem contínua;
DATA cad_cli_idade;
set alura.cadastro_cliente_v2;
idade= intck ('YEAR', input(nascimento, YYMMDD10.),mdy(12,1,2017), 'c');
*Imprime a base;
PROC PRINT data=cad_cli_idade;RUN;
