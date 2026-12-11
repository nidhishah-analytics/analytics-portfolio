# Deep learning: three models for three kinds of data

Individual project. Built in Python (TensorFlow, scikit-learn).

I built one neural network for tabular data, one for images and one for a time series. For each I set up a simple baseline first, because a deep model is only worth it if it clearly beats something simple.

**MLP for tabular regression (predicting building heating load).** R² of 0.9415, against 0.9175 for linear regression.

**CNN for 7-class image classification (sorting recyclable materials from photos).** My CNN had about 259,000 parameters and reached 0.809 accuracy (macro-F1 0.812). The baseline had 25.7 million parameters and reached 0.68. A smaller, better-designed network beat one about 100 times its size. I didn't use data augmentation or transfer learning, so that's the obvious next step.

**GRU for a 7-day temperature forecast (Melbourne).** Mean absolute error of 3.26 °C, against 4.45 °C for a "tomorrow equals today" forecast. GRU and LSTM were only about 0.03 °C apart, so I'd treat them as equal and go with the simpler one.

## Files in this folder
- [Deep_Learning_Report_MLP_CNN_GRU.pdf](Deep_Learning_Report_MLP_CNN_GRU.pdf): report covering all three models ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/03-deep-learning-mlp-cnn-gru/Deep_Learning_Report_MLP_CNN_GRU.pdf))
- [Task1_MLP_Regression.ipynb](Task1_MLP_Regression.ipynb): MLP for building heating load (768 records) ([open in nbviewer](https://nbviewer.org/github/nidhishah-analytics/analytics-portfolio/blob/main/03-deep-learning-mlp-cnn-gru/Task1_MLP_Regression.ipynb))
- [Task2_CNN_Image_Classification.ipynb](Task2_CNN_Image_Classification.ipynb): CNN for 7 types of recyclable material (4,392 images) ([open in nbviewer](https://nbviewer.org/github/nidhishah-analytics/analytics-portfolio/blob/main/03-deep-learning-mlp-cnn-gru/Task2_CNN_Image_Classification.ipynb))
- [Task3_GRU_Temperature_Forecast.ipynb](Task3_GRU_Temperature_Forecast.ipynb): GRU for 7-day maximum temperature in Melbourne ([open in nbviewer](https://nbviewer.org/github/nidhishah-analytics/analytics-portfolio/blob/main/03-deep-learning-mlp-cnn-gru/Task3_GRU_Temperature_Forecast.ipynb))

The notebooks were run in Google Colab. The datasets aren't included, so the saved outputs show the results from my original run.
