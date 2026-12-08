-- SmartStream Part 2: customer behaviour by loyalty, gender, tenure and RFM segment
-- Author: Nidhi Shah | Google BigQuery SQL
-- Table names point to a placeholder project ('my-gcp-project'); the datasets aren't included.

-- ======================================================================
-- Question 1: Differences in customer behaviour across loyalty levels

WITH merged AS (
  SELECT
    c.Customer_ID,
    c.Loyalty_Program_Status,
    c.Chatbot_Usage_Count,
    c.Email_Opened_Count,
    c.Clicked_Ad_Campaigns,
    c.Preferred_Channel,
    t.Transaction_ID,
    t.Transaction_Date,
    t.Quantity,
    t.Avg_Price,
    t.Discount_pct,
    t.Coupon_Status
  FROM `my-gcp-project.assignment_2.customer2` c
  JOIN `my-gcp-project.assignment_2.transaction2` t
    ON c.Customer_ID = t.Customer_ID
),

agg AS (
  SELECT
    Loyalty_Program_Status,
    Customer_ID,
    COUNT(Transaction_ID) AS total_transactions,
    SUM(Quantity * Avg_Price) AS total_spent,
    AVG(Discount_pct) AS avg_discount,
    MAX(Transaction_Date) AS last_purchase_date,
    AVG(Chatbot_Usage_Count) AS avg_chatbot,
    AVG(Email_Opened_Count) AS avg_email,
    AVG(Clicked_Ad_Campaigns) AS avg_ads,
    ANY_VALUE(Preferred_Channel) AS preferred_channel
  FROM merged
  GROUP BY Loyalty_Program_Status, Customer_ID
)

SELECT
  Loyalty_Program_Status,
  COUNT(DISTINCT Customer_ID) AS num_customers,
  ROUND(AVG(total_transactions),2) AS avg_purchases_per_customer,
  ROUND(AVG(total_spent),2) AS avg_spending_per_customer,
  ROUND(SUM(total_spent),2) AS total_spending,
  ROUND(AVG(avg_discount),2) AS avg_discount_applied,
  ROUND(AVG(avg_chatbot),2) AS avg_chatbot_usage,
  ROUND(AVG(avg_email),2) AS avg_email_opened,
  ROUND(AVG(avg_ads),2) AS avg_ad_clicks,
  ROUND(SUM(CASE WHEN preferred_channel = 'Email' THEN 1 ELSE 0 END) / COUNT(*),2) AS share_email_pref,
  ROUND(SUM(CASE WHEN preferred_channel = 'Chatbot' THEN 1 ELSE 0 END) / COUNT(*),2) AS share_chatbot_pref,
  ROUND(SUM(CASE WHEN preferred_channel = 'Website' THEN 1 ELSE 0 END) / COUNT(*),2) AS share_web_pref
FROM agg
GROUP BY Loyalty_Program_Status
ORDER BY total_spending DESC;

-- ======================================================================
-- Question 2 (A) : Gender Differences in Customer Behaviour
WITH customer_txn AS (
  SELECT
    c.Customer_ID,
    c.Gender,
    c.Preferred_Channel,
    c.Marketing_Responsiveness,
    c.Referral_Likelihood,
    t.Transaction_ID,
    t.Transaction_Date,
    t.Quantity,
    t.Avg_Price,
    t.Discount_pct,
    (t.Quantity * t.Avg_Price) AS Transaction_Amount
  FROM `my-gcp-project.assignment_2.customer2` c
  LEFT JOIN `my-gcp-project.assignment_2.transaction2` t
    ON c.Customer_ID = t.Customer_ID
),

customer_summary AS (
  SELECT
    Customer_ID,
    ANY_VALUE(Gender) AS Gender,
    ANY_VALUE(Preferred_Channel) AS Preferred_Channel,
    ANY_VALUE(Marketing_Responsiveness) AS Marketing_Responsiveness,
    ANY_VALUE(Referral_Likelihood) AS Referral_Likelihood,
    COUNT(DISTINCT Transaction_ID) AS Transactions,
    COALESCE(SUM(Transaction_Amount),0) AS Total_Spending,
    COALESCE(AVG(Discount_pct),0) AS Avg_Discount,
    DATE_DIFF(CURRENT_DATE(), MAX(Transaction_Date), DAY) AS Recency_Days
  FROM customer_txn
  GROUP BY Customer_ID
)

