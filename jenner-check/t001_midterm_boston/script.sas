/* <Alex Pope Funches> */
/* Midterm Project Submission */

data Work.Boston;
    infile datalines DLM= '09'X DSD firstobs=2;
    length TOWN $24;
    input  ObservationNumber Town TownNumber TractID Longitude Latitude MedV CMedV Crim ZN Industry Chas Nox Rooms
    		Age Distance Rad Tax PTRatio BProportion LStat;
    label MEDV='Vector of Median Values of Owner-Occupied Housing in USD 1000'
    	CMEDV ='Vector of Corrected Median Values of Owner-Occupied Housing in USD 1000'
    	Crim = 'Vector of Per Capita Crime'
    	Zn = 'Vector of Proportions of Residential Land Zoned for Lots Over 25,000 Sq Ft per Town'
    	Industry = 'Vector of Proportions of Non-Retail Business Acres per Town'
    	Chas = 'Factor Indicating if Tract Borders Charles River'
    	Nox = 'Vector of Nitric Oxide Concentration (Parts per 10 Million) per town'
    	Rooms = 'Average Number of Rooms per Dwelling'
    	Age = 'Vector of Proportions of Owner-Occupied Units Built Before 1940'
    	Distance = 'Vector of Weighted Distances to Five Boston Employment Centers'
    	Rad = 'Vector of Index of Accessibility to Radial Highways per Town'
    	Tax = 'Vector of Full Value Property-Tax Rate per USD 10,000 per Town'
    	PTRatio = 'Vector of Pupil-Teacher Ratios per Town'
    	BProportion = 'Proportion of Blacks per Town'
    	LStat = 'Vector of Percentage Values of Lower Status Population'; 
