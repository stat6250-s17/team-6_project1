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
title1
'Research Quesiton: Which state has the most number of homicides from 2000-2004?'
;

title2
'Rationale: This should reveal which state is has a murder rate problem.'
;

footnote1
'California has the most number of homicides from 2000-2004.'
;

footnote2
'However, the number of crimes solved vs. not solved is something to note. 60% of the crimes are solved in California but only 48% of crimes in Illnois are solved.'
;

*
Methodlogy: Use PROC PRINT to print the number of incidences by state
from the temporary dataset created in the data-prep file.

limitations: This methodology does not take into consideration the population size of the state.

Possible Follow-up Steps: Take into consideration the size of the state population size to calculate number of homicides per 100k people.
;

proc freq data=homicide_analytic_file order=freq
    ;
    table
        State*Crime_Solved
    ;
run;
title;
footnote;




title1
'Research Question: How many homicides involving males vs. females uses guns as the weapon?'
;

title2
'Rationale: This should give insights to if there is a particular link between use of guns in homicides and the sex of the victim.'
;

footnote1
'The number of incidences involving a male victim and a gun is about 6x greater than number of incidences involving a female victim and a gun'
;

footnote2
'The stats is very eye-opening. A follow-up analysis would be to see if the perpetrator is more likely to be male or female when the weapon is a gun. I would hypothesis that it is likely male.'
;

footnote3
'Another follow-up question is what weapon is more prominent when it involves the female sex.'
;

*
Methodolody: Use proc print to create a temp data file with homicide involving
handguns

Limitations: This only takes into consideration handguns. However, we also
have rifles and shotguns which could be classify in the same bucket.

Possible Follow-up Steps: Format the table so that handguns, rifles, and
shotguns are considered under firearms and then look at the gender
differences between the victim's sex (and also the perpetrator's sex).
;

proc freq data=homicide_analytic_file order=freq
    ;
    table
       Weapon*Victim_Sex
    ;
run;
title;
footnote;



title1
'Research Question: How many crimes are solved among the different groups of victims by race/ethnicity?'
;

title2
'Rationale: This will show  if the rate of crimes solve for minorities are lower or highest than that of white victims.'
;

footnote1
'The output shows that about 80% of homicides involving victims that are white are solved while only 63% of homicides involving victims that are black are solved.'
;

footnote2
'The results shows the stark reality of racial issues in the country. A follow-up analysis would be to understand why this is. Is there any information in the data to suggest any differences other than race.'
;

*
Methodology: Use Proc Print to print freqency of crime solved.

Limitations: This only looks at crimes that were solved. It is also
interesting to be able to compare crimes that were solved vs. crimes that
were not solved by ethnicity group.

Possible Follow-up Steps: A possible follow-up is to run a tabulate
that has yes and no (for crime solved) as the column and the
ethnicity of the victim as the row with incidence calculated for
each.
;

proc freq data=homicide_analytic_file order=freq
    ;
    table
        Victim_Race*Crime_Solved
    ;
run;
title;
footnote;
