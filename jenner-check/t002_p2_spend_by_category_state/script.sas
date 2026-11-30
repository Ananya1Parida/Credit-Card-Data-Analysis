/* -- 8-Calculate the spend in terms of Product, State and Payment method. */
proc sql;
SELECT P_CATEGORY, ci.State, Methodpay, SUM(Price) as spend 
FROM work.cb2 join work.ci on ci.C_ID =cb2.cc
GROUP BY P_CATEGORY, ci.State, Methodpay;
quit;
