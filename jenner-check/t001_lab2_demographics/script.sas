/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 2
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-08-23
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

* Run a PROC CONTENTS;
* (sashelp.demographics is not in Jenner's bundled sashelp catalog;
*  substituted sashelp.class, the standard SAS teaching table, to keep
*  the same PROC CONTENTS / PROC PRINT exercise runnable);
proc contents data=sashelp.class;
run;

* Run a PROC PRINT;
proc print data=sashelp.class (obs=8);
run;

*Create completely new data;
data Demographics;
	first_name = "Sara";
	last_name = "O'Brien";
	age = 20;
run;

*Run a PROC CONTENTS on new data set;
proc contents data=Demographics;
run;

* End of code;
