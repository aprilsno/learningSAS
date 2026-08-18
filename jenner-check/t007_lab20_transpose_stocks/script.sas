/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 20
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-11-01
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

* 3. Use proc transpose on stocks;

proc sort data = sashelp.stocks out = stocks;
	by date;
run;

proc transpose data = stocks out = stocks_trans (drop = _name_);
	by date;
	id stock;
	var open;
run;

* 4. Create a series graph on stocks_trans;

proc sgplot data = stocks_trans;
	title "Series graph of intel stock data";
	series x = date y = intel;
run;

* End of code;
