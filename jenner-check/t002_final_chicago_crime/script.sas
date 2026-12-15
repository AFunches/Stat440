/* Mark Belsis */
/* Final_Project Submission */



/* Read in Chicago Crimes from 2010 (Crimes_-_2010.csv) */
data ChicagoCrime2010;
	infile datalines DSD firstobs=2;
	length CaseNumber $8 Date $22 Block $35 Offense $26 Description $41 LocationType $31 Location $30;
	input CaseNumber $ Date $ Block $ IUCR $ Offense $ Description $ LocationType $ Arrest $ Domestic $ Beat Ward Code $ XCoordinate YCoordinate Year Latitude Longitude Location;
	label CaseNumber = 'Unique ID of case incident'
		Date = 'Date of crime'
		Block = 'Block of incident'
		IUCR = 'Illinois Uniform Crime Reporting code to classify criminal incidents'
		Offense = 'Classification of crime'
		Description = 'More in depth description of the crime'
		LocationType = 'Description of location such as Street, Apartment, Residence, etc.'
		Arrest = 'TRUE or FALSE variable on whether an arrest was made'
		Domestic = 'TRUE or FALSE variable on whether the crime was domestic'
		Beat = 'Indicates beat (police geographical area) in which crime occurred.'
		Ward = 'An numerical ID for a local authority area'
		Year = 'Year of crime';
