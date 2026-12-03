PROC MEANS DATA=study NWAY N MEAN MEDIAN STD MIN MAX;
	CLASS ARM;
	VAR AGE;
	OUTPUT OUT=age_summary 
	MEAN=Mean_Age
	N=N
	MEDIAN=Median_Age
	STD=Std_Age
	MIN=Min_Age
	MAX=Max_Age;
RUN;

PROC FREQ DATA=study;
	TABLES SEX*ARM;
RUN;

PROC PRINT DATA=lab_results;
RUN;

PROC SORT DATA=lab_results;
	BY USUBJID;
	RUN;

PROC TRANSPOSE DATA=lab_results OUT=lab_wide;
	BY USUBJID;
	ID VISIT;
	VAR LBSTRESN;
RUN;

PROC PRINT DATA=lab_wide;
run;

DATA lab_change;
	SET lab_wide;
	CHANGE=Week4-Baseline;
run;

PROC PRINT DATA=lab_change;
RUN;
	
PROC SQL;
	SELECT l.USUBJID, l.Baseline, l.Week4, l.CHANGE, s.ARM
	FROM lab_change as l
	INNER JOIN study AS s
		ON l.USUBJID=s.USUBJID;
QUIT;

PROC SQL;
	SELECT s.ARM,
	AVG(l.CHANGE) AS Mean_Change
	FROM lab_change as l
	INNER JOIN study AS s
		ON l.USUBJID=s.USUBJID
	GROUP BY s.ARM;
QUIT;

PROC PRINT DATA=lab_change;
RUN;

DATA lab_missing;
	set lab_wide;
	IF MISSING(Baseline) OR MISSING(Week4);
RUN;

DATA lab_change;
	SET lab_wide;
	IF NOT MISSING(Week4) AND NOT MISSING(Baseline) THEN CHANGE=Week4-Baseline;
RUN;

PROC PRINT lab_change;
run;

PROC SQL;
	SELECT s.ARM,
	COUNT(l.CHANGE) AS N,
	AVG(l.CHANGE) AS Mean_Change
	FROM lab_change as l
	INNER JOIN study AS s
		ON l.USUBJID=s.USUBJID
	GROUP BY s.ARM;
QUIT;