# RankLift — Setup Guide

You don't need to be a developer to get this running. Follow the steps in order. Total time: about 20 minutes, most of it waiting on things to install.

There are two ways to run RankLift. **Pick ONE:**
- **Option A — Deploy online (recommended).** Puts your tool on a real web address so you and your clients can use it from anywhere. No software on your computer.
- **Option B — Run on your own computer.** Good for testing before you go live.

---

## First: get your two keys

RankLift needs two keys to work. Get these before anything else.

### 1. Claude API key (required)
This is what writes the audit recommendations.
1. Go to **https://console.anthropic.com** and make an account.
2. Add a payment method (you pay for usage — a single audit costs a few cents).
3. Open **API Keys** → **Create Key** → copy the key (starts with `sk-ant-`).

### 2. Google PageSpeed key (free, recommended)
This unlocks real speed scores and Core Web Vitals.
1. Go to **https://developers.google.com/speed/docs/insights/v5/get-started**.
2. Click **Get a Key**, pick or create a project, copy the key.

Keep both keys somewhere safe for the next step.

---

## Option A — Deploy online with Render (recommended)

Render runs your tool on the internet. There's a free tier to start.

1. Make a free account at **https://render.com**.
2. Put this project on GitHub (make a free account at **https://github.com**, create a new repository, and upload these files — GitHub's website lets you drag and drop).
3. In Render: **New → Blueprint → connect your GitHub → pick the repo.** Render sees the included `render.yaml` and sets everything up.
4. When it asks for values, paste:
   - `ANTHROPIC_API_KEY` → your Claude key
   - `PAGESPEED_API_KEY` → your Google key
   - `AGENCY_NAME` → your business name
5. Click **Deploy**. In a few minutes you get a web address like `https://ranklift-xxxx.onrender.com`.

**That's your tool.** Open the address — you'll see the audit app. The lead widget lives at `.../embed-demo.html`.

---

## Option B — Run on your own computer

1. Install **Docker Desktop** from **https://www.docker.com/products/docker-desktop** (free). Open it once so it's running.
2. Find the file named `.env.example` in this folder. **Make a copy** and rename the copy to `.env` (just `.env`, no `.example`).
3. Open `.env` in any text editor (Notepad is fine). Paste your two keys after the `=` signs. Save.
4. Open a terminal in this folder:
   - **Windows:** in the folder, click the address bar, type `cmd`, press Enter.
   - **Mac:** right-click the folder → Services → New Terminal at Folder.
5. Type this and press Enter:
   ```
   docker compose up
   ```
6. Wait for it to finish, then open **http://localhost:3001** in your browser.

To stop it: press `Ctrl + C` in the terminal.

---

## Using it

- **Run an audit:** open the app, enter a website, pick a scope, hit Run audit. Export the report to PDF with the button in the top corner.
- **Put the free lead widget on your site:** copy the snippet from the `embed-demo.html` page and paste it into your website. Prospects who use it get a score; their email lands in your tool.
- **See your captured leads:** visit `.../api/leads` (you'll need your `ADMIN_KEY` — see the sell-kit for how clients access it).

---

## Common questions

**"Do I need to keep my computer on?"** Only with Option B. Option A (Render) runs in the cloud 24/7.

**"How much does it cost to run?"** Render has a free tier to start (paid plans are a few dollars/month for always-on). The Claude API charges per audit — pennies each. Google PageSpeed is free.

**"It says the backend can't be reached."** Your keys probably aren't set, or the service isn't running. Re-check the `.env` file (Option B) or the Render env values (Option A).

**"Can I change the name and colors?"** Yes — the agency name is editable right in the app header, and it saves automatically.

Still stuck? See `docs/setup-video-script.md` for a walkthrough you can follow along with.
