# CSS Maintainability Fix

**Date**: 2026-01-31
**Updated**: 2026-12-23 (search override and footer flags removed; see below)
**Goal**: Reduce `!important` declarations from 130 to <20 justified ones while maintaining WCAG AA compliance and visual parity.

## Results Summary

| Location | Before | After | Change |
|----------|--------|-------|--------|
| `assets/css/main.scss` | 123 | 0 | -123 |
| `_sass/minimal-mistakes/_footer.scss` | 6 | 0 | -6 (removed 2026-12-23) |
| `_sass/minimal-mistakes/_search.scss` | 1 | 0 | -1 (file removed 2026-12-23) |
| **Custom Code Total** | **130** | **0** | **-130** |

### Compiled CSS Analysis

The compiled `main.css` contains 51 `!important` declarations, all from:
- Vendor CSS (Magnific Popup lightbox)
- Theme gem print styles
- Theme gem notice/button components

## Techniques Used

### 1. CSS Custom Properties / Variable Overrides

Overrode theme's base16 syntax highlighting variables in `_sass/variables.scss`. The theme uses `!default` flags, so defining variables before import takes precedence.

```scss
// Override theme's dark base16 palette with light theme colors
$base00: $code-bg;           // Background - light gray
$base05: $text-color;        // Default text - dark
$base08: $syntax-error;      // Errors - red
$base0b: $syntax-string;     // Strings - red
$base0e: $syntax-keyword;    // Keywords - dark red
```

**Impact**: Eliminated 62 syntax highlighting `!important` declarations.

### 2. Specificity Escalation

Used parent context (`html body`, `body`) instead of `!important` to increase specificity.

```scss
// Before: a { color: $text-color !important; }
// After:
html body a { color: $text-color; }
```

Specificity breakdown:
- `a` = (0,0,1)
- `html body a` = (0,0,3) - wins cascade

**Impact**: Eliminated global link, code block, and layout clearing overrides.

### 3. New Utility Mixin

Created `text-wrap-normal` mixin for repeated sidebar text truncation fixes:

```scss
@mixin text-wrap-normal {
  overflow: visible;
  text-overflow: clip;
  white-space: normal;
  max-width: none;
}
```

**Impact**: Eliminated 17 text truncation `!important` declarations with clean, reusable code.

### 4. Contextual Selectors

Used parent class context for higher specificity:

```scss
// Before: .author__avatar { display: block !important; }
// After:
body .sidebar .author__avatar { display: block; }
```

**Impact**: Eliminated author profile and archive link overrides.

## Remaining `!important` in custom code (none)

### Footer Colors (removed)
The original fix kept six `!important` flags on the footer text and link colours in `_sass/minimal-mistakes/_footer.scss`. They were removed on 2026-12-23: the footer selectors already outrank every competing rule (`.page__footer-copyright a` at (0,1,1) beats `html body a` at (0,0,3), and comes after the theme's `a:visited`), so the WCAG AA colours apply without them. Contrast ratios are unchanged: 7.4:1 and 14.0:1.

### Search Widget (removed)
The original fix kept one `!important` in `_sass/minimal-mistakes/_search.scss` for the Algolia widget. That override file was deleted on 2026-12-23, along with its import in `_sass/minimal-mistakes.scss`, because `site.search` is off and no page renders search markup. If search is enabled again, restore the import (the gem's partial then loads) and re-check whether the Algolia override is still needed.

## Files Modified

| File | Changes |
|------|---------|
| `_sass/variables.scss` | Added base16 overrides, `text-wrap-normal` mixin |
| `assets/css/main.scss` | Removed 123 `!important`, restructured selectors |

## Verification

- Build: `npm run build` - SCSS compiles without errors
- Unit tests: `npm run test` - 203 tests passing
- Visual verification: Manual comparison shows identical rendering

## Architecture Notes

The fix leverages CSS cascade order:
1. `_sass/variables.scss` - Loaded first, defines base16 overrides
2. Theme gem `_variables.scss` - Uses `!default`, our values take precedence
3. Theme components - Use our variable values
4. `assets/css/main.scss` - Loaded last, can use specificity to override

This approach is more maintainable because:
- Variable overrides are centralized
- Specificity is predictable (no `!important` arms race)
- New overrides follow established patterns
