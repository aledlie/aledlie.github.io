# CLAUDE.md

Guidance for Claude Code when working with this Jekyll-based personal website.

**Site:** https://www.aledlie.com | **Theme:** Minimal Mistakes (contrast skin) | **Deployment:** GitHub Pages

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
npm run test:e2e            # Playwright (Chrome, Firefox, Safari, Mobile)
npm run test:performance    # Lighthouse audits
npm run test:links          # Link checker
npm run test:ci             # CI variant (build + jest --coverage + Playwright, GitHub reporter)

# Linting
npm run lint:scss           # SCSS linting
npm run lint:scss:fix       # Auto-fix SCSS
```

## Architecture

> **Details:** [docs/ARCHITECTURE-DATA-FLOWS.md](docs/ARCHITECTURE-DATA-FLOWS.md) - Data flows, mermaid diagrams, component relationships

| Component | Location | Notes |
|-----------|----------|-------|
| Config | `_config.yml` | Site settings, collections, plugins |
| Layouts | `_layouts/` | Page templates (home, single, archive, etc.) |
| Includes | `_includes/` | Schema (`*schema*`) and UI components |
| Styles | `assets/css/main.scss`, `_sass/` | Heavily customized theme |
| Tool config | `config/` | Playwright, stylelint configs |
| Tests | `tests/` | unit/, e2e/, performance/, analytics/, baseline/, visual/, links/ |
| Utils | `utils/` | analysis/, plotting/, scripts/ |
| Scripts | `scripts/repomix/` | Repomix pipeline, git analysis |
| Repomix | `docs/repomix/` | 5 artifacts (token-tree, repomix, repo-compressed, git-evolution, git-history) |

### Collections

| Collection | Purpose |
|------------|---------|
| `_posts/` | Blog posts (YYYY-MM-DD-title.md); Jekyll built-in, not declared in `_config.yml` |
| `_projects/` | Portfolio items |
| `_reports/` | Technical reports |
| `_work/` | Work-in-progress |

## Front Matter

**Blog post:**
```yaml
---
layout: single
title: "Title"
date: YYYY-MM-DD
categories: [category]
tags: [tag1, tag2]
schema_type: tech-article  # Optional: tech-article, analysis-article, how-to
---
```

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

1. **Testing:** Run `npm run test:all` before pushing (CI runs `test:ci`)
2. **Accessibility:** WCAG 2.1 AA compliant - test with `npm run test:e2e`
3. **CSS:** Many `!important` declarations in `_sass/` and `assets/css/` override the theme (intentional)
4. **Schema:** Validate changes with [Google Rich Results Test](https://search.google.com/test/rich-results)
5. **Liquid:** Wrap `{{...}}` in `{% raw %}...{% endraw %}`
6. **Ruby warnings:** Deprecation warnings suppressed via `RUBYOPT="-W:no-deprecated"` in npm scripts

## Documentation

| Doc | Purpose |
|-----|---------|
| [docs/ARCHITECTURE-DATA-FLOWS.md](docs/ARCHITECTURE-DATA-FLOWS.md) | Architecture deep dive |
| [docs/CHANGELOG.md](docs/CHANGELOG.md) | Change history |
| [docs/schema/](docs/schema/) | Schema.org guides |
| [docs/setup/](docs/setup/) | Local setup troubleshooting |
| [docs/BACKLOG.md](docs/BACKLOG.md) | Open work items |

---
**Last Updated:** 2026-12-16
