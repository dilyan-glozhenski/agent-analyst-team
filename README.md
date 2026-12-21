# AI Business Analyst Agent Team

A multi-agent system that watches business data, detects important changes, investigates root causes and recommends actions. A human manager approves the recommendations, which become tracked action items.

Runs on synthetic data from a fictional e-commerce company with a planted incident (revenue down about 18%).

**Stack:** Next.js, Python (FastAPI), LangGraph, Supabase (Postgres + pgvector).

## Structure
- `backend/` FastAPI app, LangGraph supervisor and agents, tools, memory
- `datagen/` seeded synthetic data generator and scenarios
- `frontend/` Next.js UI (create with `create-next-app`, see docs)
- `supabase/` SQL migrations
- `docs/` architecture and build plan

## Setup
1. Copy `.env.example` to `.env` and fill in keys.
2. Backend: `cd backend && python -m venv .venv && source .venv/bin/activate && pip install -e .`
3. Frontend: `cd frontend && npx create-next-app@latest .` (do this once)

See `docs/architecture.md`.