datalines;
Case Number,Date,Block,IUCR,Primary Type,Description,Location Description,Arrest,Domestic,Beat,Ward,FBI Code,X Coordinate,Y Coordinate,Year,Latitude,Longitude,Location
HX100000,02/25/2010 02:50:00 PM,071XX W MADISON ST,0486,ASSAULT,SIMPLE,APARTMENT,true,false,666,2,08B,1100000,1800000,2010,41.762137,-87.787933,"(41.762137, -87.787933)"
HX100037,04/19/2010 07:01:00 PM,017XX W MADISON ST,0486,BATTERY,SIMPLE,SIDEWALK,false,true,2290,2,08B,1100001,1800001,2010,41.981975,-87.707031,"(41.981975, -87.707031)"
HX100074,12/21/2010 06:25:00 PM,050XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,CTA TRAIN,false,false,1828,42,08B,1100002,1800002,2010,41.891525,-87.765961,"(41.891525, -87.765961)"
HX100111,02/02/2010 03:33:00 PM,003XX W MADISON ST,0486,NARCOTICS,SIMPLE,,true,false,1202,28,08B,1100003,1800003,2010,41.705015,-87.780266,"(41.705015, -87.780266)"
HX100148,11/11/2010 10:08:00 PM,073XX W MADISON ST,0486,THEFT,SIMPLE,SIDEWALK,true,false,673,28,08B,1100004,1800004,2010,41.780417,-87.62624,"(41.780417, -87.62624)"
HX100185,02/24/2010 04:58:00 PM,074XX W MADISON ST,0486,ASSAULT,SIMPLE,RESTAURANT,true,true,210,28,08B,1100005,1800005,2010,41.732617,-87.648143,"(41.732617, -87.648143)"
HX100222,05/18/2010 04:16:00 PM,096XX W MADISON ST,0486,CRIMINAL DAMAGE,SIMPLE,APARTMENT,false,false,980,9,08B,1100006,1800006,2010,41.926676,-87.617338,"(41.926676, -87.617338)"
HX100259,09/07/2010 02:19:00 PM,085XX W MADISON ST,0486,NARCOTICS,SIMPLE,RESIDENCE,false,false,1204,2,08B,1100007,1800007,2010,41.811226,-87.70841,"(41.811226, -87.70841)"
HX100296,07/05/2010 06:10:00 PM,060XX W MADISON ST,0486,THEFT,SIMPLE,RESTAURANT,false,true,2467,17,08B,1100008,1800008,2010,41.870516,-87.783973,"(41.870516, -87.783973)"
HX100333,05/22/2010 10:21:00 PM,086XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,STREET,false,false,795,42,08B,1100009,1800009,2010,41.994355,-87.699712,"(41.994355, -87.699712)"
HX100370,02/04/2010 06:03:00 PM,049XX W MADISON ST,0486,NARCOTICS,SIMPLE,RESIDENCE,false,true,2027,28,08B,1100010,1800010,2010,41.77,-87.643834,"(41.77, -87.643834)"
HX100407,09/23/2010 08:44:00 PM,046XX W MADISON ST,0486,BURGLARY,SIMPLE,SCHOOL PUBLIC BUILDING,true,true,644,24,08B,1100011,1800011,2010,41.925256,-87.752765,"(41.925256, -87.752765)"
HX100444,11/06/2010 09:24:00 PM,057XX W MADISON ST,0486,ASSAULT,SIMPLE,SIDEWALK,true,false,1698,28,08B,1100012,1800012,2010,41.704881,-87.614159,"(41.704881, -87.614159)"
HX100481,07/12/2010 08:21:00 PM,086XX W MADISON ST,0486,BATTERY,SIMPLE,APARTMENT,false,false,2271,24,08B,1100013,1800013,2010,41.816991,-87.605916,"(41.816991, -87.605916)"
HX100518,10/14/2010 09:34:00 PM,095XX W MADISON ST,0486,BATTERY,SIMPLE,CTA TRAIN,false,true,2454,5,08B,1100014,1800014,2010,41.749068,-87.681312,"(41.749068, -87.681312)"
HX100555,03/14/2010 01:33:00 PM,032XX W MADISON ST,0486,ROBBERY,SIMPLE,RESIDENCE,true,false,1109,24,08B,1100015,1800015,2010,41.996895,-87.651773,"(41.996895, -87.651773)"
HX100592,11/28/2010 11:52:00 PM,088XX W MADISON ST,0486,BURGLARY,SIMPLE,RESIDENCE,false,true,1572,27,08B,1100016,1800016,2010,41.819599,-87.755671,"(41.819599, -87.755671)"
HX100629,11/05/2010 04:25:00 PM,019XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,STREET,true,true,1878,2,08B,1100017,1800017,2010,41.760416,-87.755047,"(41.760416, -87.755047)"
HX100666,05/13/2010 05:05:00 PM,065XX W MADISON ST,0486,CRIMINAL DAMAGE,SIMPLE,CTA TRAIN,true,false,604,17,08B,1100018,1800018,2010,41.870847,-87.704753,"(41.870847, -87.704753)"
HX100703,02/11/2010 09:03:00 PM,051XX W MADISON ST,0486,ASSAULT,SIMPLE,RESTAURANT,false,true,1661,5,08B,1100019,1800019,2010,41.813913,-87.615802,"(41.813913, -87.615802)"
HX100740,10/02/2010 05:41:00 PM,079XX W MADISON ST,0486,THEFT,SIMPLE,APARTMENT,true,false,1462,27,08B,1100020,1800020,2010,41.74311,-87.727682,"(41.74311, -87.727682)"
HX100777,01/18/2010 06:58:00 PM,014XX W MADISON ST,0486,BURGLARY,SIMPLE,SCHOOL PUBLIC BUILDING,false,true,893,28,08B,1100021,1800021,2010,41.72498,-87.745631,"(41.72498, -87.745631)"
HX100814,03/27/2010 10:11:00 PM,089XX W MADISON ST,0486,BATTERY,SIMPLE,SCHOOL PUBLIC BUILDING,false,false,1568,9,08B,1100022,1800022,2010,41.83479,-87.646277,"(41.83479, -87.646277)"
HX100851,09/23/2010 05:59:00 PM,066XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,RESTAURANT,false,false,174,24,08B,1100023,1800023,2010,41.701581,-87.700983,"(41.701581, -87.700983)"
;
run;



/* Read in Chicago Crimes from 2018 (Crimes_-_2018.csv) */
data ChicagoCrime2018;
	infile datalines DSD firstobs=2;
	length ID $8 CaseNumber $8 Date $22 Update $22 Block $35 Offense $26 Description $41 LocationType $31 Location $30;
	input ID $ CaseNumber $ Date $ Block $ IUCR $ Offense $ Description $ LocationType $ Arrest $ Domestic $ Beat District Ward Community Code $ XCoordinate YCoordinate Year Update Latitude Longitude Location;
	label CaseNumber = 'Unique ID of case incident'
		ID= 'ID of observation'
		Code = 'FBI Code of Offense'
		Date = 'Date of crime'
		Update = 'Date crime record was updated'
		Block = 'Block of incident'
		IUCR = 'Illinois Uniform Crime Reporting code to classify criminal incidents'
		Offense = 'Classification of crime'
		Description = 'More in depth description of the crime'
		LocationType = 'Description of location such as Street, Apartment, Residence, etc.'
		Arrest = 'TRUE or FALSE variable on whether an arrest was made'
		Domestic = 'TRUE or FALSE variable on whether the crime was domestic'
		Beat = 'Indicates beat (police geographical area) in which crime occurred.'
		District = 'District Number crime occured in'
		Ward = 'An numerical ID for a local authority area'
		Community = 'Community Crime occured in'
		Year = 'Year of crime';
