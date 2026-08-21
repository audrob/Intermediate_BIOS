*input datafile and variables;
*Y = Hours Worked;
data df;
	input Y X1 X2 X3 X4 X5 X6 X7 X8;
	datalines;
44.7 45.6 1.2 1.4 18.9 73.6 13.9 0.89 1
29.7 21.3 1.8 1.2 34.1 56.1 14.6 0.7 2
47.8 43.6 8.3 0.0 42.2 69.8 7.5 0.16 2
37.9 35.2 4.2 1.7 20.6 4.3 9.7 0.12 2
47.4 31.7 6.7 4.4 24.5 19.2 2.3 0.66 2
54.8 54.2 8.8 1.9 28.1 83.4 4.1 0.36 3
57.9 57.5 6.8 3.0 16.8 72.9 4.1 0.38 3
35.0 28.8 3.9 3.8 12.2 82.2 16.3 0.4 1
55.4 57.7 8.9 1.6 36.2 39.6 18.4 0.46 2
51.0 49.8 5.9 3.7 27.1 58.4 7.9 1.0 1
34.3 23.6 1.4 0.5 35.1 79.2 9.0 0.06 2
45.2 38.7 3.3 2.8 47.7 68.0 3.2 0.88 2
41.0 33.6 3.6 0.8 10.1 72.2 14.7 0.97 1
43.0 24.3 6.6 4.2 30.3 19.9 8.1 0.16 3
52.1 44.0 5.4 0.6 24.5 98.5 16.3 0.24 1
54.9 57.9 1.8 2.4 12.8 76.1 15.6 0.13 2
37.4 26.6 5.7 3.0 48.6 92.9 15.4 0.69 3
57.9 59.8 6.8 2.2 30.7 12.1 5.3 0.34 3
39.4 43.5 1.1 3.5 12.4 6.7 1.6 0.33 3
43.6 46.8 2.9 0.7 47.4 57.1 10.0 0.78 2
;
run;
*create dummy variables for X8 where X8=3 is the reference;
*These variables will be used "in place of" X8;
data df;
  set df;
  if X8 = '2' then D1 = 1;
  else D1 = 0;
  if X8 = '1' then D2 = 1;
  else D2 = 0;
run;
* Run linear regression with selected variables (X8 is now D1 and D2);
proc reg data=df;
	model Y = X1 X2 X3 D1 D2;
run;
* Run a parial correlation procedure for Y and X3 while controlling for X2;
proc corr data=df;
	var Y X3;
	partial X2;
run;
* Create a correlation matrix with all variables;
proc corr data=df;
	var Y X1 X2 X3 X4 X5 X6 X7 D1 D2;
run;
