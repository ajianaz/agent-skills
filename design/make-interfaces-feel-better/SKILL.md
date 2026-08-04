---
name: make-interfaces-feel-better
description: >-
  UI polish review layer — the small details that make interfaces feel better. 19 core principles
  with exact values for animations, typography, surfaces, icons, and performance. Supports quick
  and full review modes with structured verdicts. Use when reviewing frontend polish, implementing
  micro-interactions, or auditing visual detail work. Complements design-taste-frontend (creative
  direction) and hallmark (anti-slop audit).
version: 1.1.0
author: Jakub Krehel (adapted for Hermes)
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [design, ui, polish, animation, typography, micro-interaction, review, surfaces, icons, performance]
    related_skills: [design-taste-frontend, hallmark, design-engineering, motion-design]
  source: https://github.com/jakubkrehel/make-interfaces-feel-better
---

# Details that make interfaces feel better

> **Polish review layer.** This skill does NOT cover creative direction, design taste, or page architecture
> — those are handled by `design-taste-frontend` and `hallmark`. This skill handles the micro-details:
> animations, typography, surfaces, icons, and performance that separate good interfaces from great ones.

Great interfaces rarely come from a single thing. It's usually a collection of small details that compound into a great experience. Apply these principles when building or reviewing UI code. Before suggesting or writing a fix, identify the project's existing styling system and express the change in that system: Tailwind in a Tailwind project, plain CSS in a CSS project, or the established CSS-in-JS approach. Never introduce a second styling system just to apply a polish fix.

When reviewing, slow the interface down: replay motion at 10% speed in the browser's Animations panel and walk every state: hover, focus, active, loading, empty. What feels off at 10% speed is what's subtly wrong at full speed.

### Pre-Review Checklist

Before starting any review, run these checks in order:

1. **Confirm site is accessible** — `curl -s -o /dev/null -w "%{http_code}" <url>` or `web_extract`. If the live site returns 404/5xx, note it in the Verdict section immediately and offer to review from source code instead. Don't discover site inaccessibility mid-review.
2. **Identify framework and defaults** — VitePress, Next.js, Docusaurus, etc. Framework defaults (VitePress theme CSS, shadcn tokens) handle many polish rules automatically. Document which rules are framework-handled vs which need custom CSS. This prevents false-positive findings on things the framework already gets right.
3. **Locate all CSS sources** — `<style>` blocks in markdown/HTML, linked stylesheets, CSS custom properties, framework theme overrides, Tailwind config. Missing a CSS source means missing findings.

**Value by context:**
- **Vanilla HTML/CSS** — highest finding density (15+ findings per 300 lines typical). No defaults, every rule must be manually implemented.
- **VitePress / Docusaurus** — moderate (5-10 findings). Default themes handle font smoothing, responsive layout, surface borders, nav transitions. Focus on custom `<style>` blocks and markdown content.
- **SvelteKit + Tailwind + shadcn** — low-moderate (3-8 findings). `design-engineering` skill's token system handles most polish. Focus on animation, icon consistency, and text-wrap.

### Source-Only Review (No Browser)

When browser tools (Playwright, Chrome DevTools) are unavailable, perform a **source-only CSS audit**:

1. **Parse the CSS** — read all `<style>` blocks and linked stylesheets. Build a mental model of the element hierarchy.
2. **Trace every `transition` declaration** — check what property it targets and whether any state changes (`:hover`, `:active`, `:focus`) use a different transform function on the same `transform` property (see Common Mistakes: transform conflict).
3. **Check border colors** — search for `border` or `outline` with non-neutral rgba values (tinted = bug).
4. **Verify `text-wrap`** — grep for headings without `text-wrap: balance` and body text without `text-wrap: pretty`.
5. **Check `:active` states** — every element with a `:hover` transform should also have an `:active` state with `scale(0.96)`.
6. **Check for emoji-as-icons** — grep for emoji characters in `<div class="icon">` or heading prefixes. Flag for SVG replacement in production contexts.

