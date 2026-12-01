# SmartStream: customer segmentation in SQL

Individual assignments, Marketing Analytics (Deakin). Google BigQuery.

I wrote SQL in BigQuery to segment customers by recency, frequency and spend (RFM), using CTEs and window functions such as NTILE. In a second assignment I looked at behaviour by loyalty, gender, tenure and RFM segment.

The clearest finding: 555 customers drove $205,766 of Nest-USA revenue, while gift cards brought in $2,563. Marketing effort should follow the first group.

One fix I'd make: I calculated recency from today's date, so the results would change every day. In real work I'd anchor it to a fixed snapshot date so anyone can reproduce the numbers.
