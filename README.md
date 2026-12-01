# Veloworld MTB Camp

**Train with purpose.**

3-day MTB camp for 17 riders, ages 11–15, at **Elgin Grabouw Country Club** — by Veloworld (UCI Level 3 coaching, Western Cape, since 2015 · [veloworldza.com](https://www.veloworldza.com)).

Design: real Veloworld brand — black, orange `#F04E23`, grey `#86868B`, chainring logo — in a clean Apple-style layout (white / `#F5F5F7`, huge type, lots of space).

## ⚠️ Deploy on Render — read this first

This is a **Static Site**, not an app server. There is **no Start Command**.

> If Render asks you for a **Start Command** (e.g. it shows `bundle exec puma`), you created a **Web Service** by mistake. Delete that service and start again as below — `puma` is for Ruby apps and will fail; there is no Ruby/Gemfile in this repo.

**Correct way (2 minutes):**

1. Push this repo to GitHub.
2. Render Dashboard → **New → Blueprint** → select `silvermist247/MTB-Veloworld-camp`. Render reads `render.yaml` and creates a **Static Site** automatically. → **Deploy**

**Or manually:** **New → Static Site** → connect the repo → **Build Command:** *(leave empty)* → **Publish Directory:** `.` → **Deploy**. (A Static Site form has no Start Command field at all — that's how you know you're in the right place.)

Live URL after deploy: `https://veloworld-mtb-camp.onrender.com`

## Run locally

```bash
python3 -m http.server 8000
# http://localhost:8000
```

## Files

| File | What it is |
|---|---|
| `index.html` | The whole website (HTML + CSS + JS, one file) |
| `images/hero.jpg`, `images/trail.jpg` | Camp / Elgin trail photography |
| `render.yaml` | Render Blueprint — Static Site, no build, publish `.` |

## Before camp

Add rider names (Squads), camp dates, and coach names. Official Veloworld logo file can replace the SVG chainring mark in the nav.
