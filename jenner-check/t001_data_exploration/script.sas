options validvarname=v7;
run;

/* Carregando o conjunto de dados como credit data e inspecionando elementos*/

data creditcard;
	input Time Amount Class :$1.;
	datalines;
0 149.62 0
0 2.69 0
1 378.66 0
1 123.50 0
2 69.99 0
2 3.67 0
4 4.99 0
7 40.80 0
9 93.20 0
10 3.68 0
12 7.80 0
12 9.99 0
13 29.99 0
14 1.00 0
15 57.50 0
16 15.00 0
18 0.89 0
20 250.00 0
22 11.50 0
23 76.30 0
406 0.00 1
472 529.00 1
4462 239.93 1
6986 59.00 1
7519 1.00 1
8528 1.00 1
;
run;



/* Verificando características gerais do conjunto de dados */

proc contents data=creditcard;
run;

/* Visualizando 5 primeira linhas */

proc print data=creditcard (obs=5);
	var Time Amount Class;
run;


/* Verificando Valores Distribuição da Concessão dos Valores de Crédito*/

proc univariate data=creditcard ;
	var Amount;
run;


/* Verificando Valores Distribuição da Concessão dos Valores de Crédito*/

proc freq data=creditcard ;
	tables Class;
	title "Frequência das Concessões - Fraudulentas ou Não";
run;

/* Somente 0.17% das concessões de crédito resultaram em fraude  */



/* Volume Total Transacionado por Categoria  */

proc sgplot data = creditcard;
	format Amount dollar8.2;
	vbar Class / response=Amount stat=sum ;
	title 'Valor Total Transacionado em Não Fraudes e Fraudes';
	
run;


proc sgplot data=creditcard ;
	format Amount dollar8.2;
	vbar Class / response=Amount stat=mean;
	title 'Valor Médio Transacionado em Não Fraudes e Fraudes';

run;



/* Normalizando os valores transacionados */


data logamount;
	set creditcard;
	log_amount = log(Amount + 2);
	
run;	

/* Box plot das Fraudes e Não Fraudes   */

proc sgplot data=logamount ;
	format Amount dollar8.2;
	vbox Amount / category=Class;
	title "Volume de Crédito Movimentado em Fraudes e Não Fraudes";

run;


proc sgplot data=logamount ;
	vbox log_amount / category=Class;
	title "Volume de Crédito Movimentado em Fraudes e Não Fraudes - Normalizado";

run;



proc sgplot data=creditcard;
	where Class="0";
	series y=Amount x=Time; 
	title "Transações Não Fraudulentas ao Longo do Tempo";

run;



proc sgplot data=creditcard;
	where Class="1";
	series y=Amount x=Time; 
	title "Transações Fraudulentas ao Longo do Tempo";

run;






/*  */