datalines;
OBS.	TOWN	TOWN#	TRACT	LON	LAT	MEDV	CMEDV	CRIM	ZN	INDUS	CHAS	NOX	RM	AGE	DIS	RAD	TAX	PTRATIO	B	LSTAT
1	Nahant	0	2011	-70.955000	42.255000	24.0	24.0	0.00632	18.0	2.31	0	0.538	6.575	65.2	4.0900	1	296	15.3	396.90	4.98
2	Swampscott	1	2021	-70.950000	42.287500	21.6	21.6	0.02731	0.0	7.07	0	0.469	6.421	78.9	4.9671	2	242	17.8	396.90	9.14
3	Swampscott	1	2022	-70.936000	42.283000	34.7	34.7	0.02729	0.0	7.07	0	0.469	7.185	61.1	4.9671	2	242	17.8	392.83	4.03
4	Marblehead	2	2031	-70.928000	42.293000	33.4	33.4	0.03237	0.0	2.18	0	0.458	6.998	45.8	6.0622	3	222	18.7	394.63	2.94
5	Marblehead	2	2032	-70.922000	42.298000	36.2	36.2	0.06905	0.0	2.18	0	0.458	7.147	54.2	6.0622	3	222	18.7	396.90	5.33
6	Marblehead	2	2033	-70.916500	42.304000	28.7	28.7	0.02985	0.0	2.18	0	0.458	6.430	58.7	6.0622	3	222	18.7	394.12	5.21
7	Salem	3	2041	-70.936000	42.297000	22.9	22.9	0.08829	12.5	7.87	0	0.524	6.012	66.6	5.5605	5	311	15.2	395.60	12.43
8	Salem	3	2042	-70.937500	42.310000	27.1	22.1	0.14455	12.5	7.87	0	0.524	6.172	96.1	5.9505	5	311	15.2	396.90	19.15
9	Salem	3	2043	-70.933000	42.312000	16.5	16.5	0.21124	12.5	7.87	0	0.524	5.631	100.0	6.0821	5	311	15.2	386.63	29.93
10	Salem	3	2044	-70.929000	42.316000	18.9	18.9	0.17004	12.5	7.87	0	0.524	6.004	85.9	6.5921	5	311	15.2	386.71	17.10
11	Salem	3	2045	-70.935000	42.316000	15.0	15.0	0.22489	12.5	7.87	0	0.524	6.377	94.3	6.3467	5	311	15.2	392.52	20.45
12	Salem	3	2046	-70.944000	42.317000	18.9	18.9	0.11747	12.5	7.87	0	0.524	6.009	82.9	6.2267	5	311	15.2	396.90	13.27
13	Salem	3	2047	-70.951000	42.306000	21.7	21.7	0.09378	12.5	7.87	0	0.524	5.889	39.0	5.4509	5	311	15.2	390.50	15.71
14	Lynn	4	2051	-70.964500	42.292000	20.4	20.4	0.62976	0.0	8.14	0	0.538	5.949	61.8	4.7075	4	307	21.0	396.90	8.26
15	Lynn	4	2052	-70.972000	42.287000	18.2	18.2	0.63796	0.0	8.14	0	0.538	6.096	84.5	4.4619	4	307	21.0	380.02	10.26
16	Lynn	4	2053	-70.976500	42.294000	19.9	19.9	0.62739	0.0	8.14	0	0.538	5.834	56.5	4.4986	4	307	21.0	395.62	8.47
17	Lynn	4	2054	-70.987000	42.298500	23.1	23.1	1.05393	0.0	8.14	0	0.538	5.935	29.3	4.4986	4	307	21.0	386.85	6.58
18	Lynn	4	2055	-70.978000	42.285000	17.5	17.5	0.78420	0.0	8.14	0	0.538	5.990	81.7	4.2579	4	307	21.0	386.75	14.67
19	Lynn	4	2056	-70.992500	42.282500	20.2	20.2	0.80271	0.0	8.14	0	0.538	5.456	36.6	3.7965	4	307	21.0	288.99	11.69
20	Lynn	4	2057	-70.988000	42.277600	18.2	18.2	0.72580	0.0	8.14	0	0.538	5.727	69.5	3.7965	4	307	21.0	390.95	11.28
82	Reading	19	3342	-71.069000	42.315000	23.9	23.9	0.04462	25.0	4.86	0	9999	6.619	70.4	5.4007	4	281	19.0	395.63	7.22
116	Malden	25	3415	-71.035500	42.254500	18.3	18.3	0.17134	0.0	10.01	0	9999	5.928	88.2	2.4631	6	432	17.8	344.91	15.76
136	Somerville	27	3509	-71.075000	42.236200	18.1	18.1	0.55778	0.0		0	0.624	6.335	98.2	2.1107	4	437	21.2	394.67	16.96
213	Waltham	38	3688	-71.133500	42.225000	22.4	22.4	0.21719	0.0	10.59	1	0.489	5.807	53.8	3.6526	4		18.6	390.94	16.03
214	Waltham	38	3689	-71.137500	42.235500	28.1	28.1	0.14052	0.0	10.59	0	9999	6.375	32.3	3.9454	4	277	18.6	385.81	9.38
315	Quincy	59	4177	-71.000000	42.153000	23.8	23.8	0.36920	0.0	9.9	0	0.544	6.567	87.3	3.6023	4		18.4	395.69	9.28
;
run; 
 
proc means data=Work.Boston;
	var ObservationNumber TownNumber TractID Longitude Latitude MedV CMedV Crim ZN Industry Chas Nox Rooms
    	Age Distance Rad Tax PTRatio BProportion LStat;
run; 

proc means data=Work.Boston; /* Only running the means procedure for concerning variables (excluding BProportion)*/
	var Nox Industry Tax;
run; 

proc freq data=Work.Boston;
	tables BProportion;
	where BProportion = 396.9;
run;

proc freq data = Work.Boston; /*Just to see where Nox had values of 9,999 and correct it*/ 
	tables Nox*ObservationNumber;
	where Nox = 9999;
run; 

