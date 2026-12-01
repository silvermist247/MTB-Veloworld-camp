# Veloworld MTB Camp

**Train with purpose.**

Veloworld December Training Camp — **11–13 December**, **Trail's End Bike Hotel, Grabouw**. Skills, XCO race simulation, bike mechanics and the ride up Hans se Kop, for riders 11 years and older. Bunk accommodation, breakfasts, dinners and trail permits included; riders pay for their own lunch. Book via [veloworldza.com](https://www.veloworldza.com/pricing-plans/coaching-packages).

Design: new Veloworld identity (black & white, typographic — the old orange cog logo is retired) in a clean Apple-style layout.

## Deploy on Render

This is a **Static Site** — there is **no Start Command**.

> If Render shows a Start Command like `bundle exec puma`, you created a **Web Service** by mistake. Delete it and use: **New → Blueprint** (reads `render.yaml`) or **New → Static Site** with Build Command empty and Publish Directory `.`.

**Stuck on the Web Service screen anyway?** Scroll up, set Language/Environment to **Python 3**, Build Command: *(empty)*, Start Command:

```
python3 server.py
```

(`server.py` is included in this repo for exactly this case. The Static Site route above is still the better, free option.)

## Run locally

```bash
python3 -m http.server 8000
# http://localhost:8000
```

## Files

| File | What it is |
|---|---|
| `index.html` | The whole website (HTML + CSS + JS, one file, no images to load) |
| `render.yaml` | Render Blueprint — Static Site, no build, publish `.` |

## Before camp

Add rider names (Squads) and final coach names. If you have the new Veloworld logo as a PNG/SVG file, drop it in the repo and replace the pyramid mark + wordmark in the nav.
