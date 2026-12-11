# EV Reddit comments: sentiment analysis and topic modelling

Individual project. Python, NLTK, VADER, TF-IDF and LDA.

I analysed 1,330 Reddit comments about electric vehicles to see how people feel about them and what they talk about.

- 46.8% of comments were positive overall.
- Comments about charging were far more positive, at 66.2%.
- LDA found 5 main topics. Policy was the most negative one (28.5%).

One thing I'd change: I ran VADER on the cleaned text, so a word like "not" could be removed and flip the meaning of a comment. Now I keep the raw text for sentiment and the cleaned text for topic modelling.

The same pipeline works on any customer or employee feedback, such as product reviews, support tickets or survey comments: it shows what people are unhappy about, and why, without anyone reading thousands of comments.

## Files in this folder
- [EV_Reddit_Sentiment_Topic_Modelling.ipynb](EV_Reddit_Sentiment_Topic_Modelling.ipynb): Python notebook ([open in nbviewer](https://nbviewer.org/github/nidhishah-analytics/analytics-portfolio/blob/main/04-nlp-sentiment-and-topic-modelling/EV_Reddit_Sentiment_Topic_Modelling.ipynb))
- [EV_Reddit_Text_Mining_Report.pdf](EV_Reddit_Text_Mining_Report.pdf): report ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/04-nlp-sentiment-and-topic-modelling/EV_Reddit_Text_Mining_Report.pdf))

The notebooks were run in Google Colab. The datasets aren't included, so the saved outputs show the results from my original run.
