/* Adapted from BAN110/lecture5.sas (iamsuzank/SAS) for Jenner compatibility testing.
   Sections 1-4 (finding Min_Score via three approaches, sorting, and PROC MEANS)
   and section 6/7 (deriving a Grade from a Marks column, including missing-value
   handling) are reproduced verbatim from the source lecture. Only the SASHELP.-
   dependent sections later in the file were left out, since they don't need any
   adaptation to run on Jenner and are not part of what this bundle demonstrates. */

/* 1. Sum and Average are pretty handy derived variables */
data Scores;
	length ID $ 3;
	input ID $ Score1-Score3;
	Min_Score=min(Score1, Score2, Score3);
	datalines;
1 90 95 98
2 78 77 75
3 88 91 92
4 80 75 55
5 66 87 93
6 78 88 98
7 62 82 72
;

proc print data=Scores;
run;

/* 2. Another way to find minimum is by using of */
data Scores;
	length ID $ 3;
	input ID $ Score1-Score3;
	Min_Score=min(of Score1-Score3);
	datalines;
1 90 95 98
2 78 77 75
3 88 91 92
4 80 75 55
5 66 87 93
6 78 88 98
7 62 82 72
;

	/* 3. Finding minimum for the whole column */
data Scores;
	length ID $ 3;
	input ID $ Score1-Score3;
	Min_Score=min(Score1, Score2, Score3);
	datalines;
1 90 95 98
2 78 77 75
3 88 91 92
4 80 75 55
5 66 87 93
6 78 88 98
7 62 82 72
;

proc sort data=Scores;
	by Min_Score;
run;

proc print data=Scores (obs=1);
	var ID Min_Score;
run;

/* 4. Another way of finding the minimum value is using proc means */
data Scores;
	length ID $ 3;
	input ID $ Score1-Score3;
	Min_Score=min(Score1, Score2, Score3);
	datalines;
1 90 95 98
2 78 77 75
3 88 91 92
4 80 75 55
5 66 87 93
6 78 88 98
7 62 82 72
;

proc means data=Scores maxdec=2;
	var Min_Score;
run;

/* 6. Missing Values can create problems in analysis */
data missing_test;
	Input Marks;

	if marks=. then
		Grade='NA';
	else if marks >=90 then
		Grade='A';
	else if marks >=80 then
		Grade='B';
	else if marks >=70 then
		Grade='C';
	else if marks >=60 then
		Grade='D';
	else if marks < 60 then
		Grade='F';
	Datalines;
70
88
.
90
.
65
;

proc print data=missing_test;
run;

/* 7. It is important to replace the missing values or deal with them properly. One of the ways of replacing missing
values is by using Proc standard which would replace the missing values by the mean. */
data missing_test;
	Input Marks;
	Datalines;
70
88
.
90
.
65
;

proc Standard data=missing_test Replace out=missing_test_fixed;
	var marks;
run;

data missing_test_final;
	set missing_test_fixed;

	if marks >=90 then
		Grade='A';
	else if marks >=80 then
		Grade='B';
	else if marks >=70 then
		Grade='C';
	else if marks >=60 then
		Grade='D';
	else if marks < 60 then
		Grade='F';
run;

proc print data=missing_test_final;
run;
