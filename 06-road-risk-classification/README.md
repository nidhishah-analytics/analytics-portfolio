# SafeJourney: finding high-risk road segments for an insurer

Individual project. Python.

An insurer wanted to know which road segments are high-risk ("Red Zones"). I worked with 5,013 road segments where high-risk ones were a small minority.

- Compared logistic regression, Random Forest and k-nearest neighbours.
- Used SMOTE to deal with the class imbalance.
- Focused on recall rather than accuracy, because missing a dangerous road costs more than a false alarm.
- Used K-Means to group roads into 3 risk profiles that a business user could understand.

When I reviewed it later, I found I'd coded the Red Zone label slightly differently in different parts of the notebook. Now I fix the target definition and the train/test split before any modelling, and pull every metric from one results table.

## Files in this folder
- [SafeJourney_Report_Part_A.pdf](SafeJourney_Report_Part_A.pdf): analytics report: problem, models and results ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/06-road-risk-classification/SafeJourney_Report_Part_A.pdf))
- [SafeJourney_Report_Part_B.pdf](SafeJourney_Report_Part_B.pdf): business report and recommendations for the insurer ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/06-road-risk-classification/SafeJourney_Report_Part_B.pdf))
- [SafeJourney_Python_Notebook.pdf](SafeJourney_Python_Notebook.pdf): full Python notebook (exported to PDF) ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/06-road-risk-classification/SafeJourney_Python_Notebook.pdf))
