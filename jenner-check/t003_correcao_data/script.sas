*ANÁLISE SOBRE A VARIÁVEL DE DATA DA BASE DE CADASTRO PRODUTO;

*Declara o atalho para library da Alura;
LIBNAME alura ".";

*Verificação da base de Cadastro Produto - versão 2;
PROC FREQ
 data=alura.cadastro_produto_v2;
 table Data;
RUN;

DATA teste1;
	set alura.cadastro_produto_v2;
WHERE data = .;
RUN;

DATA teste2;
	set alura.cadastro_produto_v2;
WHERE nome = "Soccer"
	or nome = "Forgotten Echo"
	or nome = "Fireshock";
RUN;

*Simplificando código;
DATA teste2;
	set alura.cadastro_produto_v2;
WHERE nome in ("Soccer","Forgotten Echo","Fireshock");
RUN;

PROC FREQ
	data=teste2;
	table nome*data
		/list missing;
RUN;

*Filtrando direto na base e simplificando o código;
PROC FREQ
	data=alura.cadastro_produto_v2
		(where= (nome in ("Soccer","Forgotten Echo","Fireshock")));
	table nome*data
		/list missing;
RUN;

*MÚTIPLOS CONDICIONAIS;
DATA teste2;
set alura.cadastro_produto_v2;

IF data = . and nome = "Fireschock" 	THEN data = 201706;ELSE
IF data = . and nome = "Forgotten Echo" THEN data = 201411;	ELSE
IF data = . and nome = "Soccer" 		THEN data = 201709;

RUN;

*Como deixar o código acima mais rápido: pedir primeiro para verificar o missing;
DATA teste2;
set alura.cadastro_produto_v2;

IF data = . THEN DO;
	IF data = . and nome = "Fireschock" 	THEN data = 201706;ELSE
	IF data = . and nome = "Forgotten Echo" THEN data = 201411;	ELSE
	IF data = . and nome = "Soccer" 		THEN data = 201709;
END;

RUN;

*Corrigindo os missings;
DATA teste2;
set alura.cadastro_produto_v2;

IF data = . THEN DO;
	SELECT (nome);
		WHEN ("Fireschock" )	data = 201706;
		WHEN ("Forgotten Echo") data = 201411;
		WHEN ("Soccer" )		data = 201709;
		OTHERWISE; *Caso contrário, nao faça nada;
	END;
END;

RUN;

*VERIFICANDO;
PROC FREQ
	data=alura.cadastro_produto_v2
		(where= (nome in ("Soccer","Forgotten Echo","Fireshock")));
	table nome*data
		/list missing;
RUN;