data Boston;
    infile datalines DLM= '09'X DSD firstobs=2;
    length TOWN $24;
    input  ObservationNumber Town TownNumber TractID Longitude Latitude MedV CMedV Crim ZN Industry Chas Nox Rooms
    		Age Distance Rad Tax PTRatio BProportion LStat;
    label MEDV='Vector of Median Values of Owner-Occupied Housing in USD 1000'
    	CMEDV ='Vector of Corrected Median Values of Owner-Occupied Housing in USD 1000'
    	Crim = 'Vector of Per Capita Crime'
    	Zn = 'Vector of Proportions of Residential Land Zoned for Lots Over 25,000 Sq Ft per Town'
    	Industry = 'Vector of Proportions of Non-Retail Business Acres per Town'
    	Chas = 'Factor Indicating if Tract Borders Charles River'
    	Nox = 'Vector of Nitric Oxide Concentration (Parts per 10 Million) per town'
    	Rooms = 'Average Number of Rooms per Dwelling'
    	Age = 'Vector of Proportions of Owner-Occupied Units Built Before 1940'
    	Distance = 'Vector of Weighted Distances to Five Boston Employment Centers'
    	Rad = 'Vector of Index of Accessibility to Radial Highways per Town'
    	Tax = 'Vector of Full Value Property-Tax Rate per USD 10,000 per Town'
    	PTRatio = 'Vector of Pupil-Teacher Ratios per Town'
    	BProportion = 'Proportion of Blacks per Town'
    	LStat = 'Vector of Percentage Values of Lower Status Population'; 
    format Longitude COMMA9.6
    	   Latitude COMMA9.6; 
   	if Industry=. AND Town='Somerville' then Industry=21.89;
   	if Tax=. AND Town='Waltham' then Tax=277;
   	if Tax=. AND Town='Quincy' then Tax=304; 
   	if Nox=9999 AND Town='Reading' then Nox=0.426;
   	if Nox=9999 AND Town='Malden' then Nox=0.547;
   	if Nox=9999 AND Town='Waltham' then Nox=0.489;
