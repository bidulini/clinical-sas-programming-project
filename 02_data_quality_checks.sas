PROC CONTENTS DATA=study;
RUN;

/*jedinstveni setovi*/

PROC SQL;
	SELECT	
		COUNT(*) AS Total_Records,
		COUNT(DISTINCT USUBJID) AS Unique_Subjects
		from study;
quit;
/*nedostajuci identifikatori*/

PROC SQL;
	SELECT COUNT(*) as Missing_USUBJID
	from study
	where missing(USUBJID);
quit;
/*duplikati*/

PROC SQL;
	SELECT	
		USUBJID,
		COUNT(*) AS Number_of_Records
	FROM study
	GROUP BY USUBJID
	HAVING COUNT(*) > 1;
QUIT;
/*dozvoljene vrednosti za pol*/

PROC SQL;
	SELECT *
	FROM study
	WHERE SEX NOT IN ("F","M");
QUIT;

PROC SQL;
	SELECT *
	FROM study
	WHERE MISSING(SEX);
QUIT;

PROC SQL;
	SELECT *
	FROM study
	WHERE MISSING(ARM);
QUIT;

PROC SQL;
	SELECT *
	FROM study
	WHERE MISSING(AGE);
QUIT;

PROC SQL;
	SELECT *
	FROM study
	WHERE AGE<18 OR AGE>80;
QUIT;

DATA study_issues;
	SET study_test;
	
	IF MISSING(USUBJID)
	OR MISSING(SEX)
	OR SEX NOT IN("F","M")
	OR MISSING(ARM)
	OR ARM NOT IN("Drug","Control")
	OR MISSING (AGE)
	OR AGE<18
	OR AGE>80;
RUN;

PROC PRINT DATA=study_issues;
run;

DATA study_test;
	set study;
	
	IF USUBJID='SUBJ-003' THEN AGE=95;
RUN;

PROC SQL;
	SELECT USUBJID,
	COUNT(*) AS NUmber_of_records
	FROM study
	group by USUBJID
	HAVING COUNT(*)>1;
QUIT;