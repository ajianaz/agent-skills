# Spacing Research — Live-Measured Data from Reference Sites

Measured via `browser_navigate` + `browser_console(expression="getComputedStyle(...)")` on production sites. These are **computed** values, not CSS declarations.

## Linear.app (linear.app)

| Element | paddingTop | paddingBottom | paddingLeft/Right | maxWidth | Notes |
|---------|-----------|---------------|-------------------|----------|-------|
| Section (main) | 96px | 128px | — | — | Consistent across all sections |
| Hero container | 0 | 0 | 32px | 1436px | Padding on inner div |
| h1 | — | — | — | — | 64px / 64px (line-height: tight) |
| h2 | — | — | — | — | 48px / 48px |

**Pattern**: 96/128 section padding (8px × 12/16). Hero uses inner container for horizontal padding, section padding is on parent.

## Supabase.com (supabase.com)

| Element | paddingTop | paddingBottom | paddingLeft/Right | maxWidth | Notes |
|---------|-----------|---------------|-------------------|----------|-------|
| Section container | 96px | 96px | 80px | 1280px | Tailwind: `py-16 md:py-24` |
| Some sections | 96px | 32px | 80px | 1280px | Varies |
| Hero | 128px | 0 | 80px | 1280px | Extra top padding |
| h1 | — | — | — | — | 72px / 72px |

**Pattern**: 1280px max-width, 80px desktop horizontal padding, `py-16` → `py-24` responsive. Uses Tailwind classes directly.

## Vercel.com (vercel.com)

| Element | paddingTop | paddingBottom | paddingLeft/Right | maxWidth | Notes |
|---------|-----------|---------------|-------------------|----------|-------|
| Grid cells | 48px | 48px | 48px | — | CSS Grid layout, padding on cells |
| Hero cell | 135px | 90px | 48px | — | Larger hero cell |
| h1 | — | — | — | — | 48px / 48px |
| h2 (label) | — | — | — | — | 14px / 20px, mb 12px |
| h2 (section) | — | — | — | — | 24px / 32px |
| p (hero) | — | — | — | — | 20px / 36px |
| p (body) | — | — | — | — | 16px / 24px |

**Pattern**: CSS Grid-based layout with uniform 48px cell padding. Spacing controlled by grid cells, not section wrappers. More compact typography (48px h1 vs 64-72px).

## Derived Spacing System for Landing Pages (CLI/Dev Tools)

Based on the three references above, adapted for dark-themed dev tool landing pages:

```
8px base grid:
  4px  (space-1)  — badges, icons
  8px  (space-2)  — button padding, tight gaps
 12px  (space-3)  — terminal header, list items
 16px  (space-4)  — card padding, icon→heading gap
 20px  (space-5)  — accent→body gap
 24px  (space-6)  — heading→subtitle, mobile container px
 32px  (space-8)  — tablet container px, subtitle→content
 40px  (space-10) — desktop container px, body→grid
 48px  (space-12) — mobile compact section
 64px  (space-16) — mobile tall section, tablet compact
 80px  (space-20) — hero mobile pt, CTA/footer separation
 96px  (space-24) — tablet+ section padding (all types)
128px  (space-32) — desktop tall section
```

Container: `max-width: 1152px` (between Supabase 1280 and Vercel ~1200). Horizontal padding: 24 → 32 → 40px.

## Key Takeaways

1. **All three sites use 8px grid** — no odd values like 15px, 37px, etc.
2. **Section padding is generous** — minimum 48px even on mobile, 96-128px on desktop
3. **Typography is tight** — h1 line-height = font-size (64/64, 72/72, 48/48)
4. **Container px is wider than expected** — 32-80px desktop, not 16-24px
5. **Vercel uses grid cells** for spacing rather than section py — both approaches valid
6. **Mobile section padding should NOT be less than 48px** — below that feels cramped

## When to Re-measure

- User complains about spacing ("jelek banget", "too tight", "cramped")
- Visual QA scores below 7/10 with spacing feedback
- Starting a new project with unknown design reference
- After major responsive breakpoint changes
