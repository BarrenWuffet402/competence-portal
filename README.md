# Competence Portal

A shareable, client-facing portal that makes it **fun and obvious** for clients to
tell the agency what IT competence they need — and rewards them for doing it with an
instant **Live Talent Match** and a downloadable **Competence Brief**.

Built from the `matchcard-service-template`, so it registers itself on the Matchcard
marketplace via `matchcard.json`.

## Why a client fills it in (the value exchange)

They give you a qualified lead. In return, in real time, they get:

- **Instant talent signal** — how many vetted consultants match, typical start time, an *indicative* day-rate band, and skill coverage. Numbers are computed from a consultant dataset with real matching logic, so they stay internally consistent. Everything is clearly labelled **Indicative**.
- **A brief they can use** — a clean one-pager (`Competence-Brief-<ref>.txt`) they can circulate internally, even if they're only exploring.
- **One human follow-up** — a consultant partner reviews the brief and replies with a shortlist. No spam.

## The flow

```
Welcome (value exchange)
   → Step 1  Competences  (multi-select skill chips)
   → Step 2  Engagement   (seniority · engagement type · team size)
   → Step 3  Timing       (start window · working mode · free-text context)
   → Step 4  Contact      (name / company / email → submit)
   → Done    Competence Brief + download + share link
```

The sticky **Live Talent Match** panel updates on every choice from Step 1 onward.

## Run locally

```bash
cd matchcard-competence-portal
python3 -m http.server 8080
# open http://localhost:8080
```

It's a single self-contained `index.html` — no build step, no dependencies
(only two Google Fonts loaded from CDN).

## Wiring the "Send" step to your monolith

Right now, submitting on Step 4 advances to the brief screen client-side (no data
leaves the browser). To capture the lead, replace the submit handler with a POST:

```js
// in the #nextBtn handler when idx === 4, before show(LAST):
await fetch("/api/competence-lead", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify(briefData())
});
```

`briefData()` already returns a clean object: `{ skills, seniority, engage, size,
timing, mode, ctx, name, company, email, phone, match, ref }`. Point it at your
monolith's endpoint, a webhook, or a serverless function — whatever fits your stack.

## Deploy

Any static host works (the `url` in `matchcard.json` then points clients here):
Netlify, Vercel, Cloudflare Pages, S3+CloudFront, GitHub Pages, or served straight
from your monolith as a static route.

## Customising

- **Brand**: name/logo mark in the header (`.brand`), and the accent color via the
  `--accent*` CSS variables. The bottom-right **Tweaks** panel previews accent + dark
  mode live.
- **Competences / bench**: edit the `SKILLS` and `POOL` arrays at the top of the
  `<script>` to reflect your real capability areas and (optionally) a real bench feed.