SELECT
  Gender,
  COUNT(DISTINCT Customer_ID) AS num_customers,
  ROUND(AVG(Total_Spending),2) AS avg_spending,
  ROUND(AVG(Transactions),2) AS avg_transactions,
  ROUND(AVG(Recency_Days),2) AS avg_recency_days,
  ROUND(AVG(Avg_Discount),2) AS avg_discount,

  -- Responsiveness categories
  COUNTIF(Marketing_Responsiveness = 'Low') AS low_responsiveness,
  COUNTIF(Marketing_Responsiveness = 'Medium') AS medium_responsiveness,
  COUNTIF(Marketing_Responsiveness = 'High') AS high_responsiveness,

  -- Referral categories
  COUNTIF(Referral_Likelihood = 'Low') AS low_referral,
  COUNTIF(Referral_Likelihood = 'Medium') AS medium_referral,
  COUNTIF(Referral_Likelihood = 'High') AS high_referral,

  -- Channel preferences
  COUNTIF(Preferred_Channel = 'Email') AS email_pref,
  COUNTIF(Preferred_Channel = 'Chatbot') AS chatbot_pref,
  COUNTIF(Preferred_Channel = 'Social Media') AS social_pref,
  COUNTIF(Preferred_Channel = 'SMS') AS sms_pref

FROM customer_summary
GROUP BY Gender
ORDER BY avg_spending DESC;

-- ======================================================================
-- Question 2 (B): Tenure Differences in Customer Behaviour
WITH customer_txn AS (
  SELECT
    c.Customer_ID,
    c.Tenure_Months,
    c.Preferred_Channel,
    c.Marketing_Responsiveness,
    c.Referral_Likelihood,
    t.Transaction_ID,
    t.Transaction_Date,
    t.Quantity,
    t.Avg_Price,
    t.Discount_pct,
    (t.Quantity * t.Avg_Price) AS Transaction_Amount
  FROM `my-gcp-project.assignment_2.customer2` c
  LEFT JOIN `my-gcp-project.assignment_2.transaction2` t
    ON c.Customer_ID = t.Customer_ID
),

customer_summary AS (
  SELECT
    Customer_ID,
    ANY_VALUE(Tenure_Months) AS Tenure_Months,
    ANY_VALUE(Preferred_Channel) AS Preferred_Channel,
    ANY_VALUE(Marketing_Responsiveness) AS Marketing_Responsiveness,
    ANY_VALUE(Referral_Likelihood) AS Referral_Likelihood,
    COUNT(DISTINCT Transaction_ID) AS Transactions,
    COALESCE(SUM(Transaction_Amount),0) AS Total_Spending,
    COALESCE(AVG(Discount_pct),0) AS Avg_Discount,
    DATE_DIFF(CURRENT_DATE(), MAX(Transaction_Date), DAY) AS Recency_Days
  FROM customer_txn
  GROUP BY Customer_ID
),

tenure_groups AS (
  SELECT
    Customer_ID,
    CASE
      WHEN Tenure_Months < 6 THEN 'New'
      WHEN Tenure_Months BETWEEN 6 AND 24 THEN 'Established'
      ELSE 'Long-term'
    END AS Tenure_Group,
    Preferred_Channel,
    Marketing_Responsiveness,
    Referral_Likelihood,
    Transactions,
    Total_Spending,
    Avg_Discount,
    Recency_Days
  FROM customer_summary
)

