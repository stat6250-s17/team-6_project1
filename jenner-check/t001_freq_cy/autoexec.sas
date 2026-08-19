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
   this autoexec replaces the OS command + %include + PROC IMPORT with an
   inline DATA step that builds homicide_analytic_file directly, matching
   the exact column list data_preparation.sas retains (City State Year
   Month Incident Crime_Type Crime_Solved Victim_Sex Victim_Age Victim_Race
   Victim_Ethnicity Perpetrator_Sex Perpetrator_Age Perpetrator_Race
   Perpetrator_Ethnicity Relationship Weapon Victim_Count
   Perpetrator_Count). The rows below are invented sample data in the same
   shape as the source columns/domains (state names, weapon categories,
   crime-solved Yes/No) -- not copied from the real file. The PROC FREQ
   analysis below this point is byte-identical to the repo's script. */

data homicide_analytic_file;
    length City $20 State $20 Month $10 Crime_Type $30 Crime_Solved $3
           Victim_Sex $7 Victim_Race $30 Victim_Ethnicity $10
           Perpetrator_Sex $7 Perpetrator_Race $30 Perpetrator_Ethnicity $10
           Relationship $12 Weapon $12;
    input City $ State $ Year Month $ Incident Crime_Type $ Crime_Solved $
          Victim_Sex $ Victim_Age Victim_Race $ Victim_Ethnicity $
          Perpetrator_Sex $ Perpetrator_Age Perpetrator_Race $
          Perpetrator_Ethnicity $ Relationship $ Weapon $
          Victim_Count Perpetrator_Count;
    datalines;
Anchorage Alaska 2000 January 1 Murder Yes Female 25 Black Unknown Male 28 Black Unknown Wife Handgun 0 0
Anchorage Alaska 2000 January 2 Murder Yes Female 31 White Unknown Male 18 Native_American Unknown Unknown Handgun 0 1
Phoenix Arizona 2001 March 1 Manslaughter Yes Male 1 Asian Unknown Male 12 Asian Unknown Family Blunt_Object 0 0
LosAngeles California 2002 June 1 Murder No Female 29 White Unknown Unknown 0 Unknown Unknown Unknown Knife 0 0
LosAngeles California 2002 July 1 Murder Yes Male 32 White Unknown Male 39 White Unknown Stranger Rifle 0 2
Sacramento California 2003 August 1 Murder Yes Male 30 White Unknown Male 20 White Unknown Stranger Handgun 0 4
Sacramento California 2003 September 1 Murder Yes Male 21 White Unknown Male 21 Black Unknown Acquaintance Handgun 0 0
Tucson Arizona 2004 October 1 Murder No Male 40 White Unknown Unknown 0 Unknown Unknown Unknown Handgun 0 0
Chicago Illinois 2000 November 1 Murder Yes Female 33 Native_American Unknown Male 20 White Unknown Stranger Blunt_Object 0 0
Chicago Illinois 2001 December 1 Manslaughter Yes Male 3 White Unknown Male 19 Native_American Unknown Acquaintance Blunt_Object 0 0
Newark NewJersey 2002 January 1 Murder No Male 45 Black Unknown Female 17 Black Unknown Girlfriend Knife 0 0
Newark NewJersey 2003 February 1 Murder Yes Female 22 White Unknown Male 25 White Unknown Husband Handgun 0 1
Miami Florida 2004 March 1 Murder Yes Male 55 White Unknown Male 30 White Unknown Stranger Handgun 0 1
Miami Florida 2000 April 1 Murder No Male 19 Black Unknown Unknown 0 Unknown Unknown Unknown Strangulation 0 0
Orlando Florida 2001 May 1 Murder Yes Female 8 Black Unknown Male 16 Black Unknown Acquaintance Handgun 0 0
Orlando Florida 2002 June 1 Murder Yes Male 60 White Unknown Male 45 White Unknown Neighbor Shotgun 0 0
Springfield Illinois 2003 July 1 Murder Yes Female 27 Asian Unknown Male 29 Asian Unknown Boyfriend Knife 0 0
Springfield Illinois 2004 August 1 Manslaughter No Male 5 White Unknown Unknown 0 Unknown Unknown Unknown Blunt_Object 0 0
Trenton NewJersey 2000 September 1 Murder Yes Male 41 Black Unknown Male 38 Black Unknown Acquaintance Handgun 0 3
Trenton NewJersey 2001 October 1 Murder Yes Female 34 White Unknown Male 12 White Unknown Son Blunt_Object 0 0
Tampa Florida 2002 November 1 Murder No Male 24 White Unknown Unknown 0 Unknown Unknown Unknown Rifle 0 0
Tampa Florida 2003 December 1 Murder Yes Female 16 Black Unknown Male 44 Black Unknown Stepfather Firearm 0 1
Peoria Illinois 2004 January 1 Murder Yes Male 50 White Unknown Female 47 White Unknown Wife Knife 0 0
Peoria Illinois 2000 February 1 Manslaughter Yes Male 2 Black Unknown Male 22 Black Unknown Acquaintance Blunt_Object 0 0
;
run;
