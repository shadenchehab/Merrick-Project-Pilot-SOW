# CLAUDE.md

Guidance for working in this repository.

## Overview

Static **Merrick SDA** pitch site: no bundler, no `package.json`. All CSS is inline inside the HTML files under `public/`.

## Layout

- **`public/index.html`** — Main program (Service Desk Asset), nav, empty ROI block, footer.
- **`public/pilot.html`** — Password and access pilot sections (diagrams + expandable SOWs).
- **`public/password-automation-sow.html`** — Meta refresh to `pilot.html#pilot-sow`.
- **`public/*.svg`** — Flow diagrams; **`favicon.webp`** — icon + logo in nav.
- **`public/404.html`**, **`public/50x.html`** — Minimal error pages.
- **`vercel.json`** — Vercel: no framework, empty build, **`outputDirectory`: `public`**.
- **`serve-local.sh`** — Serves `public/` with `python3 -m http.server`.

## Editing

Change markup and `<style>` inside the HTML files directly. Keep diagram paths relative (e.g. `ticket-handling-sda-diagram.svg`).

## Deploy

Vercel: Framework **Other**, output **`public`**. See `README.md` for the full checklist.
