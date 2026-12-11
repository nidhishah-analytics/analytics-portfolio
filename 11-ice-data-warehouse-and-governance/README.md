# ICE Entertainment: data warehouse and data governance

Data warehouse (team) and data governance (individual).

**Data warehouse (group project).** We built a data warehouse so ICE could analyse profitability in one place: a Bronze, Silver and Gold layered design, a multi-fact star schema in MySQL, Pentaho ETL with slowly changing dimensions (type 2) and currency conversion to USD, and five profitability queries. My part was designing the star schema and data model, and writing the report.

**Data governance (individual).** The starting question was simple: who owns the definition of "Active Customer"? Different teams counted it differently. I traced where the definitions split, proposed clear data ownership, scored ICE's data maturity at 46.6 out of 100 using the TDWI model, reviewed data ethics using the Five Ps, checked practices against privacy principles, and recommended three actions in the order they should happen.

In India, the privacy part of this maps directly to the DPDP Act 2023.

## Files in this folder
- [ICE_Data_Warehouse_Report_Team.pdf](ICE_Data_Warehouse_Report_Team.pdf): data warehouse design report (team) ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/11-ice-data-warehouse-and-governance/ICE_Data_Warehouse_Report_Team.pdf))
- [ICE_Data_Warehouse_Presentation_Team.pdf](ICE_Data_Warehouse_Presentation_Team.pdf): presentation slides (team) ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/11-ice-data-warehouse-and-governance/ICE_Data_Warehouse_Presentation_Team.pdf))
- [dim_date_mysql.sql](dim_date_mysql.sql): SQL script for the date dimension ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/11-ice-data-warehouse-and-governance/dim_date_mysql.sql))
- [ICE_Data_Governance_Report.pdf](ICE_Data_Governance_Report.pdf): data governance assessment (individual) ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/11-ice-data-warehouse-and-governance/ICE_Data_Governance_Report.pdf))
