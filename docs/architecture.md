# Architecture (one page)

See `architecture.pdf` for the diagram. Summary:

1. **Detector** (plain code) watches metrics and opens an investigation when a metric leaves its baseline.
2. **Supervisor** (LangGraph) plans, delegates to specialist agents, and decides when to stop.
3. **Agents** call deterministic **tools** (SQL, metrics) and return findings with confidence and evidence.
4. **Memory** (Supabase pgvector) is read at the start of an investigation and written at the end.
5. **Human review**: the graph pauses before actions (checkpoint in Postgres). Manager approves, edits or rejects.
6. Approved recommendations become **action items**; the Sales agent keeps measuring the outcome.
7. **FastAPI** exposes REST plus a live event stream; **Next.js** shows it in three screens.
