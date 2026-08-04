# Inline Style Elimination Workflow

Systematic process for converting all inline `style=""` attributes to Tailwind classes or CSS classes. Proven on cora-cli website: 329 → 2 inline styles.

## Workflow

1. **Count**: `grep -rn 'style="' src/ --include="*.svelte" | wc -l`
2. **Categorize**: Group by pattern type (see conversion table below)
3. **Convert**: Replace each pattern with Tailwind equivalent
4. **Validate**: `npm run build` — must be clean
5. **Audit remaining**: Verify each leftover is truly unconvertible

## Conversion Patterns

| Inline Style | Tailwind Equivalent | Notes |
|-------------|---------------------|-------|
| `transition-delay: 100ms` | `[transition-delay:100ms]` | Arbitrary value — valid Tailwind v4 |
| `color: var(--muted-foreground)` | `text-[var(--muted-foreground)]` | Arbitrary value |
| `display: flex; align-items: center; gap: 0.5rem` | `flex items-center gap-2` | Standard utilities |
| `display: flex; flex-direction: column` | `flex flex-col` | Standard |
| `font-size: 32px; font-weight: 700` | `.docs-content h1` CSS class | See docs pattern below |
| `margin-bottom: 2.5rem` | `mb-10` | Use 8px grid values |
| `width: 33%` | `w-1/3` | Fraction utility |
| `color: var(--accent)` | `text-[var(--accent)]` | Arbitrary |

## Valid Inline Style Exceptions

Only 3 categories should remain:

1. **Complex gradients** — `radial-gradient(ellipse 50% 40% at 50% 40%, ...)` — Tailwind has no gradient ellipse utility
2. **Dynamic Svelte bindings** — `color: {dynamicVar}` or `--delay: {delay}ms` — runtime-computed, not static
3. **Complex multi-value transforms** — rare cases where Tailwind arbitrary becomes unreadable

**If you have >5 "exceptions", you're missing a conversion pattern.**

## Docs Pages Pattern

Docs pages with repeated heading/body/paragraph styles should use a shared `.docs-content` CSS class wrapper:

```css
/* app.css */
.docs-content { /* wraps all doc pages */ }
.docs-content h1 { font-size: 32px; font-weight: 700; margin-bottom: 1.5rem; }
.docs-content .intro { color: var(--muted-foreground); font-size: 14px; margin-bottom: 2.5rem; }
.docs-content h2 { display: flex; align-items: center; gap: 0.5rem; margin-bottom: 1.5rem; }
.docs-content p  { color: var(--muted-foreground); margin-bottom: 1rem; line-height: 1.625; }
.docs-content code { color: var(--muted-foreground); }
.docs-content table td { padding: 0.5rem 0; }
```

```svelte
<!-- Docs page -->
<div class="docs-content">
  <h1>Page Title</h1>
  <p class="intro">Introduction text</p>
  <h2>Section</h2>
  <p>Body text</p>
</div>
```

**Why CSS class over Tailwind**: When 10+ elements share the same styling pattern (all docs pages have h1, intro, h2, p), a CSS class with semantic selectors is DRY. Tailwind duplicates the same 6-8 classes on every element across every page.

## Batch Delegation Pattern

When delegating inline style cleanup to subagents:

1. **Count before** → tell subagent the exact number to eliminate
2. **Provide conversion table** — paste the patterns above in context
3. **Specify valid exceptions** — tell subagent which types to keep
4. **Verify after** — re-count with grep, never trust subagent report
5. **Build test** — `npm run build` must pass

**Subagent reliability**: Subagents may report "modified 10 files" but actually only modified 3. Always verify with `git diff --stat` or re-read files.
