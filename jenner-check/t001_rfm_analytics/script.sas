/* Generated Code (IMPORT) */
/* Source File: RFM_Exercise_data.csv */
/* Source Path: /home/u59299458 */
/* Code generated on: 11/18/21, 7:50 PM */

/* sample rows standing in for RFM_Exercise_data.csv */
data WORK.IMPORT;
input Cust_ID Num_Pur Last_Pur Tot_Dollars Last_response;
datalines;
1 6 10 367.44 1
2 9 7 341.81 1
3 9 14 53.0 0
4 2 16 99.83 0
5 10 8 853.76 0
6 10 4 527.85 0
7 4 3 509.87 1
8 7 10 495.8 0
9 9 12 110.69 0
10 4 24 105.74 0
11 10 4 564.73 0
12 9 28 703.96 0
13 8 24 283.79 0
14 12 16 92.03 0
15 8 22 661.91 1
16 2 8 470.5 1
17 6 10 841.28 0
18 11 5 692.82 0
19 6 22 631.86 0
20 10 30 80.51 1
21 5 31 633.4 1
22 12 20 589.47 0
23 8 19 650.63 0
24 6 2 847.77 0
25 10 8 454.45 1
26 5 9 669.76 0
27 8 6 166.4 0
28 5 9 740.97 0
29 5 27 888.09 0
30 7 15 152.81 1
;
run;

PROC CONTENTS DATA=WORK.IMPORT; RUN;


data a; set WORK.IMPORT;
trf_recency=-1*Last_Pur;


Title 'Analysis of frequency variable Num_Pur';
proc freq data=a;
tables Num_Pur;
run;


Title 'Analysis of recency variable Last_Pur';
proc freq data=a;
tables Last_Pur;
run;

Title 'Analysis of recency variable -Last_Pur';
proc freq data=a;
tables trf_recency;
run;

Title 'Analysis of monetary variable Tot_Dollars';
proc freq data=a;
tables Tot_Dollars;
run;


Title 'Quantiles for Frequency';
proc univariate data=a;
    var Num_Pur;
    output out=percentilesF pctlpts=0 to 100 by 20 pctlpre=F;
    Proc print data=percentilesF;
run;

Title 'Quantiles for Recency';
proc univariate data=a;
    var Last_Pur;
    output out=percentilesF pctlpts=0 to 100 by 20 pctlpre=F;
    Proc print data=percentilesF;
run;

Title 'Quantiles for -Recency';
proc univariate data=a;
    var trf_recency;
    output out=percentilesF pctlpts=0 to 100 by 20 pctlpre=F;
    Proc print data=percentilesF;
run;


Title 'Quantiles for Monetary';
proc univariate data=a;
    var Tot_Dollars;
    output out=percentilesF pctlpts=0 to 100 by 20 pctlpre=F;
    Proc print data=percentilesF;
run;

proc rank data=a groups=5 ties=low out=ranked_catalogue;
     var trf_recency Num_Pur Tot_Dollars ;
     ranks rank_R rank_F rank_M;
run;


Title 'Analysis of R, F and M codes separately';
proc freq; tables rank_R rank_F rank_M;
run;

data Temp; set ranked_catalogue;
rank_R=rank_R+1;
rank_F=rank_F+1;
rank_M=rank_M+1;


Title 'Analysis of R, F and M codes separately after making sure all of them start at 1';
proc freq; tables rank_R rank_F rank_M;
run;

Data temp1; set temp;
Title 'Response by RFM groups';
RFM = rank_R||rank_F||rank_M;
proc sort; by RFM;
proc Means; var Last_response; by RFM;
run;