datalines;
ID,Case Number,Date,Block,IUCR,Primary Type,Description,Location Description,Arrest,Domestic,Beat,District,Ward,Community Area,FBI Code,X Coordinate,Y Coordinate,Year,Updated On,Latitude,Longitude,Location
12000000,JB105000,10/03/2018 04:25:00 PM,081XX W MADISON ST,0486,NARCOTICS,SIMPLE,SCHOOL PUBLIC BUILDING,false,true,2430,12,9,51,08B,1100000,1800000,2018,02/10/2018 03:50:01 PM,41.845171,-87.717825,"(41.845171, -87.717825)"
12000001,JB105037,08/26/2018 09:48:00 PM,050XX W MADISON ST,0486,ROBBERY,SIMPLE,SIDEWALK,true,false,2429,24,,23,08B,1100001,1800001,2018,02/10/2018 03:50:01 PM,41.784579,-87.637813,"(41.784579, -87.637813)"
12000002,JB105074,05/17/2018 02:27:00 PM,080XX W MADISON ST,0486,BATTERY,SIMPLE,SCHOOL PUBLIC BUILDING,false,false,2485,9,2,75,08B,1100002,1800002,2018,02/10/2018 03:50:01 PM,41.806578,-87.744381,"(41.806578, -87.744381)"
12000003,JB105111,08/21/2018 07:29:00 PM,049XX W MADISON ST,0486,CRIMINAL DAMAGE,SIMPLE,,true,true,347,10,2,18,08B,1100003,1800003,2018,02/10/2018 03:50:01 PM,41.720859,-87.773511,"(41.720859, -87.773511)"
12000004,JB105148,10/27/2018 07:47:00 PM,067XX W MADISON ST,0486,ROBBERY,SIMPLE,STREET,true,true,214,4,,54,08B,1100004,1800004,2018,02/10/2018 03:50:01 PM,41.900935,-87.631736,"(41.900935, -87.631736)"
12000005,JB105185,02/05/2018 01:24:00 PM,075XX W MADISON ST,0486,BATTERY,SIMPLE,SIDEWALK,true,true,197,8,28,2,08B,1100005,1800005,2018,02/10/2018 03:50:01 PM,41.982829,-87.697408,"(41.982829, -87.697408)"
12000006,JB105222,10/17/2018 07:41:00 PM,042XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,SCHOOL PUBLIC BUILDING,true,false,373,5,24,15,08B,1100006,1800006,2018,02/10/2018 03:50:01 PM,41.995478,-87.778917,"(41.995478, -87.778917)"
12000007,JB105259,09/04/2018 01:57:00 PM,089XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,RESTAURANT,true,false,1843,23,24,4,08B,1100007,1800007,2018,02/10/2018 03:50:01 PM,41.928706,-87.691117,"(41.928706, -87.691117)"
12000008,JB105296,05/08/2018 05:13:00 PM,065XX W MADISON ST,0486,THEFT,SIMPLE,SIDEWALK,false,false,458,24,5,63,08B,1100008,1800008,2018,02/10/2018 03:50:01 PM,41.83268,-87.65372,"(41.83268, -87.65372)"
12000009,JB105333,05/03/2018 11:32:00 PM,003XX W MADISON ST,0486,BURGLARY,SIMPLE,CTA TRAIN,false,false,2218,23,24,75,08B,1100009,1800009,2018,02/10/2018 03:50:01 PM,41.937038,-87.742668,"(41.937038, -87.742668)"
12000010,JB105370,09/13/2018 09:51:00 PM,030XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,RESTAURANT,true,true,723,4,27,9,08B,1100010,1800010,2018,02/10/2018 03:50:01 PM,41.769821,-87.793708,"(41.769821, -87.793708)"
12000011,JB105407,02/28/2018 09:37:00 PM,079XX W MADISON ST,0486,ROBBERY,SIMPLE,CTA TRAIN,true,true,2355,7,2,19,08B,1100011,1800011,2018,02/10/2018 03:50:01 PM,41.883334,-87.609529,"(41.883334, -87.609529)"
12000012,JB105444,09/23/2018 07:29:00 PM,082XX W MADISON ST,0486,BURGLARY,SIMPLE,CTA TRAIN,false,true,204,18,24,65,08B,1100012,1800012,2018,02/10/2018 03:50:01 PM,41.7766,-87.789332,"(41.7766, -87.789332)"
12000013,JB105481,01/12/2018 09:19:00 PM,082XX W MADISON ST,0486,CRIMINAL DAMAGE,SIMPLE,STREET,true,true,2159,4,27,64,08B,1100013,1800013,2018,02/10/2018 03:50:01 PM,41.9297,-87.764725,"(41.9297, -87.764725)"
12000014,JB105518,06/25/2018 04:30:00 PM,083XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,SCHOOL PUBLIC BUILDING,true,false,1125,12,28,36,08B,1100014,1800014,2018,02/10/2018 03:50:01 PM,41.768703,-87.784997,"(41.768703, -87.784997)"
12000015,JB105555,09/08/2018 01:51:00 PM,007XX W MADISON ST,0486,THEFT,SIMPLE,SIDEWALK,true,true,132,24,42,11,08B,1100015,1800015,2018,02/10/2018 03:50:01 PM,41.708475,-87.716362,"(41.708475, -87.716362)"
12000016,JB105592,11/14/2018 11:53:00 PM,062XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,SCHOOL PUBLIC BUILDING,true,true,2340,9,24,50,08B,1100016,1800016,2018,02/10/2018 03:50:01 PM,41.820697,-87.781997,"(41.820697, -87.781997)"
12000017,JB105629,09/19/2018 11:33:00 PM,014XX W MADISON ST,0486,MOTOR VEHICLE THEFT,SIMPLE,CTA TRAIN,false,false,1698,18,28,30,08B,1100017,1800017,2018,02/10/2018 03:50:01 PM,41.983488,-87.773612,"(41.983488, -87.773612)"
12000018,JB105666,07/28/2018 04:57:00 PM,037XX W MADISON ST,0486,BURGLARY,SIMPLE,SCHOOL PUBLIC BUILDING,true,false,423,17,27,64,08B,1100018,1800018,2018,02/10/2018 03:50:01 PM,41.758302,-87.650977,"(41.758302, -87.650977)"
12000019,JB105703,10/03/2018 08:34:00 PM,043XX W MADISON ST,0486,NARCOTICS,SIMPLE,RESIDENCE,true,false,2342,13,17,71,08B,1100019,1800019,2018,02/10/2018 03:50:01 PM,41.708215,-87.707933,"(41.708215, -87.707933)"
12000020,JB105740,09/19/2018 06:43:00 PM,091XX W MADISON ST,0486,CRIMINAL DAMAGE,SIMPLE,APARTMENT,false,false,2425,12,28,12,08B,1100020,1800020,2018,02/10/2018 03:50:01 PM,41.964707,-87.687582,"(41.964707, -87.687582)"
12000021,JB105777,03/04/2018 08:12:00 PM,050XX W MADISON ST,0486,THEFT,SIMPLE,SIDEWALK,true,true,450,10,24,13,08B,1100021,1800021,2018,02/10/2018 03:50:01 PM,41.885718,-87.627475,"(41.885718, -87.627475)"
12000022,JB105814,04/17/2018 06:23:00 PM,081XX W MADISON ST,0486,BATTERY,SIMPLE,RESTAURANT,true,true,369,14,2,13,08B,1100022,1800022,2018,02/10/2018 03:50:01 PM,41.88508,-87.744175,"(41.88508, -87.744175)"
12000023,JB105851,05/19/2018 01:53:00 PM,002XX W MADISON ST,0486,ASSAULT,SIMPLE,STREET,true,true,245,12,28,71,08B,1100023,1800023,2018,02/10/2018 03:50:01 PM,41.88364,-87.618773,"(41.88364, -87.618773)"
;
run;



