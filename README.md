# MTB Veloworld Camp

3-day MTB camp website for Veloworld — skills + XCO coaching for 17 riders, ages 11–15, at **Elgin Grabouw Country Club**.

Live site (once deployed on Render): `https://veloworld-mtb-camp.onrender.com` *(your URL will be shown in Render after deploy)*

## Deploy on Render (recommended)

This repo is a **static site** — no build step, no server code. `render.yaml` is included so Render can deploy it automatically.

**Option A — Blueprint (easiest, 2 minutes):**
1. Push this repo to GitHub (branch `arena/67e7f66a-mtb-veloworld-camp` or `main`).
2. Go to [render.com](https://render.com) → sign in → **New → Blueprint**.
3. Select this repo (`silvermist247/MTB-Veloworld-camp`). Render reads `render.yaml` and creates the site.
4. Click **Deploy**. Your site goes live at `https://veloworld-mtb-camp.onrender.com`.

**Option B — Manual Static Site:**
1. Render Dashboard → **New → Static Site**.
2. Connect the GitHub repo, branch `main` (or your camp branch).
3. Settings: **Build Command:** *(leave empty)* • **Publish Directory:** `.`
4. Click **Deploy Site**.

Every `git push` to the connected branch redeploys automatically. No environment variables needed.

## View locally

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

## What's inside

- **Venue:** Elgin Grabouw Country Club — trails, base camp, getting there + Google Maps link
- **Day 1 — Arrive & Ignite**: welcome, bike lab, skills, XCO intro, treasure hunt, campfire
- **Day 2 — Build the Engine**: XCO intervals, technical skills, trail ride, maintenance workshop, pump track, night ride
- **Day 3 — Race Like a Pro**: skills gauntlet, Veloworld Cup mini-race, podium, celebration BBQ
- Day buttons + filters (Skills / XCO / Fuel / Fun), printable schedule, rider packing checklist, squad page, boss/parents summary

## Files

| File | Purpose |
|---|---|
| `index.html` | The whole website (HTML + CSS + JS in one file — nothing to build) |
| `render.yaml` | Render Blueprint — tells Render how to deploy the static site |

## Branding

Veloworld colours: charcoal `#0E120E`, lime `#C8F31D`, orange `#FF6B2C`, cream `#F4F1E6`.
Drop your official logo into the header (replace the SVG mark) and update colours in `:root` if needed.

## To customise before camp

- Add rider names in the Squads section
- Add camp dates and coach names in the hero / boss section
- Print the schedule (Print button) for the camp board
