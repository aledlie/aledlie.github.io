# _sass Directory

Local Sass for the site. Most styling comes from the `minimal-mistakes-jekyll` gem; this directory holds only the site's variables and the theme partials that are overridden locally.

## Directory Structure

```
_sass/
├── README.md                # This file
├── variables.scss           # Site variables and mixins (loaded before the theme)
├── minimal-mistakes.scss    # Theme import list (overrides the gem's copy)
└── minimal-mistakes/        # Local overrides of the gem's partials
    ├── _footer.scss
    ├── _navigation.scss
    └── _sidebar.scss
```

## How It Loads

`assets/css/main.scss` is the entry point:

1. `@import 'variables'` loads `variables.scss`. The gem declares its variables with `!default`, so values set here win.
2. `@import 'minimal-mistakes'` loads `minimal-mistakes.scss`, which imports the theme partials in order.
3. The rest of `main.scss` holds site-specific rules, using selector specificity (not `!important`) to override the theme.

For each `@import 'minimal-mistakes/<name>'`, Sass uses the file in `_sass/minimal-mistakes/` when one exists and otherwise falls back to the gem's partial. Every partial not listed above (base, tables, syntax, page, archive, print and so on) comes from the gem. Run `bundle show minimal-mistakes-jekyll` to find the gem's sources.

Output is compressed (`sass.style` in `_config.yml`).

## Files

### `variables.scss`

- Typography: font stacks, line-height and font-weight scales, font-size scale
- Colors: core palette, gray scale, WCAG AA text colors, footer colors, base16 syntax-highlighting palette (`$base00`–`$base0f`), brand colors
- Breakpoints: `$small` (37.5em), `$medium` (48em), `$large` (62em), `$large-max`, `$large-wide` (64em), `$x-large` (86.375em)
- Spacing, timing, opacity and component-dimension scales
- Mixins: `border-subtle`, `border-light-top`, `border-light-bottom`, `border-bottom-accent`, `border-medium`, `notice-box`, `status-indicator`, `text-wrap-normal`

### `minimal-mistakes.scss`

The theme's import list. The search partial is not imported while `site.search` is off; restore `@import 'minimal-mistakes/search';` (after the footer import) when enabling search.

### `minimal-mistakes/` overrides

| File | Why it is overridden |
|------|----------------------|
| `_footer.scss` | Footer uses the kebab-case `.page-footer` class and WCAG AA footer colors |
| `_navigation.scss` | Masthead, pagination and table-of-contents styles for the local kebab-case markup |
| `_sidebar.scss` | Sidebar and author profile for the local markup (no Follow-button dropdown) |

An overridden partial replaces the gem's file entirely, so it does not pick up upstream fixes. Keep an override only when it differs from the gem in output; a partial that only swaps literals for same-value variables should be deleted so the gem's copy loads.

## Development Guidelines

- Prefer changing a variable in `variables.scss` over forking a partial.
- Put site-specific rules in `assets/css/main.scss`; raise specificity with a parent selector (`body .sidebar …`) instead of `!important`. See [docs/css-maintainability-fix.md](../docs/css-maintainability-fix.md).
- Use the theme's `breakpoint` mixin with the breakpoint variables:

  ```scss
  .my-component {
    padding: $spacing-md;

    @include breakpoint($large) {
      padding: $spacing-lg;
    }
  }
  ```

- Lint with `npm run lint:scss` and build with `npm run build` before committing.

## Related Files

- `assets/css/main.scss`: entry stylesheet and site-specific rules
- `_config.yml`: `sass` settings and theme selection
- `config/stylelintrc.json`: SCSS lint rules
