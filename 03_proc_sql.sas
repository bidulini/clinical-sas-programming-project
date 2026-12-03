PROC SQL;
	SELECT ARM,
	COUNT(*) as Number_of_subjects,
	AVG(AGE) AS Mean_Age	
	from study
	group by ARM;
QUIT;

PROC SQL;
	SELECT ARM,
	COUNT(*) AS Number_of_Subjects,
	AVG(AGE) as Mean_age
	from study
	WHERE AGE>40
	group by ARM;
QUIT;

PROC SQL;
	SELECT USUBJID, AGE,
	CASE	
		WHEN AGE>=40 THEN 'Older'
		ELSE 'Younger'
	END AS AGE_GROUP
	from study;
QUIT;



PROC SQL;
	SELECT
	CASE	
		WHEN AGE>=40 THEN 'Older'
		ELSE 'Younger'
	END AS AGE_GROUP,
	COUNT(*) as Number_of_subjects
	from study
	group by AGE_GROUP;
QUIT;

DATA lab_results;
	LENGTH USUBJID $8 VISIT $10 LABTEST $3 LBSTRESN 8;
	INPUT  USUBJID $ VISIT $ LABTEST $ LBSTRESN;
DATALINES;
SUBJ-001 Baseline HGB 13.2
SUBJ-001 Week4 HGB 13.8
SUBJ-002 Baseline HGB 12.1
SUBJ-002 Week4 HGB 12.5	
;
RUN;

PROC PRINT DATA=lab_results;
run;

PROC SQL;
	SELECT s.USUBJID, s.AGE, s.ARM, l.VISIT, l.LBSTRESN
	from study AS s
	LEFT JOIN lab_results AS l
	ON s.USUBJID=l.USUBJID
	WHERE MISSING(l.USUBJID);
QUIT;

