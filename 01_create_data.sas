/* 1. Create synthetic study data */

DATA study;
    LENGTH STUDYID $9 USUBJID $8 SEX $1 ARM $7;
    INPUT STUDYID $ USUBJID $ AGE SEX $ ARM $;
    DATALINES;
STUDY-101 SUBJ-001 34 F Drug
STUDY-101 SUBJ-002 51 M Control
STUDY-101 SUBJ-003 29 F Drug
STUDY-101 SUBJ-004 46 M Control
STUDY-101 SUBJ-005 38 F Drug
STUDY-101 SUBJ-006 62 M Control
STUDY-101 SUBJ-007 41 M Drug
STUDY-101 SUBJ-008 33 F Control
STUDY-101 SUBJ-009 55 F Drug
STUDY-101 SUBJ-010 27 M Control
STUDY-101 SUBJ-011 44 F Drug
STUDY-101 SUBJ-012 49 M Control
;
RUN;

/* 2. Inspect the data */

PROC PRINT DATA=study;
RUN;

/* 3. Check categorical variables */

PROC FREQ DATA=study;
    TABLES SEX ARM / MISSING;
RUN;

/* 4. Describe age */

PROC MEANS DATA=study N NMISS MEAN MEDIAN STD MIN MAX;
    VAR AGE;
RUN;

/* 5. Describe age by treatment group */

PROC MEANS DATA=study N MEAN MEDIAN MIN MAX;
    CLASS ARM;
    VAR AGE;
RUN;

/* 6. Check duplicate subject IDs */

PROC SORT DATA=study
          OUT=study_sorted
          NODUPKEY
          DUPOUT=duplicate_subjects;
    BY USUBJID;
RUN;

/* 7. Check missing age values */

PROC MEANS DATA=study N NMISS;
    VAR AGE;
RUN;

/* 8. Separate valid records and records needing review */

DATA study_test;
    SET study;

    IF USUBJID = 'SUBJ-003' THEN AGE = 95;
RUN;

DATA study_test_missing;
	SET study;
	
	IF USUBJID = "SUBJ-004" THEN USUBJID="";
RUN;

DATA study_valid study_issues;
    SET study_test_missing;

    IF SEX IN ('F', 'M') AND
       ARM IN ('Drug', 'Control') 
       AND not missing(USUBJID)
       AND (AGE>=18 and AGE=<80)
       THEN
        OUTPUT study_valid;
    ELSE
        OUTPUT study_issues;
RUN;

/* 9. Inspect quality-control results */

PROC PRINT DATA=study_sorted;
    TITLE "Sorted Study Data";
RUN;

PROC PRINT DATA=duplicate_subjects;
    TITLE "Duplicate Subject IDs - Review";
RUN;

PROC PRINT DATA=study_issues;
    TITLE "Records Requiring Data Quality Review";
RUN;

TITLE;

PROC SQL;
	SELECT COUNT(*) AS Total_Records
	FROM study;
	
	SELECT COUNT(DISTINCT USUBJID) AS Unique_Subjects
	FROM study;
run;