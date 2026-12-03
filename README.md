# Clinical SAS Programming Project

An educational end-to-end Clinical SAS Programming portfolio project using synthetic clinical trial data. This project demonstrates clinical data preparation, data quality checks, SDTM and ADaM dataset creation, clinical analysis, Tables, Listings and Figures (TFL), and final data validation.

## Project Overview

This project simulates a small clinical trial with two treatment groups:

- Drug
- Control

The study includes 12 synthetic participants and demonstrates a simplified clinical data programming workflow, from raw data creation to analysis-ready datasets and clinical reporting outputs.

**Project type:** Educational portfolio project  
**Programming language:** SAS  
**Environment:** SAS Studio (SAS OnDemand for Academics)  
**Data:** Synthetic data created for learning purposes

## Project Objectives

The main objectives of this project are to:

- Create and structure clinical trial datasets using SAS DATA steps.
- Perform data quality checks and identify potential data issues.
- Use PROC SQL for data manipulation, aggregation, and joins.
- Create simplified SDTM domains.
- Build analysis-ready ADaM datasets.
- Perform basic clinical data analysis.
- Generate Tables, Listings and Figures (TFL).
- Conduct final dataset validation checks.

## Project Structure

```text
clinical-sas-programming-project/
│
├── README.md
│
├── sas-programs/
│   ├── 01_create_data.sas
│   ├── 02_data_quality_checks.sas
│   ├── 03_proc_sql.sas
│   ├── 04_clinical_analysis.sas
│   ├── 05_sdtm_domains.sas
│   ├── 06_adam_datasets.sas
│   ├── 07_tables_listings.sas
│   └── 08_final_validation.sas
│
└── outputs/
    ├── table1_demographics.png
    ├── table2_ae_summary.png
    ├── ae_listing.png
    ├── figure1_mean_age.png
    └── validation_summary.png
```

## Programming Workflow

| Program | Description |
|---|---|
| 01 – Create Data | Creation of synthetic clinical study datasets |
| 02 – Data Quality Checks | Checks for missing values, duplicates, and invalid data |
| 03 – PROC SQL | SQL queries, aggregations, filtering, and joins |
| 04 – Clinical Analysis | Descriptive statistics and basic clinical analysis |
| 05 – SDTM Domains | Creation of simplified DM and AE domains |
| 06 – ADaM Datasets | Creation of ADSL and ADAE analysis datasets |
| 07 – TFL | Demographic tables, AE summary, AE listing, and figure |
| 08 – Final Validation | Dataset consistency and data quality validation |

## Clinical Data Standards

The project demonstrates simplified implementations of:

### SDTM – Study Data Tabulation Model

- DM – Demographics
- AE – Adverse Events

### ADaM – Analysis Data Model

- ADSL – Subject-Level Analysis Dataset
- ADAE – Adverse Events Analysis Dataset

These datasets are educational examples and are not intended to represent fully CDISC-compliant production datasets.

## Tables, Listings and Figures

The project generates the following outputs:

- **Table 1:** Demographic and Baseline Characteristics
- ![Table 1](outputs/table1.png)
- **Table 2:** Summary of Adverse Events
- ![Table 2](outputs/table2.png)
- **Listing 1:** Individual Adverse Events
- ![AE Listing](outputs/AE_listing.png)
- **Figure 1:** Mean Age by Treatment Group
- ![Mean Age](outputs/figure1.png)
- **Final Validation Summary:** Summary of validation checks
- ![Validation Summary](outputs/validation.png)

## SAS Skills Demonstrated

- DATA and SET statements
- DATALINES and INPUT
- PROC CONTENTS
- PROC PRINT
- PROC SORT
- PROC FREQ
- PROC MEANS
- PROC TRANSPOSE
- PROC SQL
- SQL joins and aggregations
- DATA step processing
- Conditional logic (IF/THEN, CASE WHEN)
- SAS functions: MISSING, ROUND, PUT, CATX, CATX, STRIP
- PROC REPORT
- PROC SGPLOT
- Data validation and consistency checks

## Final Validation

The final validation program includes checks for:

- Participant count consistency between DM and ADSL.
- Duplicate subject identifiers.
- Missing key demographic variables.
- Referential integrity between ADAE and ADSL.
- ITT and Safety population flags.
- Adverse event data consistency.

**Validation result:** 7 out of 7 documented checks passed.

These checks are educational programming checks, not a formal independent CDISC conformance validation.

## Limitations

This is a small educational project based on synthetic data. It demonstrates selected clinical programming concepts but does not constitute a complete clinical trial submission package.

The project does not implement full CDISC SDTM/ADaM specifications, Define-XML, Pinnacle 21 validation, or production-level statistical programming requirements.

## Author

Created as part of my professional development in Clinical SAS Programming, clinical data analysis, and clinical data standards.

