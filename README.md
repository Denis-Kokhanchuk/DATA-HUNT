# SHADOW TRACE
A browser SQL detective game. All characters and events are fictional.

## Publish on GitHub Pages
1. On github.com choose **New repository**. A free account needs it to be **Public** for Pages.
2. Unzip the package. In that folder run (this includes the hidden `.github` folder):

       git init -b main
       git add .
       git commit -m "SHADOW TRACE"
       git remote add origin https://github.com/YOUR_NAME/YOUR_REPO.git
       git push -u origin main

3. In the repository open **Settings → Pages** and set **Source** to **GitHub Actions**.
4. Open **Actions → Deploy → Run workflow**. When it turns green, the site is at `https://YOUR_NAME.github.io/YOUR_REPO/`.

## Run locally
Needs Node 18+ and Python 3: `npm ci`, `npm run build`, `npm start`, then open http://localhost:8000.
`npm test` also needs `pip install playwright` and `playwright install chromium`.

## Editing content
`python3 build.py` (needs `pip install reportlab`) rebuilds the database, guides and offline ZIP from `private/`.

## Spoilers
The site checks answers against a salted hash, so no answer key is shipped. The evidence itself is necessarily in the database, and a public repository exposes the source data to anyone who reads it.
# DATA-HUNT
