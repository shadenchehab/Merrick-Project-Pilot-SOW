# Merrick SDA project — static site

Single-page **main** story (`index.html`), **pilot** details (`pilot.html`), and a small **redirect** (`password-automation-sow.html`). Styles are inline in each HTML file; there is no build step.

## What is in `public/`

| File | Role |
|------|------|
| `index.html` | Home — Service Desk Asset flow, ROI placeholder |
| `pilot.html` | Password & access pilot diagrams and SOWs |
| `password-automation-sow.html` | Redirects to `pilot.html#pilot-sow` |
| `*.svg` | Diagram images referenced by the pages |
| `favicon.webp` | Favicon and nav logo |
| `404.html` / `50x.html` | Simple error pages |

## Run locally

```bash
./serve-local.sh
```

Or:

```bash
python3 -m http.server 8080 --directory public
```

Open `http://127.0.0.1:8080/` (or your chosen port).

## Deploy on Vercel

1. Push this repo to GitHub (or GitLab / Bitbucket).
2. In [Vercel](https://vercel.com/new), **Import** the repository.
3. Use these project settings:

| Setting | Value |
|--------|--------|
| Framework Preset | **Other** |
| Root Directory | `.` (repository root) |
| Build Command | *(empty — `vercel.json` sets this)* |
| Output Directory | **`public`** *(must match `vercel.json`)* |
| Install Command | *(empty)* |

4. Deploy. Routes work as normal static files: `/`, `/pilot.html`, `/pilot`, etc. (`cleanUrls` in `vercel.json` is enabled; if a path 404s, adjust links or add rewrites.)

`vercel.json` at the repo root pins **`outputDirectory`: `public`** and skips install/build so Vercel publishes the contents of `public/` as the site root.

CLI (optional):

```bash
npm i -g vercel
vercel login
vercel --prod
```