SELECT
  Tenure_Group,
  COUNT(DISTINCT Customer_ID) AS num_customers,
  ROUND(AVG(Total_Spending),2) AS avg_spending,
  ROUND(AVG(Transactions),2) AS avg_transactions,
  ROUND(AVG(Recency_Days),2) AS avg_recency_days,
  ROUND(AVG(Avg_Discount),2) AS avg_discount,

  -- Responsiveness distribution
  COUNTIF(Marketing_Responsiveness = 'Low') AS low_responsiveness,
  COUNTIF(Marketing_Responsiveness = 'Medium') AS medium_responsiveness,
  COUNTIF(Marketing_Responsiveness = 'High') AS high_responsiveness,

  -- Referral distribution
  COUNTIF(Referral_Likelihood = 'Low') AS low_referral,
  COUNTIF(Referral_Likelihood = 'Medium') AS medium_referral,
  COUNTIF(Referral_Likelihood = 'High') AS high_referral,

  -- Channel preferences
  COUNTIF(Preferred_Channel = 'Email') AS email_pref,
  COUNTIF(Preferred_Channel = 'Chatbot') AS chatbot_pref,
  COUNTIF(Preferred_Channel = 'Social Media') AS social_pref,
  COUNTIF(Preferred_Channel = 'SMS') AS sms_pref

FROM tenure_groups
GROUP BY Tenure_Group
ORDER BY avg_spending DESC;

-- ======================================================================
-- Question 2 (C) : RFM Segmentation

WITH customer_txn AS (
  SELECT
    c.Customer_ID,
    t.Transaction_ID,
    t.Transaction_Date,
    t.Quantity,
    t.Avg_Price,
    (t.Quantity * t.Avg_Price) AS Transaction_Amount
  FROM `my-gcp-project.assignment_2.customer2` c
  LEFT JOIN `my-gcp-project.assignment_2.transaction2` t
    ON c.Customer_ID = t.Customer_ID
),

customer_summary AS (
  SELECT
    Customer_ID,
    COUNT(DISTINCT Transaction_ID) AS Transactions,
    COALESCE(SUM(Transaction_Amount),0) AS Total_Spending,
    COALESCE(DATE_DIFF(CURRENT_DATE(), MAX(Transaction_Date), DAY), 9999) AS Recency_Days
  FROM customer_txn
  GROUP BY Customer_ID
),

rfm_scored AS (
  SELECT
    Customer_ID,
    Total_Spending,
    Transactions,
    Recency_Days,

    -- Recency: lower days = better score
    NTILE(3) OVER (ORDER BY Recency_Days ASC) AS r_score,
    -- Frequency: more transactions = better score
    NTILE(3) OVER (ORDER BY Transactions DESC) AS f_score,
    -- Monetary: higher spending = better score
    NTILE(3) OVER (ORDER BY Total_Spending DESC) AS m_score
  FROM customer_summary
),

rfm_labeled AS (
  SELECT
    Customer_ID,
    r_score,
    f_score,
    m_score,
    -- Value labels for interpretation
    CASE r_score
      WHEN 3 THEN 'Recent'
      WHEN 2 THEN 'Moderate'
      ELSE 'Lapsed' END AS r_value,
    CASE f_score
      WHEN 3 THEN 'Frequent'
      WHEN 2 THEN 'Occasional'
      ELSE 'Inactive' END AS f_value,
    CASE m_score
      WHEN 3 THEN 'High'
      WHEN 2 THEN 'Medium'
      ELSE 'Low' END AS m_value,

    (r_score + f_score + m_score) AS RFM_Score,

    CASE
      WHEN (r_score + f_score + m_score) = 9 THEN 'Champions'
      WHEN (r_score + f_score + m_score) BETWEEN 7 AND 8 THEN 'Loyal Customers'
      WHEN (r_score + f_score + m_score) BETWEEN 5 AND 6 THEN 'Potential / At Risk'
      ELSE 'Lost Customers'
    END AS Segment_Label
  FROM rfm_scored
)

SELECT
  Customer_ID,
  r_value, r_score,
  f_value, f_score,
  m_value, m_score,
  RFM_Score,
  Segment_Label
FROM rfm_labeled
ORDER BY RFM_Score DESC, Customer_ID
LIMIT 500;
