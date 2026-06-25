select * from walmart limit 10;
SELECT COUNT(*) FROM walmart;
SELECT 
      payment_method ,
      COUNT(*)
FROM walmartS
GROUP BY payment_method;
-- how many total no of store --

SELECT COUNT(Distinct Branch)  
Branch
FROM walmart;

-- business proble 
-- q1 > different  different payment method and number of transactions , number of qty sold
SELECT 
    payment_method,
    COUNT(*) as no_payment ,
    SUM(quantity) as num_qty_slod
 FROM walmart
 GROUP BY payment_method;
 -- qution no 2 
 -- identify the  highetst rated category in each branch, displaying the branch , category
 -- AVG RATING 

SELECT *
FROM 
(
	 SELECT 
		Branch,
		category,
		AVG(rating) ,
        DENSE_RANK() OVER (PARTITION BY Branch ORDER BY AVG(rating) DESC) AS rnk
	 FROM walmart
	 GROUP BY Branch , category	
)AS ranked_table
WHERE rnk = 1;
-- identify the busiest day for each branch bassed on the number of transactions
-- first convert date to date beacuse in our data , date is form of text 
SELECT 
   date,
  STR_TO_DATE(date, '%d/%m/%y') AS formated_date,
  DAYNAME(STR_TO_DATE(date, '%d/%m/%y'))AS day_name
FROM walmart;

SELECT *
FROM 
(
SELECT 
	Branch,
    
    DAYNAME(STR_TO_DATE(date,'%d/%m/%y')) AS name_of_day,
    COUNT(*) AS no_transaction,
    DENSE_RANK()  OVER (PARTITION BY Branch ORDER BY COUNT(*) DESC ) as rnk
FROM walmart
GROUP BY Branch, name_of_day
)AS busy_table_date
WHERE rnk =1;