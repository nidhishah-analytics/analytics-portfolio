# SmartStream: customer segmentation in SQL

Individual projects. Google BigQuery SQL.

I wrote SQL in BigQuery to segment customers by recency, frequency and spend (RFM), using CTEs and window functions such as NTILE. In a second assignment I looked at behaviour by loyalty, gender, tenure and RFM segment.

The clearest finding: 555 customers drove $205,766 of Nest-USA revenue, while gift cards brought in $2,563. Marketing effort should follow the first group.

One fix I'd make: I calculated recency from today's date, so the results would change every day. In real work I'd anchor it to a fixed snapshot date so anyone can reproduce the numbers.

## Files in this folder
- [smartstream_part1_rfm_segmentation.sql](smartstream_part1_rfm_segmentation.sql): part 1 SQL code (BigQuery) ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/12-smartstream-sql-customer-segmentation/smartstream_part1_rfm_segmentation.sql))
- [smartstream_part2_customer_behaviour.sql](smartstream_part2_customer_behaviour.sql): part 2 SQL code (BigQuery) ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/12-smartstream-sql-customer-segmentation/smartstream_part2_customer_behaviour.sql))
- [SmartStream_RFM_Segmentation_Report.pdf](SmartStream_RFM_Segmentation_Report.pdf): part 1 report: RFM segmentation ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/12-smartstream-sql-customer-segmentation/SmartStream_RFM_Segmentation_Report.pdf))
- [SmartStream_Part1_SQL_Queries.pdf](SmartStream_Part1_SQL_Queries.pdf): part 1 queries with result screenshots ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/12-smartstream-sql-customer-segmentation/SmartStream_Part1_SQL_Queries.pdf))
- [SmartStream_Customer_Behaviour_Report.pdf](SmartStream_Customer_Behaviour_Report.pdf): part 2 report: customer behaviour ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/12-smartstream-sql-customer-segmentation/SmartStream_Customer_Behaviour_Report.pdf))
- [SmartStream_Part2_SQL_Queries.pdf](SmartStream_Part2_SQL_Queries.pdf): part 2 queries with result screenshots ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/12-smartstream-sql-customer-segmentation/SmartStream_Part2_SQL_Queries.pdf))