/* Proc Contents for general overview of both datasets */
proc contents data=ChicagoCrime2010;
run;

proc contents data=ChicagoCrime2018;
run;



/* Proc Sort for both datasets */
proc sort data=ChicagoCrime2010 out=ChicagoCrime2010_Sorted;
	by Date;
run;
	
proc sort data=ChicagoCrime2018 out=ChicagoCrime2018_Sorted;
	by Date;
run;



/* Merging both datasets */
data ChicagoCrime;
	merge ChicagoCrime2010_Sorted ChicagoCrime2018_Sorted;
	by Date;
	length CaseNumber $8 ID $8 Date $22 Update $22 Block $35 Offense $26 Description $41 LocationType $31 Location $30;
	label CaseNumber = 'Unique ID of case incident'
		ID= 'ID of observation'
		Code = 'FBI Code of Offense'
		Date = 'Date of crime'
		Update = 'Date crime record was updated'
		Block = 'Block of incident'
		IUCR = 'Illinois Uniform Crime Reporting code to classify criminal incidents'
		Offense = 'Classification of crime'
		Description = 'More in depth description of the crime'
		LocationType = 'Description of location such as Street, Apartment, Residence, etc.'
		Arrest = 'TRUE or FALSE variable on whether an arrest was made'
		Domestic = 'TRUE or FALSE variable on whether the crime was domestic'
		Beat = 'Indicates beat (police geographical area) in which crime occurred.'
		District = 'District Number crime occured in'
		Ward = 'An numerical ID for a local authority area'
		Community = 'Community Crime occured in'
		Year = 'Year of crime';
