/* cap input rows for the captured run */
options obs=100;
/* small stand-in tables with the column names the script reads (cb2 = transactions, ci = customers) */
data cb2;
  input cc P_CATEGORY :$10. Methodpay :$14. Price Selling_price;
  datalines;
1191 SHOES Credit_card 1484.74 1471.74
1191 LUGGAGE Prepaid_card 1452.5 1442.5
2002 SHOES Credit_card 4308.02 4284.02
2002 TOYS Mobile_billing 220.0 200.0
3003 LUGGAGE Credit_card 2999.0 2899.0
3003 SHOES Prepaid_card 780.5 780.5
4004 TOYS Mobile_billing 150.0 120.0
4004 SHOES Credit_card 1900.0 1850.0
;
run;
data ci;
  input C_ID Name :$8. Age State :$12. Gender $;
  datalines;
1191 Asha 17 Odisha F
2002 Ravi 34 Karnataka M
3003 Meera 52 Kerala F
4004 Kiran 28 Odisha M
;
run;
