#!/usr/bin/env bash
# CI only: writes this repo's env files from the job's secrets (never logged). Called by the
# generated .github/workflows/daily.yml; this file is the repo-specific part of that workflow.
set -eu
[ -n "${GEMINI_API_KEY:-}" ] || echo "::warning::secret GEMINI_API_KEY is not set; the doc agents will fail"
# HARNESS: the real keys live in the pool on :8049 (tools/gemini_pool.py); the Antigravity harness and
# google-genai are pointed at it with GOOGLE_GEMINI_BASE_URL plus a dummy key (doc agent code unchanged).
printf 'GEMINI_API_KEY=pool\nGOOGLE_GEMINI_BASE_URL=http://localhost:8049\n' > backend/.env
printf 'AGENT_URL=http://localhost:8040\n' > frontend/.env.local
# Threads pages (Intelligence, app/api/copilotkit-threads): without it they show the no-key behaviour.
if [ -n "${CPK_INTELLIGENCE_API_KEY:-}" ]; then printf 'CPK_INTELLIGENCE_API_KEY=%s\n' "$CPK_INTELLIGENCE_API_KEY" >> frontend/.env.local; else echo "::warning::secret CPK_INTELLIGENCE_API_KEY is not set; the Threads pages will show the locked view"; fi
