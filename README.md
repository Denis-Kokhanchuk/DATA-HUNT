# SHADOW TRACE
A browser SQL detective game. All characters and events are fictional.

Play: https://denis-kokhanchuk.github.io/DATA-HUNT/

**Story:** on 17 May 2025, around 23:40, the Harbor Archive was breached. Find the hacker group’s name and its founder’s full name.

## Deploy
Push to `main`. In **Settings → Pages**, set **Source** to **GitHub Actions**.

## Run locally
Node 18+ and Python 3: `npm ci`, `npm run build`, `npm start`, then open http://localhost:8000.

`python3 build.py` (needs `pip install reportlab`) rebuilds the database. `npm test` also needs Playwright.

**Spoiler warning:** `build.py` and `tests/` reveal the solution.
