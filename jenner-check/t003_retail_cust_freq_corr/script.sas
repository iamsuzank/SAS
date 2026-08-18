/* Adapted from p1_EDA_Retail_Sales_Analysis/EDA_Retail_sales_analysis.sas
   (iamsuzank/SAS) for Jenner compatibility testing. The source script reads
   custfile.csv / transfile.csv with PROC IMPORT from a hardcoded local path
   (/home/u63049952/BAN210/Project/...); here the first 12 rows of each of
   this repo's own custfile.csv and transfile.csv are inlined via DATALINES,
   since the runner only ever uploads script text, never sibling data files.
   The region/source/payment/gender cleanup DATA step, PROC FREQ, the SGPLOT
   bar charts, and the PROC SQL customer/transaction join are all reproduced
   from the source logic. */

data cust;
	infile datalines dsd dlm=',';
	length region_of_country $1 source_code $1 preferred_payment_type $1 gender $1 type_of_card $2;
	input customer_id year_of_birth :$10. tenure_date :$10. region_of_country $
		type_of_card $ gender $ source_code $ preferred_payment_type $
		income education Number_in_house credit_score;
	datalines;
1,1963-07-10,2014-10-04,m,1,m,G,a,57737,19,2,342
2,1996-03-11,2013-04-06,l,1,f,H,A,104299,18,1,385
3,1977-12-16,2015-02-08,M,1,F,,a,43672,15,1,383
4,1970-04-24,,,1,F,H,a,32802,11,1,373
5,1972-01-29,2018-07-07,K,1,,H,A,147643,20,2,378
6,,2010-09-16,k,1,m,H,A,106941,20,2,312
7,1961-04-27,2013-05-09,L,1,m,,b,114927,20,1,327
8,,2016-12-05,m,1,F,R,B,71008,19,2,395
9,1996-04-04,2015-10-14,L,1,f,R,c,95156,15,1,303
10,1993-01-06,2011-07-30,l,1,f,G,C,136115,14,2,395
11,1975-01-28,,k,1,M,G,C,94944,11,2,362
12,1993-02-11,2014-03-13,m,1,M,G,a,113167,10,1,335
;
run;

/* cleaning categorical columns the way the source script does */
data cust1;
	set cust;
	region_of_country1=upcase(compress(region_of_country));
	source_code1=upcase(compress(source_code));
	preferred_payment_type1=upcase(compress(preferred_payment_type));
	gender1=upcase(compress(gender));
	drop region_of_country source_code gender preferred_payment_type;
run;

proc freq data=cust1;
	tables region_of_country1 source_code1 gender1 preferred_payment_type1/missing;
run;

title "Distribution # of customers by region";

proc sgplot data=cust1;
	hbar region_of_country1/missing datalabel colorstat=freq dataskin=matte
		categoryorder=respdesc;
	yaxis label="Region of Country";
	xaxis label="Num. of Customers";
run;

title;

data trans;
	infile datalines dsd dlm=',';
	input customer_id transaction_date :$10. transaction_type $ amount;
	datalines;
1,2019-01-11,A,1107
1,2018-12-19,B,800
2,2019-01-07,C,816
2,2018-08-12,A,789
3,2018-07-26,A,720
3,2017-06-22,B,1098
4,2018-09-30,C,898
4,2018-11-10,A,1127
5,2017-03-28,B,915
5,2019-07-12,C,802
6,2018-09-30,C,1158
6,2017-12-16,A,1031
7,2017-10-03,A,714
7,2018-05-18,B,895
8,2018-11-19,C,719
8,2018-02-03,A,801
9,2018-04-03,A,746
9,2019-04-02,B,1020
10,2017-06-29,C,968
10,2018-01-24,A,1130
11,2018-02-01,A,502
11,2018-05-04,B,670
12,2017-01-13,B,480
12,2016-06-11,C,984
;
run;

proc freq data=trans;
run;

title "Distribution # of transaction_type";

proc sgplot data=trans;
	vbar transaction_type/ fillattrs=(color=CXe6cade) datalabel missing datalabel
		colorstat=freq dataskin=matte categoryorder=respdesc;
	xaxis label="transaction type";
	yaxis label="Num of transction";
	yaxis grid;
run;

title;

/* join trans file and cust file, same as the source's analytical_file step */
proc sql;
	Create Table analytical_file as
	Select c.*,t.*
	from cust1 as c inner join trans as t
	ON c.customer_id= t.customer_id;
quit;

title "Cust-Trans Combined File";

proc print data=analytical_file(obs=10);
run;

title;
