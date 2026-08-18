/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 17
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-10-13
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

* 1. Create a new temp data set of dates;
data dates;
	/* call streaminit pins the random stream so this bundle's captured
	   run is reproducible; the original lab used the default
	   (time-seeded) stream */
	call streaminit(20211013);
	format date date9.;
	do date = "01Oct2021"d to "31Dec2021"d;
		u = rand("Uniform");
		output;
	end;
run;

* 2. print November records;
proc print data = dates noobs;
	title "2. November Dates and Random Numbers";
	where date > "31Oct2021"d and date < "01Dec2021"d;
	format u 5.3;
run;

* 3. Create a temporary data set with sashelp.stocks;
data stocks;
	set sashelp.stocks;
	where stock = "IBM" and date = "01Dec05"d;
	do i = 1 to 5;
		adjclose = adjclose * 1.11;
		date = intnx('year', '01Dec05'd, i);
		output;
	end;
	keep stock date adjclose;
run;

* 4. Print stocks data;
proc print data = stocks;
	title "4. Stocks Data";
run;

* 5. Modify #3;
data stocks2;
	set sashelp.stocks;
	where stock = "IBM" and date = "01Dec05"d;
	i = 0;
	do until(adjclose > 200);
		i = i + 1;
		adjclose = adjclose * 1.11;
		date = intnx('year', '01Dec05'd, i);
		output;
	end;
	keep stock date adjclose;
run;

* 6. Print #5;
proc print data = stocks2;
	title "6. Stocks Data w/ Conditional Do Loop";
run;

* End of code;
