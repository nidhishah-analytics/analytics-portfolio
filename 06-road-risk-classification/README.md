# SafeJourney: finding high-risk road segments for an insurer

Individual assignment, Machine Learning in Business (Deakin). Python.

An insurer wanted to know which road segments are high-risk ("Red Zones"). I worked with 5,013 road segments where high-risk ones were a small minority.

- Compared logistic regression, Random Forest and k-nearest neighbours.
- Used SMOTE to deal with the class imbalance.
- Focused on recall rather than accuracy, because missing a dangerous road costs more than a false alarm.
- Used K-Means to group roads into 3 risk profiles that a business user could understand.

When I reviewed it later, I found I'd coded the Red Zone label slightly differently in different parts of the notebook. Now I fix the target definition and the train/test split before any modelling, and pull every metric from one results table.
