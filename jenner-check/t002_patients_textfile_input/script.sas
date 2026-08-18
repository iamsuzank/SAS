/* Adapted from BAN110/lecture2.sas (iamsuzank/SAS) for Jenner compatibility
   testing. The source INFILE reads a fixed-width text file from a local
   path ('/home/u63049952/BAN110ZAA/Week2/Patients.txt'); here the same 20
   rows from that repo's own BAN110/Patients.txt are inlined via
   INFILE DATALINES so the bundle needs no uploaded data file (the runner
   only ever sends script text, never sibling data files - see README).
   The @column INPUT statement, PROC FREQ, and every string-cleaning DATA
   step below are reproduced verbatim from the lecture. */

data Patients;
	infile datalines;

	input @1 Patno $3.
		  @4 Account_no $7.
		  @11 Gender $1.
		  @12 VisitDate mmddyy10.
		  @22 HR 3.
		  @25 SBP 3.
		  @28 DBP 3.
		  @31 Dx $7.
		  @38 AE 1.;
	datalines;
001CT14882M06/12/2012 69124 86713.4100
002MD78461M06/04/2010 76130 80047.5701
003DE51381f06/22/2013 70 56 70108.5100
004CT37146M05/18/2013 76112 84669.8600
005DE00080F04/08/2012 91106 84078.1600
005DE00080F04/08/2012 91106 84078.1600
006DE37709M07/27/2014 71104 88967.5700
007VT56383F01/13/2014 63128 80640.2601
008PA67069F09/28/2013 79124 72020.1200
009MD68313F03/15/1956 82132 64894.4000
007NJ90043M08/06/2010 83130102564.8700
011NY60612F07/03/2010 68110 78530.abc0
012CT77620M08/21/2014 70124 78904.4900
013MD45188M01/21/2012 50160 92985.2700
014ME78686F03/21/2012 83110 90064.4800
050PA37838M03/09/2011 32118 90692.4700
016DE11937F10/21/2020 65 92 84865.7301
017VT16711F06/27/2011 83112 80533.3600
018NY79484F09/20/2012 81124 90257.9400
019NJ49593M10/17/2012 62210 92177.8600
;
run;

/* 2. Report can be printed as well */

proc print data=Patients;
run;

/* 4. In order to further explore data, we can use proc freq */

proc freq data=Patients;
	tables Gender Account_no Patno;
run;

/* 5. There are several built-in functions in SAS to perform cleaning. One of such is upcase */

data Clean_Data;
	set Patients;

	Gender = upcase(Gender);
run;

proc print data=Clean_Data;
run;

/* 6. Data step can be used to perform some conditional statements and check for missing values */

data Clean_Data;
	set Patients;

	Gender = upcase(Gender);

	if missing(Gender) then put "Missing Gender Value";
run;

/* In Data step we can use if statement to perform the following actions */

data Clean_Data;
	set Patients;

	Gender = upcase(Gender);

	if Gender not in ('M', 'F') then put "Invalid Gender";
run;

/* 8. BTW, in proc step var can be used to display only specific columns */

proc print data=Clean_Data;
	var Gender Patno Account_no;
	where Gender not in ('M', 'F');
run;

/* 9. Spaces can be trimmed to one space in the middle of the words */

data demo;
	Name = " Seneca  College ";
	New_Name = compbl(Name);
run;

/* 11. Strip is used to remove the leading spaces */

data demo2;
	Name = "  Seneca College   ";
	New_Name = strip(Name);
run;

/* 12. Compress can be used to remove specific characters */

data demo3;
	Name = "Seneca College";
	New_Name = compress(Name, "e");
run;

proc print data=demo;
run;

proc print data=demo2;
run;

proc print data=demo3;
run;
