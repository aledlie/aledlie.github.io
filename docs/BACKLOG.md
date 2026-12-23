# Backlog

## High Priority

- [x] **B1** — Add OTEL-driven self-optimization to minimal-mistakes-theme skill
  - Parse OTEL telemetry spans (`plugin-pre-tool`/`plugin-post-tool`) to track skill activation frequency, conversion rate, and token cost
  - Build activation-conversion funnel: how often the skill is triggered vs. produces a useful result
  - Auto-tune `SKILL.md` description and trigger keywords based on low-conversion patterns
  - Add threshold checks: flag when activation rate drops or token burn per invocation exceeds budget
  - Store optimization state in `~/.claude/otel-improvement-state.json` (follow otel-improvement pattern)
  - Output a scorecard after each optimization pass (activations, conversions, avg tokens, score delta)

## CSS Cleanup (P2–P4)

### B2: Settle one class-naming convention between local templates and the theme gem (P2)
**Priority**: P2 | **Source**: session 2026-12-23 `/simplify _sass/minimal-mistakes/*` (altitude review)
Local `_includes`/`_layouts` emit kebab-case classes (`page-content`, `page-hero`, `masthead-inner-wrap`) while the gem's unforked partials still style the BEM names (`.page__content`, `.page__hero`, `.masthead__inner-wrap`), so those gem rules match nothing and `assets/css/main.scss` re-supplies the styling by hand. The reverse also occurs: `_includes/nav_list` and `_includes/toc` still emit `nav__list`, `nav__title`, `sidebar__right`. Either restore the gem's class names in the local templates (the three remaining forks in `_sass/minimal-mistakes/` then lose most of their reason to exist) or fork and rename every gem partial. Deferred: touches about 50 includes, 10 layouts and tests that select on class names, and changes rendering, so it needs a visual pass. Decide this before B5 and B9.

### B3: Masthead nav hover underline and overflow menu are not wired up (P3) (review) — **Done 2026-12-23**
**Priority**: P3 | **Source**: session 2026-12-23 `/simplify` (efficiency and simplification reviews)
**Status**: Done 2026-12-23. Removed the unused toggle button and empty `hidden-links` list from `_includes/masthead.html`, since `assets/css/main.scss` already wraps the links on mobile by design ("no JS menu toggle is loaded"). The hover underline was not restored: `.greedy-nav .nav-links a:hover` in `main.scss` sets only `border-bottom-color` with no border, so adding one is a design change still open to decide. Uncommitted.
The hover underline lived in `.greedy-nav .visible-links a::before`, but `_includes/masthead.html:14` names the list `nav-links`, so it never showed; the toggle rule targeted `.greedy-nav__toggle` while the markup is `greedy-nav-toggle`, and no script ever removes `hidden` from `.hidden-links`. The dead rules were deleted in this session. Decide whether the underline and the overflow menu are wanted: if yes, restyle against the real class names (and load a toggle script); if no, remove the unused toggle button and `hidden-links` list from `_includes/masthead.html:33-37`. Deferred: either choice changes behaviour.

### B4: Replace link-colour specificity overrides with theme variables and drop the footer `!important` flags (P3) — **Partially done 2026-12-23**
**Priority**: P3 | **Source**: session 2026-12-23 `/simplify` (altitude and simplification reviews)
**Status**: Partially done 2026-12-23. Masthead link colours now come from `$masthead-link-color` and `$masthead-link-color-hover`, the `html body .greedy-nav a` block is removed, and the six footer `!important` flags are removed (computed styles identical; accessibility, layout and navigation Playwright specs pass in Chromium). Remaining: the `html body a` block stays, because replacing it with `$link-color-hover` would also change hover colour on pagination and other links that use that variable, and `$link-color-visited` was left unchanged for the same reason.
`html body a` and `html body .greedy-nav a` in `assets/css/main.scss:572-589` exist to beat the gem's link colours, and six `!important` flags in `_sass/minimal-mistakes/_footer.scss:51,54,58,77,88,91` exist alongside them. Set `$link-color-visited`, `$link-color-hover`, `$masthead-link-color` and `$masthead-link-color-hover` in `_sass/variables.scss`, drop the two `html body` blocks (keep one `a { text-decoration: none }` rule), and remove the six flags; by specificity they already have nothing to beat. Deferred: the flags carry the WCAG AA footer colours, so the change needs the Playwright accessibility suite to confirm. Update `docs/css-maintainability-fix.md` when done.

