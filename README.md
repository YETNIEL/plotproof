# PlotProof

**Prove Ethiopian coffee is deforestation-free for the EU, plot by plot.**

EUDR applies from 30 Dec 2026 for large/medium operators and 30 Jun 2027 for micro/small. Ethiopia has ~4m smallholders, ~95% of output, only ~23% of coffee land mapped. Up to $453m export revenue is at risk.

PlotProof: field agent walks a plot offline, saves GPS polygon, system checks it against satellite forest loss after 31 Dec 2020, exports a PDF lot report for the EU buyer.

- Customer: Ethiopian coffee exporters / cooperatives, then EU importers
- Price: $199/mo Starter (500 plots), $449/mo Pro (5,000 plots), $0.10/plot over
- Payment: Paddle (Stripe does not support Ethiopia)
- Status: Day 0 skeleton. MVP in 21 days. Do NOT build features before 3 exporter interviews.

## Quick start
```bash
# API
cd apps/api && python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt && uvicorn app.main:app --reload
# Web
cd apps/web && npm install && npm run dev
# Ingest the whole repo into one text file for AI (token-saving)
./scripts/git-ingest.sh
```

## Git flow
See `docs/GIT_FLOW.md`. TL;DR: `main` = production, `develop` = integration, `feature/*`, `release/*`, `hotfix/*`. Conventional Commits. No direct pushes to `main`.

## Token budget
See `docs/TOKEN_BUDGET.md`. Rules first, AI only for legality-doc summaries. 2% Muse tokens/day = daily batches, save progress every day.
