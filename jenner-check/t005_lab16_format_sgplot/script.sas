/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 16
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-10-13
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

* 1. Use a proc format to create a format for a numeric variable;
proc format;
	value num
	0 = "No"
	1 = "Yes"
	;
run;

* 2. Use a proc format to create a format for a numeric variable;
title "2. Catalog with Information About Informats/Formats";
proc format fmtlib;
	value school
	0 = "Unknown"
	1 = "High School"
	2 = "College/University"
	3 = "Graduate Studies"
	;
run;

/* 3. Create a stacked vbar using sashelp.bweight;
   sashelp.bweight is not in the bundled sashelp catalog here.
   Substituted sashelp.heart: smoker (0/1, derived below) takes the
   role of married (num. format), and educ_level (0-3, derived from
   weight_status) takes the role of momedlevel (school. format) -
   same two-format, grouped-vbar exercise as the original. */
data heart2;
	set sashelp.heart;
	smoker = (smoking > 0);
	if weight_status = "Normal" then educ_level = 1;
	else if weight_status = "Overweight" then educ_level = 2;
	else educ_level = 0;
run;

proc sgplot data = heart2;
	title "Vertical Bars of heart Data";
	vbar smoker / group=educ_level seglabel name="vbar";
	format educ_level school.;
	format smoker num.;
	keylegend "vbar"/ across=1 position=NW location=inside;
run;

* End of code;
