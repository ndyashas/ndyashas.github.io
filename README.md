# ndyashas.github.io

Personal website and CV built with **Hugo** and **Typst** from a single data file (`data/profile.yaml`).

## Structure

- `data/profile.yaml` — Single source of truth for bio, experience, education, projects, patents, publications, skills, honors, and certifications.
- `cv/cv.typ` — Typst CV template that reads `data/profile.yaml` and compiles to `/cv.pdf` (and `/static/CV.pdf` for legacy links).
- `content/blog/` — Markdown blog posts and project writeups.
- `layouts/` & `static/css/style.css` — Minimal, zero-JS Hugo templates and stylesheet.
- `.github/workflows/deploy.yml` — Builds both the CV PDF and Hugo site and deploys to GitHub Pages.

## Local Development

Requires `hugo` and `typst`:

```sh
make serve   # Compile CV and start Hugo dev server
make build   # Compile CV and build static site into public/
make clean   # Remove generated build artifacts
```

## GitHub Pages Setup

In the GitHub repository settings, set **Settings → Pages → Build and deployment → Source** to **GitHub Actions**.
