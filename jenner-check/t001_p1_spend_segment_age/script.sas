/* 1 Provide a meaningful treatment to all values where age is less than 18. */
proc sql;
select * from l.cb
where age <18;
quit;

/* -- 4 Monthly spend of each customer */
proc sql;
SELECT costomer, Month(Month) AS monthly, SUM(Amount) AS monthly_spend
FROM l.spend
GROUP BY costomer,Month(Month)  ;
quit;

/* -- 5 Monthly repayment of each customer. */
proc sql;
SELECT costomer, Month(Month) AS monthly, SUM(Amount) AS monthly_repayment
FROM l.repayment
GROUP BY costomer, Month(Month);
quit;

/* -- 7 People in which segment are spending more money. */
proc sql;
SELECT Segment ,sum(Amount) as spending_money
FROM l.cb join l.spend on spend.costomer = cb.customer
group by Segment
order by spending_money desc;
quit;

/* -- 8 Which age group is spending more money? */
proc sql;
SELECT SUM(Amount) AS total_spending ,

        CASE
            WHEN Age < 18 THEN 'Under 18'
            WHEN Age >= 18 AND Age < 30 THEN '18-29'
            WHEN Age >= 30 AND Age < 40 THEN '30-39'
            ELSE '40 and above'
         END  AS age_group
from l.cb
join l.spend on cb.customer = spend.costomer
GROUP BY age_group
ORDER BY total_spending DESC
;
quit ;

/* -- 10 In which category the customers are spending more money? */
proc sql;
SELECT typess,sum(Amount) as Spending FROM l.spend
GROUP BY typess
ORDER BY Spending DESC
;
quit;
