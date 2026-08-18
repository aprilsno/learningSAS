/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 9
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-09-20
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

* Run a proc univariate on sashelp.bweight;
/* sashelp.bweight is not in the bundled sashelp catalog here; substituted
   sashelp.heart, keeping the same sort-then-univariate-by-group shape:
   momedlevel -> smoking_status, momwtgain -> weight */

proc sort data = sashelp.heart out = heart;
	by smoking_status;
run;

proc univariate data = heart plots;
	title 'Plots of heart Data';
	by smoking_status;
	var weight;
	ods select plots;
run;

/* Run a proc freq on sashelp.heart (originally class.dm, an external
   course-shared dataset not available outside the class file share;
   the crosstab below reuses the same PROC FREQ / plots= options against
   the bundled heart data) */

proc freq data = sashelp.heart;
	title 'Sex by Weight_Status in Heart Data';
	tables sex*weight_status / norow nocol plots=(freqplot(groupby=row twoway=cluster));
run;

* End code;
