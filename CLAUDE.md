# CLAUDE.md

Guidance for Claude Code when working with this Jekyll-based personal website.

**Site:** https://www.aledlie.com | **Theme:** Minimal Mistakes (contrast skin) | **Deployment:** GitHub Pages via the `Deploy Jekyll site to Pages` workflow (`.github/workflows/jekyll.yml`, runs on push to `master`)

## Commands

```bash
# Development
bundle install              # Install Ruby deps
npm install                 # Install Node deps
npm run serve               # Serve at localhost:4000
npm run build               # Production build

# Testing
npm run test:all            # All tests (build + unit + e2e + perf)
npm run test                # Jest unit tests
npm run test:e2e            # Playwright (Chromium, Firefox, Mobile Chrome)
npm run test:performance    # Lighthouse audits (local script; CI uses `lhci autorun` with config/lighthouserc.js)
npm run test:links          # Link checker
npm run test:ci             # Local CI approximation (build + jest --coverage + Playwright, GitHub reporter)
npm run test:watch          # Jest watch mode

# Linting
npm run lint:scss           # SCSS linting
npm run lint:scss:fix       # Auto-fix SCSS
npm run format:scss         # Prettier for SCSS

# Tooling
npm run repomix             # Regenerate docs/repomix/ artifacts
```

## Architecture

> **Details:** [docs/ARCHITECTURE-DATA-FLOWS.md](docs/ARCHITECTURE-DATA-FLOWS.md) - Data flows, mermaid diagrams, component relationships
>
> **Theme:** loaded from the `minimal-mistakes-jekyll` gem; `remote_theme` is commented out in `_config.yml` (SSL workaround; see the comment there for status). Ruby 4.0.6 (`.ruby-version`).

| Component | Location | Notes |
|-----------|----------|-------|
| Config | `_config.yml` | Site settings, collections, plugins |
| Layouts | `_layouts/` | Page templates (home, single, archive, etc.) |
| Includes | `_includes/` | Schema (`*schema*`) and UI components |
| Styles | `assets/css/main.scss`, `_sass/` | Heavily customized theme |
| Homage | `homage/index.md` | Memorial tribute page to Sumedh Joshi, served at `/homage/` and linked from the nav (`_data/navigation.yml`) |
| SumedhSite | `SumedhSite/` | Holds `sumedhjoshi.github.io` and `rss-enhanced.xml`; listed under `exclude:` in `_config.yml`, so Jekyll doesn't build it |
| Tool config | `config/` | Playwright, Lighthouse, stylelint, prettier, audit-ci configs; `mise.toml` (Node 22 locally; CI matrix runs 22 and 24); `constants.js` (test constants) and `constants.py` (plotting constants) |
| Tests | `tests/` | unit/, e2e/, performance/, analytics/, baseline/, visual/, links/, test-cases/ (`coverage/`, `playwright-report/`, `tests/test-results/` are git-ignored output) |
| Utils | `utils/` | Python tooling (see `utils/README.md`): analysis/, plotting/, scripts/ (shell helpers), `mcp_server.py` |
| Scripts | `scripts/repomix/` | Repomix pipeline, git analysis (other shell helpers live in `utils/scripts/`) |
| Repomix | `docs/repomix/` | 5 artifacts (token-tree, repomix, repo-compressed, git-evolution, git-history) |

### Collections

| Collection | Purpose |
|------------|---------|
| `_posts/` | Blog posts (YYYY-MM-DD-title.md); Jekyll built-in, not declared in `_config.yml` |
| `_projects/` | Portfolio items |
| `_reports/` | Technical reports |
| `_work/` | Work items (published at `/work/:path/`) |

## Front Matter

**Blog post:**
```yaml
---
layout: single
title: "Title"
date: YYYY-MM-DD
categories: [category]
tags: [tag1, tag2]
---
```

Optional `schema_type` (e.g. `TechArticle`, `AnalysisNewsArticle`, `HowTo`) is case-sensitive; see [docs/schema/](docs/schema/) for values, templates and validation.

**Page:**
```yaml
---
layout: single
title: "Title"
permalink: /url/
author_profile: true
header:
  image: /assets/images/cover.png
---
```

## Important Notes

1. **Testing:** Run `npm run test:all` before pushing. CI (`.github/workflows/test.yml`) runs build, jest `--ci --coverage`, and Playwright as separate steps, plus audit and Lighthouse jobs
2. **Accessibility:** WCAG 2.1 AA compliant - test with `npm run test:e2e`
3. **CSS:** Many `!important` declarations in `_sass/` and `assets/css/` override the theme (intentional)
4. **Schema:** Validate changes per [docs/schema/README.md](docs/schema/README.md) (Google Rich Results Test)
5. **Liquid:** Wrap `{{...}}` in `{% raw %}...{% endraw %}`
6. **Ruby warnings:** Deprecation warnings suppressed via `RUBYOPT="-W:no-deprecated"` in npm scripts

## Documentation

| Doc | Purpose |
|-----|---------|
| [docs/README.md](docs/README.md) | Docs index |
| [docs/CHANGELOG.md](docs/CHANGELOG.md) | Change history |
| [docs/schema/](docs/schema/) | Schema.org guides |
| [docs/setup/](docs/setup/) | Local setup: Doppler secrets, build issue fixes |
| [docs/css-maintainability-fix.md](docs/css-maintainability-fix.md) | `!important` reduction notes (context for the CSS note above) |
| [docs/BACKLOG.md](docs/BACKLOG.md) | Open work items |
