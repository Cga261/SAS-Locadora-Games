
* PROGRAMA PARA ANÁLISE DA BASE DE CADASTRO PRODUTO;

*Declara o atalho para library da Alura;
LIBNAME alura "/home/u64421382/AluraPlay";

* Detalhamento do meu diretório da Alura;
PROC DATASETS
	lib=ALURA DETAILS;
RUN;

* Verificação do conteúdo da base cadastro_produto;
PROC CONTENTS
	data=alura.cadastro_produto;
RUN;

*Impressão da base cadastro_produto;
PROC PRINT
	data=alura.cadastro_produto;
RUN;

*Criação das variáveis Gênero, Plataforma e Nome;
PROC FREQ
	data=alura.cadastro_produto nlevels;
	table genero plataforma nome;
RUN;

*Criação de um nova base com a variável Flag de Lançamento;
DATA teste;
set alura.cadastro_produto;

IF data > 201606
	THEN lancamento = 1;
	ELSE lancamentO = 0;
	
IF data < 201401
	THEN antigo = 1;
	ELSE antigo = 0;
RUN;

*Retira coluna de observação;
PROC PRINT
	data=teste noobs;
RUN;

*Criação de tabelas de frequência com variáveis Lançamento e Antigos;
PROC FREQ
	data=teste;
	table lancamento;
	table lancamento antigo;
RUN;

*Criação de tabela de frequência cruzada das variáveis Gênero e Lançamento - sem mostrar % de colunas, % de linhas e frequência;
PROC FREQ
	data=teste;
	table genero*lancamento
	/nocol norow nofreq;
RUN;

*Criação de tabela de frequência cruzada das variáveis Gênero e Plataforma;
PROC FREQ
    data = alura.cadastro_produto nlevels;
    table nome genero*plataforma;
    RUN;

*Criação de tabela de frequência cruuzada das variáveis Plataforma e Gênero - sem mostrar % e frequência;
PROC FREQ
    data = alura.cadastro_produto;
    table plataforma*genero
    / nopercent nofreq;
RUN;

*Criação de tabela de frequência cruzada das variáveis Nome e Gênero em formato de lista;
PROC FREQ
	data=alura.cadastro_produto nlevels;
	table nome;
	table nome*genero
	/LIST;
RUN;

*Salvando a base intermediária no diretório AluraPlay;
DATA alura.cadastro_produto_v2;
set teste;
rename lancamento = flag_lancamento;
label Genero = "Gênero"
	lancamento = "Marca 1 para jogos que são lançcamento e 0 para antigos";
RUN;

*Verificação se base cadastro_produto_v2 foi criada corretamente;
PROC CONTENTS
	data=alura.cadastro_produto_v2;
RUN;



