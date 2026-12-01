# Markowitz efficient frontier in Python, checked in Excel

Individual assignment, Investments and Portfolio Management (Deakin). Python and Excel Solver.

I took 5 years of daily log returns for 10 ASX stocks and built the efficient frontier in Python, with and without short selling. Then I solved the same problem again in Excel Solver to check my code. The results matched to within 0.0001.

- Equal-weight portfolio: 7.32% return, 12.52% volatility, Sharpe ratio 0.237, beta 0.886.
- Optimised portfolio targeting 7%: volatility down to 10.90%.

So the optimised mix gives about the same return with noticeably less risk. Targets of around 5 to 6% sit below the minimum-variance point, on the part of the curve no sensible investor would choose.

I also wrote a short memo critiquing portfolio advice from an AI assistant ("AnalystGPT"), pointing out where it sounded confident but wasn't backed by the numbers.
