/* Adapted from final_code.sas (Problem 2: residual analysis / evaluating
   the 5 assumptions of linear regression). Original read mydata.final_data
   via a hardcoded personal libname; replaced with the same synthetic
   dataset used across this PR's bundles. The outlier-exclusion WHERE
   clause references the source script's flagged ids, kept unchanged. */

data final_data_edited;
	input id sex $ age bmi sbp chol hdl ldl tg;
	female = (sex = 'F');
	logtg = log(tg);
	datalines;
1 F 19.0 25.6 140.0 215.0 48.0 130.0 60.0
2 F 23.0 28.2 128.0 195.0 66.0 102.0 107.0
3 M 29.0 19.8 133.0 156.0 72.0 53.0 123.0
4 M 23.0 28.0 143.0 166.0 58.0 88.0 119.0
5 M 46.0 29.8 162.0 184.0 29.0 126.0 96.0
6 F 20.0 22.0 136.0 194.0 60.0 122.0 122.0
7 M 42.0 27.2 152.0 172.0 39.0 102.0 167.0
8 F 46.0 24.6 148.0 191.0 63.0 110.0 174.0
9 F 54.0 29.8 161.0 139.0 50.0 70.0 130.0
10 M 29.0 28.7 149.0 117.0 50.0 38.0 134.0
11 M 57.0 21.2 145.0 210.0 23.0 173.0 225.0
12 F 26.0 26.3 146.0 218.0 65.0 125.0 80.0
13 M 46.0 33.8 155.0 177.0 69.0 78.0 125.0
14 M 24.0 25.3 135.0 155.0 55.0 61.0 142.0
15 F 44.0 30.4 151.0 220.0 58.0 146.0 80.0
16 F 49.0 27.7 158.0 173.0 50.0 102.0 192.0
17 F 21.0 33.0 147.0 131.0 62.0 57.0 144.0
18 F 52.0 19.2 131.0 210.0 48.0 136.0 39.0
19 F 55.0 21.2 155.0 221.0 32.0 165.0 181.0
20 F 49.0 27.5 150.0 193.0 58.0 123.0 100.0
21 F 63.0 28.7 174.0 201.0 46.0 141.0 96.0
22 M 31.0 23.9 134.0 155.0 52.0 90.0 100.0
23 M 42.0 25.2 140.0 138.0 55.0 61.0 118.0
24 F 28.0 32.7 149.0 171.0 49.0 106.0 41.0
25 F 41.0 29.3 173.0 156.0 93.0 28.0 168.0
26 F 27.0 24.2 143.0 166.0 51.0 93.0 156.0
27 M 32.0 26.9 135.0 152.0 23.0 89.0 167.0
28 F 28.0 23.8 143.0 192.0 54.0 106.0 152.0
29 F 48.0 18.2 153.0 189.0 67.0 110.0 205.0
30 F 39.0 30.9 155.0 232.0 44.0 161.0 136.0
31 M 67.0 27.8 167.0 243.0 51.0 162.0 160.0
32 F 18.0 29.3 135.0 157.0 39.0 105.0 74.0
33 F 67.0 32.0 169.0 141.0 45.0 61.0 137.0
34 F 53.0 20.7 147.0 114.0 41.0 60.0 143.0
35 F 57.0 27.8 168.0 214.0 53.0 130.0 156.0
36 M 65.0 22.2 160.0 199.0 46.0 130.0 119.0
37 F 51.0 25.5 169.0 247.0 38.0 199.0 107.0
38 F 46.0 29.8 163.0 213.0 36.0 163.0 144.0
39 F 65.0 26.8 157.0 216.0 67.0 112.0 162.0
40 F 66.0 29.1 176.0 192.0 57.0 101.0 138.0
;
run;

title "Residual Analysis of SBP = TG";
proc reg data=final_data_edited plots(only) = diagnostics (unpack);
	     model sbp = tg;
	     output out=modeltst r=resid;
run;

title "Evaluate Assumptions of Linear Regression";
proc univariate data=modeltst normal;
	            var resid;
	            HISTOGRAM/NORMAL;
run;
