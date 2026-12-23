# RankLift

A done-for-you SEO &amp; conversion audit tool. Crawl any website, pull real Core Web Vitals, score it, and hand the client a branded PDF. Includes a lead-capture widget and monthly retainer reports.

## Start here
1. **`SETUP.md`** — get it running (no coding; ~20 minutes).
2. **`docs/setup-video-script.md`** — record a walkthrough to cut support requests.
3. **`docs/sell-kit.md`** — pricing, product copy, and cold-email templates (if you're reselling).
4. **`LICENSE.md`** — usage and resale terms (have a lawyer review before selling).
5. **`landing/index.html`** — a ready-to-host sales page.

## What's inside
```
backend/     the crawler + technical metrics + AI engine + API
frontend/    the audit app UI (served by the backend once built)
landing/     a sales landing page you can host
docs/        setup video script + sell-kit
Dockerfile   builds frontend + backend into one deployable service
render.yaml  one-click deploy on Render
```

## Fastest path to live
Deploy on Render with the included `render.yaml` (see `SETUP.md`, Option A), or run locally:
```bash
cp .env.example .env      # add your two API keys
docker compose up         # → http://localhost:3001
```

## What you need
- A **Claude API key** (console.anthropic.com) — pays for the recommendations, cents per audit.
- A free **Google PageSpeed key** — unlocks Core Web Vitals.
- That's it. The setup guide walks through both.

## Run the pieces separately (for development)
The `backend/` and `frontend/` folders each have their own README if you want to run them independently with hot-reload.
