SELECT * FROM customer_churn;

-- 1. What is the total no of customers, churned customers & churn rate
-- understand how the customers exited the bank

select count(*) as total_customers,
SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END) as exited_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn;

-- overall churn rate of 20.37% means that in every 5 customers 1 is leaving

-- 1. Churn rate % by specific Geopraphy 

select Geography,
COUNT(*) as total,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by Geography
order by churn_rate desc;


-- Germany has the highest churn rate at 32.44%, nearly double that of France & Spain
-- Despite France has the highest customer base, its churn rate is the lowest
-- Focus on investigating why Germany has a higher churn rate
-- Conduct a targeted customer satisfaction surveys or interviews
-- Consider creating a retention campaign or personalized offers

-- 3. Does credit score affect customer churn?
-- Assess the average credit score for churned vs retained customers

select Exited,
count(*) as no_of_customers,
ROUND(AVG(CreditScore),2) as avg_credit_score
from customer_churn
group by Exited;

-- Customers who have churned have a slightly lower average credit score(645) compared to those retained (651)
-- Suggest that credit score alone may not be a good indicator of churn 

-- 4. Which Age group is most likely to churn?
-- Identify if certain age group are more at risk

select 
CASE WHEN Age < 30 THEN "under 30"
WHEN Age between 30 AND 39 THEN "30-39"
WHEN Age between 40 AND 49 THEN "40-49"
ELSE "50+"
END as age_group,
COUNT(*) as total,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by age_group
order by churn_rate desc;
 
-- churn increases with Age
-- older customers (50=) churn the most nearly half are leaving 45%
-- tailored community
-- personalised financial products

-- 5. is there a realationship between no of Products and churn?
-- See if customers with more products are more or less likely to churn

select 
NumOfProducts,
count(*) as total_customers,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by NumOfProducts
order by NumOfProducts desc;

-- Churn rate increases dramatically with the no of Products
-- Customers with one products show moderate churn rate 27% 
-- Customers with 3 & 4 products have high churn rate 
-- focusing on how to retain customers with 2 products
-- possibly restructure our products or personalize it to help in churn reduction


-- 6. Churn Rate for Active and Non Active Customers

select IsActiveMember,
count(*) as no_of_customers,
SUM(CASE when Exited = 1 THEN 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE when Exited = 0 THEN 1 ELSE 0 END)/count(*)) as churn_rate
from customer_churn
group by IsActiveMember; 

-- for active members churn rate is higher 86% compared to Non active members at 73%
-- Suggests even if customer is a active member he will exit
-- we should also focus on active members

-- 7. Churn by gender & Geography

select Geography, Gender,NumOfProducts,
COUNT(*) as total,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by Geography, Gender,NumOfProducts
order by churn_rate desc;

-- This multi-dimensional analysis can help identify high-risk customer segments. 
-- e.g, female customers in Germany with only 4 product have an exceptionally high churn rate.


 
select Gender,
COUNT(*) as total,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by Gender
order by churn_rate desc;

-- churn rate of females is much higher compared to males


-- 8. Top 5 Churners by Estimated Salary

select *
from customer_churn 
where Exited = 1
order by EstimatedSalary desc
limit 5;

-- 8. Top 5 Churners by Balance
select *
from customer_churn 
where Exited = 1
order by Balance desc
limit 5;

-- 9. Churn rate by Tenure
select Tenure,
COUNT(*) as total,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by Tenure
order by churn_rate desc;

-- Average Tenure for Churners vs. Non-Churners: 
-- Does the length of a customer's relationship with the bank affect their likelihood of churning? This can reveal if new or long-standing customers are more at risk.
select ROUND(AVG(Tenure),2) as Avg_tenure, 
CASE WHEN Exited=1 then "Churned" ELSE "Not-Churned" END as churned_status
from customer_churn
group by churned_status;


-- 10. Churn rate by if customer has credit card or not
select HasCrCard,
COUNT(*) as total,
SUM(CASE WHEN Exited=1 then 1 ELSE 0 END) as churned_customers,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by HasCrCard
order by churn_rate desc;

-- Customers with no credit card are more likely to churn 


-- Balance vs. Churn Rate by Geography: 
-- Investigate if the higher churn rate in Germany is linked to customers' account balances
select Geography,
AVG(Balance) as Avg_balance,
ROUND(100*SUM(CASE WHEN Exited = 1 then 1 ELSE 0 END)/count(*) ,2) as churn_rate
from customer_churn
group by Geography
order by churn_rate desc;


select avg(CreditScore), AVG(Age), AVG(Tenure), AVG(EstimatedSalary), 
AVG(Balance), AVG(NumOfProducts) from customer_churn;