data _hrtdis;
	input Y X1 X2 X3 X4;
		if X4=2.00 then X4=0.00;
	datalines;
0.00 45 0.00 1.00 2.00
1.00 62 1.00 1.00 1.00
0.00 38 0.00 0.00 2.00
1.00 71 1.00 0.00 1.00
0.00 29 0.00 1.00 2.00
1.00 58 1.00 1.00 1.00
0.00 41 0.00 0.00 2.00
1.00 66 1.00 0.00 1.00
0.00 33 0.00 1.00 2.00
1.00 54 1.00 1.00 2.00
0.00 47 1.00 0.00 2.00
1.00 69 0.00 1.00 1.00
0.00 36 0.00 0.00 2.00
1.00 60 1.00 1.00 1.00
0.00 44 0.00 1.00 2.00
1.00 73 1.00 0.00 1.00
0.00 31 0.00 0.00 2.00
1.00 57 1.00 1.00 1.00
0.00 49 0.00 0.00 2.00
1.00 64 1.00 1.00 1.00
;
run;
proc means data= _hrtdis;
	var X1;
run;
proc freq data=_hrtdis;
	Tables X2/cellchi2 chisq;
	Tables X3/cellchi2 chisq;
	Tables Y*X1/chisq;
	Tables X3*X2*Y/CMH;
	Tables Y*(X1 X2 X3 X4) / expected sparse;
	run;
proc logistic descending;
	model Y= X1 / lackfit;
run;
proc logistic descending;
	model Y= X1 X2 X3 X4 / details lackfit;
run;