datalines;
OBS.	TOWN	TOWN#	TRACT	LON	LAT	MEDV	CMEDV	CRIM	ZN	INDUS	CHAS	NOX	RM	AGE	DIS	RAD	TAX	PTRATIO	B	LSTAT
1	Nahant	0	2011	-70.955000	42.255000	24.0	24.0	0.00632	18.0	2.31	0	0.538	6.575	65.2	4.0900	1	296	15.3	396.90	4.98
2	Swampscott	1	2021	-70.950000	42.287500	21.6	21.6	0.02731	0.0	7.07	0	0.469	6.421	78.9	4.9671	2	242	17.8	396.90	9.14
3	Swampscott	1	2022	-70.936000	42.283000	34.7	34.7	0.02729	0.0	7.07	0	0.469	7.185	61.1	4.9671	2	242	17.8	392.83	4.03
4	Marblehead	2	2031	-70.928000	42.293000	33.4	33.4	0.03237	0.0	2.18	0	0.458	6.998	45.8	6.0622	3	222	18.7	394.63	2.94
5	Marblehead	2	2032	-70.922000	42.298000	36.2	36.2	0.06905	0.0	2.18	0	0.458	7.147	54.2	6.0622	3	222	18.7	396.90	5.33
6	Marblehead	2	2033	-70.916500	42.304000	28.7	28.7	0.02985	0.0	2.18	0	0.458	6.430	58.7	6.0622	3	222	18.7	394.12	5.21
7	Salem	3	2041	-70.936000	42.297000	22.9	22.9	0.08829	12.5	7.87	0	0.524	6.012	66.6	5.5605	5	311	15.2	395.60	12.43
8	Salem	3	2042	-70.937500	42.310000	27.1	22.1	0.14455	12.5	7.87	0	0.524	6.172	96.1	5.9505	5	311	15.2	396.90	19.15
9	Salem	3	2043	-70.933000	42.312000	16.5	16.5	0.21124	12.5	7.87	0	0.524	5.631	100.0	6.0821	5	311	15.2	386.63	29.93
10	Salem	3	2044	-70.929000	42.316000	18.9	18.9	0.17004	12.5	7.87	0	0.524	6.004	85.9	6.5921	5	311	15.2	386.71	17.10
11	Salem	3	2045	-70.935000	42.316000	15.0	15.0	0.22489	12.5	7.87	0	0.524	6.377	94.3	6.3467	5	311	15.2	392.52	20.45
12	Salem	3	2046	-70.944000	42.317000	18.9	18.9	0.11747	12.5	7.87	0	0.524	6.009	82.9	6.2267	5	311	15.2	396.90	13.27
13	Salem	3	2047	-70.951000	42.306000	21.7	21.7	0.09378	12.5	7.87	0	0.524	5.889	39.0	5.4509	5	311	15.2	390.50	15.71
14	Lynn	4	2051	-70.964500	42.292000	20.4	20.4	0.62976	0.0	8.14	0	0.538	5.949	61.8	4.7075	4	307	21.0	396.90	8.26
15	Lynn	4	2052	-70.972000	42.287000	18.2	18.2	0.63796	0.0	8.14	0	0.538	6.096	84.5	4.4619	4	307	21.0	380.02	10.26
16	Lynn	4	2053	-70.976500	42.294000	19.9	19.9	0.62739	0.0	8.14	0	0.538	5.834	56.5	4.4986	4	307	21.0	395.62	8.47
17	Lynn	4	2054	-70.987000	42.298500	23.1	23.1	1.05393	0.0	8.14	0	0.538	5.935	29.3	4.4986	4	307	21.0	386.85	6.58
18	Lynn	4	2055	-70.978000	42.285000	17.5	17.5	0.78420	0.0	8.14	0	0.538	5.990	81.7	4.2579	4	307	21.0	386.75	14.67
19	Lynn	4	2056	-70.992500	42.282500	20.2	20.2	0.80271	0.0	8.14	0	0.538	5.456	36.6	3.7965	4	307	21.0	288.99	11.69
20	Lynn	4	2057	-70.988000	42.277600	18.2	18.2	0.72580	0.0	8.14	0	0.538	5.727	69.5	3.7965	4	307	21.0	390.95	11.28
82	Reading	19	3342	-71.069000	42.315000	23.9	23.9	0.04462	25.0	4.86	0	9999	6.619	70.4	5.4007	4	281	19.0	395.63	7.22
116	Malden	25	3415	-71.035500	42.254500	18.3	18.3	0.17134	0.0	10.01	0	9999	5.928	88.2	2.4631	6	432	17.8	344.91	15.76
136	Somerville	27	3509	-71.075000	42.236200	18.1	18.1	0.55778	0.0		0	0.624	6.335	98.2	2.1107	4	437	21.2	394.67	16.96
213	Waltham	38	3688	-71.133500	42.225000	22.4	22.4	0.21719	0.0	10.59	1	0.489	5.807	53.8	3.6526	4		18.6	390.94	16.03
214	Waltham	38	3689	-71.137500	42.235500	28.1	28.1	0.14052	0.0	10.59	0	9999	6.375	32.3	3.9454	4	277	18.6	385.81	9.38
315	Quincy	59	4177	-71.000000	42.153000	23.8	23.8	0.36920	0.0	9.9	0	0.544	6.567	87.3	3.6023	4		18.4	395.69	9.28
;
run; 

proc means data=Boston;
	var Nox Industry Tax;
run; 

proc contents data=Boston order=VARNUM; 
	ods exclude EngineHost;
run; 
 /* Fixed Following Issues
 Added Decimals to Lat/Long
 Changed missing observations represented by periods in Tax/Industry to 0
 Changed Nox value of 9999 to 0 */ 

/* Exercise 1 */
title 'Exercise 1'; 
/* Part A */
title 'Part A';
proc means data=Boston;
	var TractID;
	class Town;	
run; 
/* Part B */
title 'Part B';
proc means data=Boston;
	var Crim;
	class Town;
	output out=BostonCrim mean=Average_Crim;
run; 

proc sort data=BostonCrim (keep=Town Average_Crim);
	by Average_Crim;
run;

proc print data=BostonCrim (obs=5);
run; 

proc sort data=BostonCrim (keep=Town Average_Crim);
	by descending Average_Crim;
run; 

proc print data=BostonCrim (obs=5);
run; 
 
/* Part C */
title 'Part C';
proc means data=Boston N Mean STDDEV Min Max Lclm Uclm Mode;
	var MedV;
run; 

proc freq data=Boston;
	tables MedV / chisq;
run; 