Source-only reviews catch ~80% of polish issues. The remaining 20% require visual runtime checks (spacing perception, animation timing feel, optical alignment).

---

## Quick Reference

| Category | When to Use | Reference File |
| --- | --- | --- |
| Typography | Text wrapping, font smoothing, tabular numbers | [references/typography.md](references/typography.md) |
| Surfaces | Border radius, optical alignment, shadows, image outlines, hit areas | [references/surfaces.md](references/surfaces.md) |
| Animations | Interruptible animations, enter/exit transitions, icon animations, scale on press, motion restraint | [references/animations.md](references/animations.md) |
| Icons | Icon stroke weight, states via `currentColor`, outline vs fill, sizing, RTL flipping | [references/icons.md](references/icons.md) |
| Performance | Transition specificity, `will-change` usage | [references/performance.md](references/performance.md) |

Load reference files on demand — do NOT load all at once. Only read the file for the category you're working on.

---

## Core Principles (19 Rules)

### 1. Concentric Border Radius

Outer radius = inner radius + padding. Mismatched radii on nested elements is the most common thing that makes interfaces feel off.

### 2. Optical Over Geometric Alignment

When geometric centering looks off, align optically. Buttons with icons, play triangles, and asymmetric icons all need manual adjustment.

### 3. Shadows for Elevation, Borders for Structure

For buttons, cards, and containers whose border exists only to create depth, prefer layered transparent `box-shadow` values. Keep borders that communicate structure or state: dividers, layout separators, and selected or focus states.

### 4. Interruptible Animations

Use CSS transitions for interactive state changes — they can be interrupted mid-animation. Reserve keyframes for staged sequences that run once.

### 5. Split and Stagger Enter Animations

For an infrequent staged entrance where sequence helps communicate hierarchy, break content into semantic chunks and stagger them by ~100ms instead of animating one container. Do not stagger routine, high-frequency interactions.

### 6. Subtle Exit Animations

Use a small fixed `translateY` instead of full height. Exits should be softer than enters. Use `ease-out` for both enter and exit transitions.

### 7. Contextual Icon Animations

Animate icons with `opacity`, `scale`, and `blur` instead of toggling visibility. Use exactly these values: scale from `0.25` to `1`, opacity from `0` to `1`, blur from `4px` to `0px`.

- **Svelte / SvelteKit**: Use Svelte's `transition:fade` + `transition:scale` with `{ duration: 300 }`, or the `fly` transition with `{ y: 0, duration: 200 }`. No external library needed.
- **React (Motion)**: Use `transition: { type: "spring", duration: 0.3, bounce: 0 }` — bounce must always be `0`.
- **CSS fallback**: Keep both icons in the DOM (one absolute-positioned) and cross-fade with CSS transitions using `cubic-bezier(0.2, 0, 0, 1)`.

### 8. Font Smoothing

Apply `-webkit-font-smoothing: antialiased` to the root layout on macOS for crisper text.

### 9. Tabular Numbers

Use `font-variant-numeric: tabular-nums` for any dynamically updating numbers to prevent layout shift.

### 10. Text Wrapping

Use `text-wrap: balance` on headings. Use `text-wrap: pretty` for body text to avoid orphans.

### 11. Image Outlines

Add a subtle `1px` outline with low opacity to images for consistent depth. The color must be pure black in light mode (`oklch(0 0 0 / 0.1)`) and pure white in dark mode (`oklch(1 0 0 / 0.1)`), never a near-black like slate, zinc, or any tinted neutral. A tinted outline picks up the surface color underneath it and reads as dirt on the image edge.

### 12. Scale on Press

A subtle `scale(0.96)` on click gives buttons tactile feedback. Always use `0.96`. Never use a value smaller than `0.95` — anything below feels exaggerated. In Svelte, use `active:scale-[0.96] transition-transform duration-150` or `onclick` with `animate:scale`. In React, `whileTap={{ scale: 0.96 }}`.