run;

proc contents data=ChicagoCrime;
run;



/* Data Cleaning and Validation */

/* The two SQL statements below were originally one but were split for easier copying for the results of the report */
proc sql;
select count(*) as n 'Total number of the observations',
	nmiss(CaseNumber) as nm_cn 'Number of the missing values for Case Number',
	nmiss(Date) as nm_date 'Number of the missing values for Date',
	nmiss(Block) as nm_block 'Number of the missing values for Block',
	nmiss(IUCR) as nm_IUCR 'Number of the missing values for IUCR',
	nmiss(Offense) as nm_offense 'Number of the missing values for Offense',
	nmiss(Description) as nm_description 'Number of the missing values for Description',
	nmiss(LocationType) as nm_locationtype 'Number of the missing values for LocationType',
	nmiss(Arrest) as nm_arrest 'Number of the missing values for Arrest',
	nmiss(Domestic) as nm_domestic 'Number of the missing values for Domestic',
	nmiss(Beat) as nm_beat 'Number of the missing values for Beat'

from ChicagoCrime;
quit;



proc sql;
select
	nmiss(Ward) as nm_ward 'Number of the missing values for Ward',
	nmiss(Code) as nm_code 'Number of the missing values for Code',
	nmiss(XCoordinate) as nm_xcoordinate 'Number of the missing values for XCoordinate',
	nmiss(YCoordinate) as nm_ycoordinate 'Number of the missing values for YCoordinate',
	nmiss(Year) as nm_year 'Number of the missing values for Year',
	nmiss(Latitude) as nm_latitude 'Number of the missing values for Latitude',
	nmiss(Longitude) as nm_longitude 'Number of the missing values for Longitude',
	nmiss(Location) as nm_location 'Number of the missing values for Location'
from ChicagoCrime;
quit;
	
proc print data=ChicagoCrime;
	where CaseNumber is missing;
run;

proc print data=ChicagoCrime;
	where LocationType is missing;
run;
proc print data=ChicagoCrime;
	where Ward is missing;
run;

proc freq data=ChicagoCrime NLEVELS;
	tables _all_ / noprint;
run;

proc freq data=ChicagoCrime noprint;
	table CaseNumber / out=ChicagoCrime_cases;
run;

proc print data=ChicagoCrime_cases;
	where Count > 1;
run;

			/*		QUESTIONS		*/
/* Question 1 How might crime rate change across mayor’s near the end of their term? */
title 'Exercise 1';

proc freq data=ChicagoCrime;
	tables Offense*Year / nocol nocum;
run;

proc freq data=ChicagoCrime;
	tables Year / nocol nocum;
run;




/* Question 2 Which wards have the highest crime rate and what type of crimes? Is this consistent across years? */
title 'Exercise 2';

/* 2010 */
title2 'Top 5 Wards: 2010';
proc freq data=ChicagoCrime NOPRINT;
	where Year = 2010;
	tables Ward / nocol nocum out=Freq2010;
run;

data Freq2010_cleaned;
	set Freq2010;
	where Ward IS NOT MISSING;
run;

