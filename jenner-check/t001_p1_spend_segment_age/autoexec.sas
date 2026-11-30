/* cap input rows for the captured run */
options obs=100;
/* small stand-in tables with the column names the script reads (l.cb, l.spend) */
libname l "%sysfunc(pathname(work))";
data l.cb;
  input customer $ age limits segment :$20.;
  datalines;
A1 17 500000 Self_Employed
A2 35 100000 Salaried_MNC
A3 22 10000 Salaried_Pvt
A4 45 250000 Self_Employed
A5 29 80000 Salaried_MNC
A6 52 150000 Salaried_Pvt
;
run;
data l.spend;
  input costomer $ month :yymmdd10. typess :$12. amount;
  format month yymmdd10.;
  datalines;
A1 2004-01-12 Bills 3318.5
A1 2004-02-03 Food 4411.2
A2 2004-01-15 Travel 32480.0
A3 2004-03-20 Food 1250.75
A4 2004-02-11 Bills 9800.0
A4 2004-03-01 Travel 15400.3
A5 2004-01-30 Food 640.0
A6 2004-02-18 Bills 7200.9
;
run;
data l.repayment;
  input costomer $ month :yymmdd10. amount;
  format month yymmdd10.;
  datalines;
A1 2004-01-12 3318.5
A1 2004-02-03 4411.2
A2 2004-01-15 32480.0
A4 2004-02-11 9800.0
A5 2004-03-05 640.0
;
run;