### 13. Skip Animation on Page Load

Use `initial={false}` on `AnimatePresence` (React/Motion) or `{ intro: false }` on Svelte transitions to prevent enter animations on first render. Verify it doesn't break intentional entrance animations.

### 14. Never Use `transition: all`

Always specify exact properties: `transition-property: scale, opacity`. Tailwind's `transition-transform` covers `transform, translate, scale, rotate`.

### 15. Use `will-change` Sparingly

Only for `transform`, `opacity`, `filter` — properties the GPU can composite. Never use `will-change: all`. Only add when you notice first-frame stutter.

### 16. Minimum Hit Area

Interactive elements should prefer a 44×44px hit area for touch or mobile contexts. In dense desktop interfaces, use at least 40×40px. Extend with a pseudo-element if the visible element is smaller. Never let hit areas of two elements overlap.

### 17. Match Icon Stroke to Text Weight

An icon next to text carries the text's optical weight: `1.5px` stroke beside regular (400) text, `2px` beside semibold (600). One stroke weight per icon set; never mix libraries on one surface.

### 18. One SVG, Recolored per State

Icons use `currentColor` and get their states (hover, selected, disabled) from CSS color and opacity, never from separate assets. Outline variant is the default; fill variant marks the active state.

### 19. Motion Restraint

No custom animation on high-frequency interactions: the attention cost repeats on every trigger. Motion is never the only feedback channel; every animated state change also needs a static cue such as color, icon, or label.

---

## Common Mistakes

| Mistake | Fix |
| --- | --- |
| Same border radius on parent and child | Calculate `outerRadius = innerRadius + padding` |
| Icons look off-center | Adjust optically with padding or fix SVG directly |
| Border used only to fake elevation | Use layered `box-shadow` with transparency; keep structural and state borders |
| **Tinted border color on surfaces** | Use **pure neutral** `oklch(0 0 0 / X)` (light) or `oklch(1 0 0 / X)` (dark). Never palette-tinted rgba like `rgba(205,214,244,0.08)` — it reads as a hue shift, not depth. Tinted outlines pick up the surface color underneath and read as dirt |
| Jarring staged entrance or contextual exit | Stagger infrequent entrances and keep context-preserving exits subtle |
| Numbers cause layout shift | Apply `tabular-nums` |
| Heavy text on macOS | Apply `antialiased` to root |
| Animation plays on page load | Add `initial={false}` to `AnimatePresence` or `{ intro: false }` to Svelte transitions |
| `transition: all` on elements | Specify exact properties |
| **Hover `translateY` + active `scale` on same element** | CSS `transform` is a single property — `translateY` and `scale` **cannot smoothly interpolate between each other**. Hover lift + active scale on the same element snaps/janks. **Fix:** use a wrapper element for one transform (e.g., outer `div` handles `hover:translateY`, inner button handles `active:scale-96`) |
| First-frame animation stutter | Add `will-change: transform` (sparingly) |
| Tiny hit areas on small controls | Extend with a pseudo-element to 44×44px for touch/mobile, or at least 40×40px in dense desktop UI |
| Hairline icon beside bold text | Match the stroke width to the text weight |
| Separate icon assets per state | One `currentColor` SVG, states via CSS |
| Filled icons everywhere | Outline as default, fill only for the active state |
| **Emoji used as icons in production** | Emoji rendering varies across OS (Apple vs Google vs Windows). For developer tools / professional landing pages, use SVG icons with `currentColor`. Emoji are acceptable for quick prototypes only |
| Entrance animation on every hover or keystroke | Instant feedback or ≤150ms opacity/color transition |

---

## Review Output Format

Use `full` when no review mode is supplied.

| Mode | Coverage | Finding cap |
| --- | --- | --- |
| `quick` | Primary user path and highest-traffic states; report only `HIGH` and `MEDIUM` issues | 5 |
| `full` | Entire requested scope across typography, surfaces, animations, icons, and performance | 15 |

### Scope and Coverage