### B5: Move the sidebar profile layout from main.scss into the sidebar override (P3) — **Done 2026-12-23**
**Priority**: P3 | **Source**: session 2026-12-23 `/simplify` (altitude and reuse reviews)
**Status**: Done 2026-12-23. The profile layout now lives in `_sass/minimal-mistakes/_sidebar.scss` and the `body .sidebar` block, its dead mobile `.sidebar` padding rule and the unused `.btn` rule are gone from `assets/css/main.scss`. Computed styles are identical on 5 pages at 6 widths, apart from `vertical-align` on three block elements where it has no effect. The `clear: none` overrides on `#page-wrapper` and `#main` stay because they counter the gem's `_page.scss`. Uncommitted.
`_sass/minimal-mistakes/_sidebar.scss:106,129,176` keeps the gem's `table-cell` layout, small avatar box and `@include clearfix` (line 10), and `assets/css/main.scss:125-260` undoes each under a `body .sidebar` prefix, including `clear: none` at lines 105, 114 and 138. Since the partial is already a local override, edit it directly and delete the resets and the `body` prefix from `main.scss`. The Follow-button dropdown part of this was done in this session. Deferred: larger straight merge than the review scope; depends on B2 for whether the fork survives.

### B6: Remove the desktop sidebar opacity dimming and its contrast patches (P3) (review)
**Priority**: P3 | **Source**: session 2026-12-23 `/simplify` (altitude review)
`.sidebar` is dimmed with `opacity: $opacity-muted` at `$large` (`_sass/minimal-mistakes/_sidebar.scss:15-20`), and three rules patch the contrast that this costs: `.p-locality` (`_sidebar.scss:170`), the bio colour and the `homeLocation` colour in `assets/css/main.scss` (the last is dead because the span's own colour wins). Removing the opacity and hover transition lets all three go. Deferred: it changes rendering (the sidebar is no longer dimmed on desktop), so it is a design decision.

### B7: Remove declarations in main.scss that repeat the theme partials (P4) — **Done 2026-12-23**
**Priority**: P4 | **Source**: session 2026-12-23 `/simplify` (reuse review)
**Status**: Done 2026-12-23. All six declarations removed and the media query now uses `$large-max`; computed styles are identical on 5 pages at 3 widths. Uncommitted.
`assets/css/main.scss` repeats values the partials already set: `display: flex` and `align-items: center` on `.greedy-nav` (line 59 and the line before), `border-radius: $border-radius-circle` on `.author-avatar img` (172), `background: $code-bg` on highlighted code (337, equal to `$base00`), and `width: 100%` plus `border-collapse: collapse` on `table` (426-427). `@media (max-width: $large - 0.0625em)` at line 129 recomputes `$large-max`. Deferred: outside the reviewed files; rendering is unchanged.

### B8: Prune and correct value aliases in variables.scss (P4) — **Partially done 2026-12-23**
**Priority**: P4 | **Source**: session 2026-12-23 `/simplify` (altitude and reuse reviews)
**Status**: Partially done 2026-12-23. Removed the 25 variables that nothing references (including `$spacing-xxs-rem` and `$border-width-thick`, whose one use as padding is now the literal `2px`). Remaining: `$opacity-disabled` duplicates `$opacity-muted`, and the swaps that are not value-equal to the gem (such as `1rem` to `$spacing-md` on `.greedy-nav a`) were left because correcting them changes output.
About 40 variables in `_sass/variables.scss` are aliases introduced by commit b4daf404 for the forked partials. Several are now unused after this session's deletions (check `$arrow-offset-top`, `$arrow-offset-inner`, `$arrow-border-width`, `$max-height-collapse`, `$nav-toggle-height`, `$transform-offset-sm`, `$font-size-nav-items`), and some are misnamed or used off-meaning: `$spacing-xxs-rem` holds an em value, `$border-width-thick` is used as padding at `_sass/minimal-mistakes/_sidebar.scss` (`.author-urls a`), and `$opacity-disabled` equals `$opacity-muted`. Some earlier swaps were not value-equal to the gem (`1rem` became `$spacing-md`, which is `1em`, on `.greedy-nav a`). Deferred: outside the reviewed files; correcting a mis-mapped token changes output slightly.

### B9: Trim the remaining navigation override (P4)
**Priority**: P4 | **Source**: session 2026-12-23 `/simplify` (efficiency and simplification reviews)
In `_sass/minimal-mistakes/_navigation.scss`: the `.breadcrumbs` block (lines 9-45) ships although `breadcrumbs` is off in `_config.yml`; the `.disabled` declaration block is written twice (lines 95 and 149); line 75 repeats an inherited `font-family`; and the TOC indent selectors (lines 264-281) chain up to 12 compound parts where one `ul` per level would do. Also move the `.greedy-nav` rules from `assets/css/main.scss` into this file. Deferred: low value each; breadcrumbs would work if enabled, so removing them is a feature decision.

### B10: Run the Playwright and Lighthouse suites against the Sass cleanup (P3)
**Priority**: P3 | **Source**: session 2026-12-23 `/simplify`
The cleanup (three forks deleted, search import removed, dead navigation and sidebar rules removed) was checked with a computed-style comparison on 8 pages at 4 widths, SCSS lint and Jest, but `npm run test:e2e` and `npm run test:performance` were not run, and hover states and pages with highlighted code were not in the comparison. Run `npm run test:all` before pushing.
