options obs=100; /* cap input rows for the captured run */

/* This bundle's script.sas is adapted from
   STAT6250-02_s17-team-6_project1_data_analysis_by_CY.sas. The original
   script sets its working directory with an OS `X "cd ...";` command and
   then `%include`s data_preparation.sas, which downloads
   Homicide_2000-2014.xls (FBI Supplementary Homicide Reports data, sourced
   in that file from https://www.kaggle.com/murderaccountability/
   homicide-reports.csv) over HTTP and builds homicide_analytic_file with
   PROC IMPORT + a KEEP/RETAIN DATA step.

   Jenner's sandbox has no OS shell access and no outbound HTTP fetch, so
   the OS command + %include + PROC IMPORT were replaced with an inline
   DATA step (kept in script.sas itself, so the bundle also runs as a
   single self-contained file via /v1/quick) that builds
   homicide_analytic_file directly, matching the exact column list
   data_preparation.sas retains (City State Year Month Incident Crime_Type
   Crime_Solved Victim_Sex Victim_Age Victim_Race Victim_Ethnicity
   Perpetrator_Sex Perpetrator_Age Perpetrator_Race Perpetrator_Ethnicity
   Relationship Weapon Victim_Count Perpetrator_Count). The rows are
   invented sample data in the same shape as the source columns/domains
   (state names, weapon categories, crime-solved Yes/No) -- not copied
   from the real file. The PROC FREQ analysis in script.sas is
   byte-identical to the repo's script. */
