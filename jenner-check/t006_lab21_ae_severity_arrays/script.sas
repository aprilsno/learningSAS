/****************************************************************************
*
* Project 		: BIOS 511 Course
*
* Program name 	: Lab 21
*
* Author 		: Sara O'Brien
*
* Date created 	: 2021-11-03
*
*****************************************************************************/

%put %upcase(no)TE: Program being run by 730317945;
options nofullstimer;

* Start of code;

/* The original pulls class.ae from a course-shared file link
   (~/my_shared_file_links/...) that only exists inside the class
   environment. Substituted a small mock AE dataset with the same
   AESOC / AETERM / AESEV shape the DATA step below expects, so the
   array + retain + first./last. logic runs unmodified. */
data ae_raw;
	length aesoc $30 aeterm $30 aesev $10;
	input aesoc $ aeterm $ aesev $;
	datalines;
Infections Bronchitis MILD
Infections Bronchitis MODERATE
Infections Bronchitis MILD
Infections Bronchitis SEVERE
Infections Bronchitis MODERATE
GI_Disorders Nausea MILD
GI_Disorders Nausea MILD
GI_Disorders Nausea MODERATE
Nervous_System Headache MILD
Nervous_System Headache SEVERE
Nervous_System Headache MODERATE
Nervous_System Headache MODERATE
;
run;

* 1. Count of severity for AEs;

proc sort data = ae_raw out = aesort;
	by aesoc aeterm aesev;
run;

data ae;
	set aesort;
	by aesoc aeterm aesev;
		array severity{3} $ _temporary_ ('MILD' 'MODERATE' 'SEVERE');
		array vars{3} mild moderate severe;
		retain mild moderate severe 0;

		if first.aeterm then do i=1 to dim(vars);
			vars{i} = 0;
		end;

		do i=1 to dim(severity);
			if aesev = severity{i} then vars{i} = vars{i} + 1;
		end;

	if last.aeterm;
	keep aeterm aesoc mild moderate severe;
run;

* 2. Print bronchitis data;

proc print data = ae;
	title "2. Bronchitis Severity Counts";
	where aeterm = "Bronchitis";
run;

* End of code;
