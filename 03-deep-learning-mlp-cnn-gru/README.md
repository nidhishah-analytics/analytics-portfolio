# Deep learning: three models for three kinds of data

Individual assignment, Advanced AI for Business (Deakin). Built in Python.

I built one neural network for tabular data, one for images and one for a time series. For each I set up a simple baseline first, because a deep model is only worth it if it clearly beats something simple.

**MLP for tabular regression.** R² of 0.9415, against 0.9175 for linear regression.

**CNN for 7-class image classification.** My CNN had about 259,000 parameters and reached 0.809 accuracy (macro-F1 0.812). The baseline had 25.7 million parameters and reached 0.68. A smaller, better-designed network beat one about 100 times its size. I didn't use data augmentation or transfer learning, so that's the obvious next step.

**GRU for a 7-day temperature forecast.** Mean absolute error of 3.26 °C, against 4.45 °C for a "tomorrow equals today" forecast. GRU and LSTM were only about 0.03 °C apart, so I'd treat them as equal and go with the simpler one.