proc sort data=Freq2010_cleaned out=Freq2010_sorted;
	by descending COUNT;
run;

proc print data=Freq2010_sorted (obs=5) noobs;
run;

/* 2018 */
title2 'Top 5 Wards: 2018';
proc freq data=ChicagoCrime NOPRINT;
	where Year = 2018;
	tables Ward / nocol nocum out=Freq2018;
run;

data Freq2018_cleaned;
	set Freq2018;
	where Ward IS NOT MISSING;
run;

proc sort data=Freq2018_cleaned out=Freq2018_sorted;
	by descending COUNT;
run;

proc print data=Freq2018_sorted (obs=5) noobs;
run;



/* 2010 */
proc freq data=ChicagoCrime NOPRINT;
	tables Offense*Ward /nocol nocum out = offense2010(drop=Percent);
	where Year = 2010 and Ward in (28,24,42,2,27);
run;

			/* Ward 2 */
title2 'Top 5 Offenses, Ward 2 in 2010';
proc sort data=offense2010 out=offense2010_ward2;
	where Ward = 2;
	by descending Count;
run;

proc print data=offense2010_ward2 (obs=5) noobs;
run;

			/* Ward 24 */
title2 'Top 5 Offenses, Ward 24 in 2010';
proc sort data=offense2010 out=offense2010_ward24;
	where Ward = 24;
	by descending Count;
run;

proc print data=offense2010_ward24 (obs=5) noobs;
run;

			/* Ward 27 */
title2 'Top 5 Offenses, Ward 27 in 2010';
proc sort data=offense2010 out=offense2010_ward27;
	where Ward = 27;
	by descending Count;
run;

proc print data=offense2010_ward27 (obs=5) noobs;
run;

			/* Ward 28 */
title2 'Top 5 Offenses, Ward 28 in 2010';
proc sort data=offense2010 out=offense2010_ward28;
	where Ward = 28;
	by descending Count;
run;

proc print data=offense2010_ward28 (obs=5) noobs;
run;

			/* Ward 42 */
title2 'Top 5 Offenses, Ward 42 in 2010';
proc sort data=offense2010 out=offense2010_ward42;
	where Ward = 42;
	by descending Count;
run;

proc print data=offense2010_ward42 (obs=5) noobs;
run;

/* 2018 */
title2 '2018';
proc freq data=ChicagoCrime NOPRINT;
	tables Offense*Ward /nocol nocum out = offense2018(drop=Percent);
	where Year = 2018 and Ward in (28,24,42,2,27);
run;

			/* Ward 2 */
title2 'Top 5 Offenses, Ward 2 in 2018';
proc sort data=offense2018 out=offense2018_ward2;
	where Ward = 2;
	by descending Count;
run;

proc print data=offense2018_ward2 (obs=5) noobs;
run;

			/* Ward 24 */
title2 'Top 5 Offenses, Ward 24 in 2018';
proc sort data=offense2018 out=offense2018_ward24;
	where Ward = 24;
	by descending Count;
run;

proc print data=offense2018_ward24 (obs=5) noobs;
run;

			/* Ward 27 */
title2 'Top 5 Offenses, Ward 27 in 2018';
proc sort data=offense2018 out=offense2018_ward27;
	where Ward = 27;
	by descending Count;
run;

proc print data=offense2018_ward27 (obs=5) noobs;
run;

			/* Ward 28 */
title2 'Top 5 Offenses, Ward 28 in 2018';
proc sort data=offense2018 out=offense2018_ward28;
	where Ward = 28;
	by descending Count;
run;

proc print data=offense2018_ward28 (obs=5) noobs;
run;

			/* Ward 42 */
title2 'Top 5 Offenses, Ward 42 in 2018';
proc sort data=offense2018 out=offense2018_ward42;
	where Ward = 42;
	by descending Count;
run;

proc print data=offense2018_ward42 (obs=5) noobs;
run;




/* Question 3 Are crimes more likely to occur in a particular location like a street or residence? */
title 'Exercise 3';
proc freq data=ChicagoCrime;
	tables Offense*LocationType /nocol nocum;
run; /*Can combine offense types with multiple levels like airport, cta, hospital etc */

proc freq data=ChicagoCrime;
	tables LocationType / nocol nocum out=top10crimelocations;
run; 

proc sort data=top10crimelocations;
	by descending Count;
run;

proc print data=top10crimelocations (OBS=10) noobs;
run;





