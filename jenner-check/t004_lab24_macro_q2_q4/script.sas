/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 24
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-11-15
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

* 1. Turn on macro debugging variables;
options mprint;
options mlogic;
options symbolgen;

*2. Write a macro program;
%macro q2(lib=, ds=, class=, var=, stat=);
	title "&ds";
	ods noproctitle;
	proc means data = &lib..&ds &stat;
	class &class;
	var &var;
	output out=&ds._stats;
	run;
	proc print data = &ds._stats;
		title "&ds._stats";
		where _type_ = 1 and _stat_ = 'MEAN';
	run;
%mend q2;

/* 3. Execute the macro from #2;
   The original also called %q2(lib=class, ds=budget, ...) against the
   course-shared class.budget dataset, which is not available outside
   the class file share; kept the sashelp.baseball call, which already
   exercised the same macro unmodified */
%q2(lib=sashelp, ds=baseball, class=team, var=crhits crrbi, stat= mean);

* 4. Write a macro program;
%macro q4(ds=);
	title "&ds";
	%if &obs^=0 %then %do;
		proc print data = &ds (obs=5);
		run;
	%end;
%mend q4;

* 5. Execute the macro in #4;
%let obs=0;
%q4(ds=sashelp.cars);
%let obs=1;
%q4(ds=sashelp.class);

* End of code;
