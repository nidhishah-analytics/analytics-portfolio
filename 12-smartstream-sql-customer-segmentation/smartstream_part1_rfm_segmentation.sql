-- SmartStream Part 1: product popularity and RFM customer segmentation
-- Author: Nidhi Shah | Google BigQuery SQL
-- Table names point to a placeholder project ('my-gcp-project'); the datasets aren't included.

-- ======================================================================
-- Question 1
-- Which products are the most popular and most favored among SmartStream customers in 2024?
SELECT
  Product_SKU,
  product_description,
  COUNT(DISTINCT Customer_ID) AS unique_customers,
  COUNT(DISTINCT Transaction_date) AS total_transactions,
  ROUND(AVG(Transaction_Rating),2) AS avg_transaction_rating
FROM
  my-gcp-project.assignment_1.MA
WHERE
  EXTRACT(YEAR FROM DATE(Transaction_Date)) = 2024
GROUP BY
  Product_SKU,
  product_description
ORDER BY
  unique_customers DESC,
  avg_transaction_rating DESC;

-- ======================================================================
-- Question 2
-- Who are SmartStream’s most valuable customers based on their shopping behavior?
with customer_rfm AS(
SELECT Customer_id,
DATE_DIFF(CURRENT_DATE(), MAX(Transaction_Date), DAY) AS r_score,
COUNT (DISTINCT Transaction_Date) AS f_score,
round(SUM (Avg_Price * Quantity),2) AS m_score
FROM `my-gcp-project.assignment_1.MA`
GROUP by customer_id
)
select
Customer_id,
r_score,
f_score,
m_score
from
customer_rfm
;

-- ======================================================================
-- Question 3
-- Segment customers into five groups for each of the three key metrics: Recency, Frequency, and Monetary value based on their transaction history.
WITH rfm_scores AS (
 SELECT customer_id,
 DATE_DIFF(CURRENT_DATE(), MAX(transaction_date), DAY) AS r_score,
 COUNT(DISTINCT transaction_date) AS f_score,
 ROUND(SUM(avg_price*Quantity),2) AS m_score
 FROM `my-gcp-project.assignment_1.MA`
 GROUP BY customer_id ),

 rfm_quintiles AS (
  SELECT customer_id,r_score, f_score, m_score,
  NTILE(5) OVER (ORDER BY r_score DESC) AS recency_quintile,
  NTILE(5) OVER (ORDER BY f_score ASC) AS frequency_quintile,
  NTILE(5) OVER (ORDER BY m_score ASC) AS monetary_quintile FROM rfm_scores
  )
  SELECT customer_id, r_score, f_score, m_score,
  CONCAT(recency_quintile, frequency_quintile, monetary_quintile) AS rfm_cell,
    FROM rfm_quintiles
    ORDER BY rfm_cell DESC, customer_id;

-- ======================================================================
-- Question 4
-- Which product category generates the most revenue from high-value (RFM 555) customers?
with Rfm_scores AS(
 select
 Customer_ID,
 DATE_DIFF(CURRENT_DATE(),MAX(Transaction_Date),DAY)AS r_score,
 COUNT(DISTINCT Transaction_Date) as f_score,
 ROUND(SUM(Quantity*avg_price),2)as m_score,
 FROM`my-gcp-project.assignment_1.MA`
 GROUP BY Customer_ID
),

Rfm_quintiles AS(
  select
  Customer_ID,
  r_score,
  f_score,
  m_score,
  NTILE(5) over(order by r_score desc) as recency_qui,
  NTILE(5) over(order by f_score asc) as frequency_qui,
  NTILE(5) over(order by m_score asc) as monetory_qui,
  from Rfm_scores
),

High_value_customer as(
  select Customer_ID
  from Rfm_qui
  where recency_quintile=5
   and frequency_quintile=5
   and monetory_quintile=5
)

select
  Product_Category,
  round(sum(quantity*avg_price),2)as total_revenue,
  count(distinct t.Customer_ID)as Unique_High_Value_Customers
  from`my-gcp-project.assignment_1.MA`t
  join High_value_customer h
  on t.Customer_ID = h.Customer_ID
  group by Product_Category
  order by Total_Revenue desc;