State the mode, exact scope, framework, styling conventions, and any review boundary. Show what was actually inspected:

| Category | Evidence inspected | Result |
| --- | --- | --- |
| Typography | Files, components, states, or checks | Findings count, `Clear`, or `Not reviewed` with a reason |

Include all five Quick Reference categories. Never imply an uninspected surface was reviewed.

### Findings

Group findings by principle. Use a markdown table with **Severity**, **Location**, **Before**, **After**, and **Why** columns. Include every change made or proposed, not a subset. Never use separate "Before:" / "After:" lines.

- **Severity**: `HIGH` makes an interaction inaccessible, misleading, unreadable, or repeatedly disruptive; `MEDIUM` creates a noticeable usability or consistency problem; `LOW` is isolated polish and appears only in `full` mode.
- **Location**: cite `path/to/file:line`. If the artifact has no source files, cite the exact screen and component instead.
- **Before / After**: show the current implementation and an actionable replacement.
- **Why**: name the violated principle and explain its user impact.

Consolidate a repeated systemic issue into one row and list every affected location. Omit principles with no findings and never pad the report to reach the cap.

### Example

#### Concentric border radius

| Severity | Location | Before | After | Why |
| --- | --- | --- | --- | --- |
| LOW | `src/lib/components/Card.svelte:28` | `rounded-xl` on card + `rounded-xl` on inner button (`p-2`) | `rounded-2xl` on card (`8 + 8 = 16`), `rounded-lg` on inner button | Nested corners should be concentric |
| LOW | `src/routes/+page.svelte:11` | `border-radius: 16px` on both nested surfaces | Outer `24px`, inner `16px` with `8px` padding | Equal nested radii make the inner surface look pinched |

#### Tabular numbers

| Severity | Location | Before | After | Why |
| --- | --- | --- | --- | --- |
| MEDIUM | `src/lib/components/Counter.svelte:17` | `<span>{count}</span>` | `<span class="tabular-nums">{count}</span>` | Proportional digits cause changing values to shift |

### Considered but Rejected

Include 1–3 real candidates in `quick` mode and 2–5 in `full` mode:

| Location | Candidate | Rejected because |
| --- | --- | --- |
| `src/lib/components/Card.svelte:28` | Increase the shadow | Existing depth matches the shared surface token; changing one card would reduce consistency |

Do not invent filler. If the scope contains fewer borderline candidates, include the ones that exist and say so.

### Verification and Verdict

After the findings:

1. **Verification**: list the exact commands or interactions run and their observed results. Walk every relevant state and inspect motion at 10% speed when animation is involved. If a check was not run, label it **Not verified** and state what remains. Always note: (a) whether browser visual verification was performed or source-only, and (b) whether the live site was accessible or review was from local source code.
2. **Verdict**: `Block` if any `HIGH` finding remains, `Needs changes` if only `MEDIUM` or `LOW` findings remain, and `Approve` only when no actionable findings remain. List every unverified check beside the verdict.

When there are no findings, omit the findings table, state "No actionable interface-polish findings", report verification and rejected candidates, and end with `Approve`.

---

## Combined Review Workflow (with hallmark)

When the user asks for a **combined review** applying both this skill and hallmark simultaneously, use this structured approach.

See **[references/combined-review-execution.md](references/combined-review-execution.md)** for the real-world dispatch strategy, dedup logic, scoring formula, and fix plan template — battle-tested on `codecoradev/web-landing`.

### Protocol

1. **Load both skills** — load hallmark SKILL.md + `references/anti-patterns.md` and this skill + all 5 reference files
2. **Scan all source files** — read every `.svelte`, `.css`, `.ts` file in scope (use `search_files` to find them)
3. **Read design tokens** — locate the token source (`tokens.css`, `@theme` block, or design system package)
4. **Run miifb first** (19 principles → concrete CSS bugs: missing `:active`, wrong hit area, token mismatch)
5. **Run hallmark second** (slop-test gates → structural patterns: template repetition, animation uniformity, invented metrics)
6. **Cross-reference for overlap** — both flagging the same issue confirms it's real, not a false positive
7. **Identify unique findings** — miifb catches per-component bugs; hallmark catches cross-page patterns neither could detect alone

