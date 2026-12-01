# HorizonGrid: designing an AI solution with LLMs, RAG and agents

Individual assignment, Advanced AI for Business (Deakin).

The brief for HorizonGrid wasn't "build a model". It was "work out where AI actually helps, and design it properly". So I split the problem into parts and matched a different technique to each one:

- **Hybrid recommender** (content-based plus collaborative filtering), so recommendations still work for new users who don't have much history yet.
- **Social network analysis**, to see who is connected to whom and where information gets stuck.
- **An LLM with retrieval-augmented generation (RAG)**, so people can ask questions in plain language and get answers grounded in the organisation's own documents instead of the model's guesses.
- **An agentic AI flow for incident response**: the agent pulls the relevant context, suggests next steps and hands over to a person when the stakes are high.

The part I spent the most time on was the RAG design: how documents are split into chunks, how the right chunks are retrieved, and how the answer points back to its source so a user can check it. I also kept a human in the loop for any decision with real consequences.

I think the same setup would work very well in education. For example, a university assistant that answers student questions from course guides and policies, with every answer linked to the official page, and the hard cases passed to staff.

## Files in this folder
- [HorizonGrid_AI_Solution_Design_Report.pdf](HorizonGrid_AI_Solution_Design_Report.pdf): full report, including the solution canvases in the appendix
