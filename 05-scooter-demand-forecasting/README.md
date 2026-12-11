# EcoMoveUS: predicting hourly e-scooter demand

Individual project. Python.

The goal was to predict how many scooters would be rented each hour, so the operator could place scooters where they'd be needed. The data had 8,734 hourly records with weather and time features.

My first model scored an R² of 0.975. That looked too good, so I dug in and found two columns that add up exactly to the target. The model was simply reading the answer. After removing them, Random Forest gave an honest R² of 0.67 against 0.33 for linear regression, with training and test scores close together.

This is the project I mention most in interviews, because the main lesson wasn't the model. It was learning to be suspicious of a result that looks perfect.

## Files in this folder
- [EcoMoveUS_Scooter_Demand_Forecasting.ipynb](EcoMoveUS_Scooter_Demand_Forecasting.ipynb): Python notebook ([open in nbviewer](https://nbviewer.org/github/nidhishah-analytics/analytics-portfolio/blob/main/05-scooter-demand-forecasting/EcoMoveUS_Scooter_Demand_Forecasting.ipynb))
- [EcoMoveUS_Scooter_Demand_Forecasting_Report.pdf](EcoMoveUS_Scooter_Demand_Forecasting_Report.pdf): business report ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/05-scooter-demand-forecasting/EcoMoveUS_Scooter_Demand_Forecasting_Report.pdf))

The notebooks were run in Google Colab. The datasets aren't included, so the saved outputs show the results from my original run.