### Complementarity (why both matter)

| This skill finds | Hallmark finds |
| --- | --- |
| Concrete CSS bugs (missing `:active`, wrong hit area, token mismatch) | Cross-page structural patterns (repeated macro-template, CTA pattern repetition) |
| Per-component micro-detail issues | Animation uniformity and quantity across the whole page |
| Framework-specific pitfalls (Svelte transitions, React AnimatePresence) | Anti-slop tells (emoji in CTA, generic subtitle, invented metrics) |

### Output format

Produce a single unified report with 4 parts:
1. miifb principle review table (Severity / Principle / File / Before / After)
2. Hallmark gate audit table (Gate / Severity / Status / Detail)
3. Combined analysis: overlap table + unique-per-skill tables
4. Prioritized fix plan (Impact × Effort matrix)

### Real-World Results (SvelteKit 5 + Tailwind v4)

From combined review of `codecoradev/web-landing` (22 source files):

| Metric | miifb (19 rules) | Hallmark (58 gates) |
| --- | --- | --- |
| HIGH findings | 3 | 2 |
| MEDIUM findings | 5 | 4 |
| LOW findings | 4 | 5 |
| Score | **B+** | **A-** |
| Overlap (both flagged) | 3 findings (reduced-motion x2, button feedback) | 3 findings |
| Total unique findings | 19 (from 23 raw) | — |

**Key takeaway:** Overlap in reduced-motion + button feedback confirms **real issues**, not false positives. miifb catches CSS bugs, hallmark catches structural patterns. No conflicts between skills.

---

## Framework-Specific Pitfalls

### Svelte / SvelteKit

**⚠ CRITICAL: `transition:*` directives do NOT respect `prefers-reduced-motion`.**

Svelte's `transition:fly`, `transition:scale`, `transition:slide`, and `transition:blur` run regardless of the user's `prefers-reduced-motion` setting. This is different from CSS transitions which can be wrapped in `@media (prefers-reduced-motion: reduce)`.

**Mitigation patterns:**
```svelte
// Pattern 1: Conditional transition (recommended)
{#if prefersReducedMotion}
  <!-- no transition directive -->
{:else}
  <div transition:fly={{ y: 30, duration: 600 }}>
{/if}

// Pattern 2: Zero-duration fallback
<div transition:fly={{ y: 30, duration: prefersReducedMotion ? 0 : 600 }}>
```

**Also applies to:** `animate:scale`, `in:fly`, `out:slide` — all Svelte transition/animate directives.

**SSR-safe hero animation pattern (reference implementation):**
The pattern in `app.css` using `@media (prefers-reduced-motion: no-preference) { .js .intro { ... } }` is the gold standard — content renders in HTML (SEO/LCP safe), animation only applies when JS is present AND user hasn't requested reduced-motion. Use this pattern, not `transition:*`, for hero entrances.

**Common gap:** Projects correctly implement reduced-motion for CSS animations but forget to check it for Svelte `transition:*` directives in components like `StatBar`, `TerminalDemo`, counters, and animated cards. Audit BOTH.

---

## Relationship to Other Skills

This skill is one layer in a three-layer design system:

| Layer | Skill | Question |
| --- | --- | --- |
| **Creative Direction** | `design-taste-frontend` | "What should I build and how should it look?" |
| **Polish Review** | `make-interfaces-feel-better` (this skill) | "Are the micro-details polished?" |
| **Anti-Slop Audit** | `hallmark` | "Does this look AI-generated?" |

Additional complementary skills:
- `design-engineering` — SvelteKit + shadcn-specific design engine (tokens, spacing, composition)
- `motion-design` — Animation choreography and easing theory (deeper than this skill's motion restraint rules)
