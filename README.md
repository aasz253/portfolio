# SifunaCodex Portfolio

A multi-page portfolio for **Anthony Sifuna (SifunaCodex)**, built with Elixir/Phoenix and
hand-written CSS — no CSS frameworks, utility libraries or icon packages.

## Pages

- `/` — hero, three engineering pillars and featured systems
- `/about` — engineering journey, timeline and principles
- `/projects` — filterable case studies, including ASDO and The Flavour Lab Hotel Kakamega
- `/services` — AI/LLMOps, DevSecOps, AppSec and full-stack offerings
- `/contact` — enquiry form, direct contact cards and a printable resume summary

## Design system

The palette lives in `priv/static/css/app.css` as CSS custom properties:

| Token | Value |
| --- | --- |
| `--bg-main` | `#090d16` |
| `--bg-card` | `#111827` |
| `--accent` | `#10b981` |
| `--accent-glow` | `rgba(16, 185, 129, 0.18)` |
| `--border-subtle` | `rgba(255, 255, 255, 0.08)` |
| `--text-primary` | `#f8fafc` |
| `--text-muted` | `#94a3b8` |

Headings and body copy use **Plus Jakarta Sans**; code, metadata and navigation tags use
**JetBrains Mono**. Fonts are loaded from Google Fonts in `root.html.heex`.

## Development

```bash
mix setup
mix phx.server
```

Then visit [localhost:4000](http://localhost:4000).

Run all checks with `mix precommit` (compile with warnings-as-errors, format and test).
In production, run `mix assets.deploy` before starting the server.

## Docker / Vercel

The root `Dockerfile` builds a prod release and serves it on `$PORT` (default `80`). `vercel.json`
selects Vercel's Container runtime, so a `git push` to `main` rebuilds the image.

Required environment variable:

- `SECRET_KEY_BASE` — generate with `mix phx.gen.secret` and set it in Vercel project settings.

Optional:

- `PHX_HOST` — overrides the public host; defaults to Vercel's `VERCEL_URL`.
- `PORT` — defaults to `80` in the container.

Deploy from the CLI with:

```bash
vercel --prod
```

Or build and run locally with Docker:

```bash
docker build -t sifunacodex-portfolio .
docker run --rm -p 4000:80 -e SECRET_KEY_BASE="$(mix phx.gen.secret)" sifunacodex-portfolio
```
