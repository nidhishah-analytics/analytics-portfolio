# HorizonGrid: designing an AI solution with LLMs, RAG and agents

Individual project.

The brief for HorizonGrid wasn't "build a model". It was "work out where AI actually helps, and design it properly". So I split the problem into parts and matched a different technique to each one:

- **Hybrid recommender** (content-based plus collaborative filtering), so recommendations still work for new users who don't have much history yet.
- **Social network analysis**, to see who is connected to whom and where information gets stuck.
- **An LLM with retrieval-augmented generation (RAG)**, so people can ask questions in plain language and get answers grounded in the organisation's own documents instead of the model's guesses.
- **An agentic AI flow for incident response**: the agent pulls the relevant context, suggests next steps and hands over to a person when the stakes are high.

The part I spent the most time on was the RAG design: how documents are split into chunks, how the right chunks are retrieved, and how the answer points back to its source so a user can check it. I also kept a human in the loop for any decision with real consequences.

The same setup suits any organisation with a lot of internal documents, such as a bank, a hospital or a customer-support team: an assistant answers routine questions with a link to the official source, and the hard cases go to a person.

## Files in this folder
- [HorizonGrid_AI_Solution_Design_Report.pdf](HorizonGrid_AI_Solution_Design_Report.pdf): full report, including the solution canvases in the appendix ([download](https://github.com/nidhishah-analytics/analytics-portfolio/raw/main/01-rag-and-agentic-ai-solution-design/HorizonGrid_AI_Solution_Design_Report.pdf))
