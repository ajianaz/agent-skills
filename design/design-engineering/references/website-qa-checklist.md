# Website QA Checklist — 10-Point Design Verification

Proven on cora-cli website (cora.ajianaz.dev). Run after every design iteration. Each check uses a specific technique.

## Checklist

| # | Check | Technique | Pass Criteria |
|---|-------|-----------|---------------|
| 1 | Inline styles | `grep -rn 'style="' src/ --include="*.svelte" \| wc -l` | ≤ 3 (only valid exceptions) |
| 2 | 8px grid spacing | `grep -rn 'p-\[.*px\]\|m-\[.*px\]\|gap-\[.*px\]' src/ --include="*.svelte"` | Zero arbitrary pixel values |
| 3 | Section rhythm | Visual scan + browser_console section padding measurement | Alternating tall/compact, mobile ≥48px |
| 4 | Container width | `grep -rn 'max-w-' src/ --include="*.svelte"` | Single consistent max-width (1152px landing, 1200px dashboard) |
| 5 | Typography scale | `grep -rn 'text-\[' src/ --include="*.svelte"` | No arbitrary font sizes — all from 14-step scale |
| 6 | Color system | `grep -rnE '#[0-9a-fA-F]{3,8}\|rgb[a]?\(' src/ --include="*.svelte"` | Zero hardcoded hex/rgb — all CSS variables |
| 7 | Touch targets | `grep -rn 'min-h-\[' src/ --include="*.svelte"` | All interactive elements ≥ 44px |
| 8 | Responsive breakpoints | `grep -rn 'sm:\|md:\|lg:' src/ --include="*.svelte" \| wc -l` | Present on all layout/spacing classes |
| 9 | Horizontal overflow | `browser_console("document.documentElement.scrollWidth > document.documentElement.clientWidth")` | False (no overflow) |
| 10 | Docs pages | Visual QA + source grep for `.docs-content` | All docs wrapped, consistent styling |

## Execution Order

1. **Grep-based checks first** (1, 2, 4, 5, 6, 7, 8) — fast, no browser needed
2. **Browser visual QA** (3, 9, 10) — needs deployed site or local dev server
3. **Fix issues in priority order** — layout > spacing > color > touch targets > polish

## Common Findings & Fixes

| Finding | Fix Pattern |
|---------|-------------|
| `style="transition-delay: Xms"` | → `[transition-delay:Xms]` Tailwind arbitrary |
| `style="color: var(--x)"` | → `text-[var(--x)]` Tailwind arbitrary |
| `style="display:flex;..."` | → `flex items-center gap-N` Tailwind utilities |
| `max-width: 767px` media query | Only valid for docs sidebar collapse — use `min-width` for everything else |
| Hero font too large on mobile | → `text-4xl sm:text-5xl md:text-6xl lg:text-7xl` |
| Docs nav `max-width: 768px` | Usually should be `min-width: 768px` (typo) |
| `--space-15` in CSS | DOES NOT EXIST in scale — use nearest valid value |

## Browser QA Script (paste into console)

```javascript
// Quick 5-point visual QA
const checks = {
  overflow: document.documentElement.scrollWidth > document.documentElement.clientWidth,
  inlineStyles: document.querySelectorAll('[style]').length,
  hasHeader: !!document.querySelector('header, nav'),
  touchTargets: [...document.querySelectorAll('button, a')].filter(e => {
    const r = e.getBoundingClientRect();
    return r.width < 44 || r.height < 44;
  }).length,
  headingScale: [...document.querySelectorAll('h1,h2,h3')].map(e => ({
    tag: e.tagName, size: getComputedStyle(e).fontSize
  }))
};
console.table(checks);
console.log(' heading sizes:', checks.headingScale);
```

## Visual QA Rating Scale

| Score | Meaning |
|-------|---------|
| 1-3 | Major issues — spacing wrong, no design system, broken responsive |
| 4-5 | Decent — has design system but inconsistent, some anti-patterns |
| 6-7 | Good — consistent spacing, typography, color, minor polish needed |
| 8-9 | Excellent — production-quality, reference-site level |
| 10 | Perfect — no visible improvements possible |

**Sibung threshold**: Don't ship below 7/10. When rated 4-6, stop and fix before asking for review.
