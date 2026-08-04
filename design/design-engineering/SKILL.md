---
name: design-engineering
description: "Professional UI design engine for SvelteKit + shadcn-svelte + Tailwind v4. Triggers on: design, UI, component, page, layout, dashboard, landing page, sidebar, form, card, button, modal, dialog, table, theme, dark mode, color, typography, font, spacing, responsive, mobile, accessibility, a11y, animation, skeleton, empty state, loading, error state, hero section, pricing, about, blog, portfolio, nav, footer, shadcn, tailwind, svelte, design system, design tokens, CSS variables, brand, style, polish, micro-interaction, hover, focus."
version: 1.0.0
author: Hermes Agent (adapted from styleseed + design-engine)
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [design, sveltekit, shadcn, tailwind, ui, component, design-system, tokens, typography, color, layout, responsive, accessibility]
    related_skills: [claude-design, motion-design, popular-web-designs, design-md, make-interfaces-feel-better]
---

# Design Engineering Skill

> Design engine for SvelteKit + shadcn-svelte + Tailwind v4. Adapted from [bitjaru/styleseed](https://github.com/bitjaru/styleseed) (golden rules, tokens) + [TimSimpsonJr/design-engine](https://github.com/TimSimpsonJr/design-engine) (SvelteKit adapter, composition recipes).

---

## 1. Golden Rules

All content in cards (`bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]`). Single accent color — max 5 places per page. No pure black (min `oklch(0.15 0 0)`). Numbers paired with unit context (16px → lh 1.5 = 24px → spacing in 24px multiples). `gap-6` between all sections. Never repeat same section type consecutively. Card shadows ≤ 8% opacity. Touch targets ≥ 44×44px. Semantic tokens only — no hardcoded colors. Font sizes from scale only (Section 2). Verify compliance before delivery.

---

## 2. Typography Scale

14-step scale. All code uses these values exclusively.

| Token | Size | Line Height | Letter Spacing | Usage |
|-------|------|-------------|----------------|-------|
| `text-2xs` | 10px | 1.5 | +0.02em | Captions, timestamps |
| `text-xs` | 12px | 1.5 | +0.01em | Labels, badges, helpers |
| `text-sm` | 14px | 1.5 | 0 | Secondary text, table cells |
| `text-base` | 16px | 1.5 | 0 | Body text |
| `text-lg` | 18px | 1.5 | -0.005em | Lead paragraphs |
| `text-xl` | 20px | 1.35 | -0.01em | Subheadings, card titles |
| `text-2xl` | 24px | 1.35 | -0.015em | Section headings |
| `text-3xl` | 28px | 1.25 | -0.02em | Page subheadings |
| `text-4xl` | 32px | 1.2 | -0.025em | Page headings |
| `text-5xl` | 40px | 1.1 | -0.03em | Hero titles |
| `text-6xl` | 48px | 1.0 | -0.035em | Display heroes |
| `text-7xl` | 56px | 1.0 | -0.04em | Large display |
| `text-8xl` | 64px | 1.0 | -0.045em | Extra large display |
| `text-9xl` | 72px | 1.0 | -0.05em | Maximum display |

**Line height**: Display (5xl+) = 1.0–1.1, Heading (xl–4xl) = 1.2–1.35, Body (sm–lg) = 1.5, Caption (xs–2xs) = 1.5–1.65.

**Font weight**: 400 (body), 500 (labels, nav, table headers), 600 (card titles, section headings, buttons), 700 (page/hero headings). Never outside 400–700.

---

## 3. Color Tokens

### CSS Variable System

```css
:root {
  --brand: oklch(0.65 0.25 270);
  --primary: oklch(0.55 0.22 270);
  --primary-foreground: oklch(0.98 0 0);
  --secondary: oklch(0.92 0.02 270);
  --secondary-foreground: oklch(0.25 0.02 270);
  --muted: oklch(0.95 0.01 270);
  --muted-foreground: oklch(0.55 0.02 270);
  --accent: oklch(0.92 0.03 270);
  --accent-foreground: oklch(0.25 0.03 270);
  --destructive: oklch(0.55 0.22 25);
  --destructive-foreground: oklch(0.98 0 0);
  --success: oklch(0.72 0.19 145);
  --warning: oklch(0.78 0.15 85);
  --info: oklch(0.65 0.18 240);
  --background: oklch(0.99 0 0);
  --foreground: oklch(0.15 0 0);
  --card: oklch(1.0 0 0);
  --card-foreground: oklch(0.15 0 0);
  --border: oklch(0.90 0.01 270);
  --ring: oklch(0.55 0.22 270);
  --shadow-card: 0 1px 3px oklch(0.15 0 0 / 0.05);
  --shadow-card-hover: 0 4px 12px oklch(0.15 0 0 / 0.08);
}
```

**Accent scarcity**: Brand color appears in max 5 places per page (logo, primary CTA, active nav, one chart highlight, one focus ring). Status distribution: success 20%, warning 10%, info 15%, destructive 5%, neutral 50%.

---

## 4. Component Patterns (Svelte 5)

All components use `$props()`, `$state()`, `$derived()`. No `export let` — runes only.

### Card (Universal Container)

```svelte
<script lang="ts">
  interface Props {
    title?: string;
    description?: string;
    class?: string;
    children?: import('svelte').Snippet;
    action?: import('svelte').Snippet;
  }
  let { title, description, class: className = '', children, action }: Props = $props();
</script>

<div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)] {className}">
  {#if title || action}
    <div class="flex items-start justify-between mb-4">
      <div>
        {#if title}<h3 class="text-xl font-semibold text-foreground">{title}</h3>{/if}
        {#if description}<p class="text-sm text-muted-foreground mt-1">{description}</p>{/if}
      </div>
      {#if action}<div class="flex-shrink-0 ml-4">{@render action()}</div>{/if}
    </div>
  {/if}
  {@render children?.()}
</div>
```

### KPI Card

```svelte
<script lang="ts">
  interface Props {
    label: string;
    value: string;
    change?: number;
    period?: string;
    class?: string;
  }
  let { label, value, change, period = 'vs last period', class: className = '' }: Props = $props();
  let positive = $derived(change !== undefined && change >= 0);
</script>

<div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)] {className}">
  <span class="text-sm font-medium text-muted-foreground">{label}</span>
  <div class="text-4xl font-bold text-foreground tracking-tight mt-2">{value}</div>
  {#if change !== undefined}
    <div class="flex items-center gap-1.5 mt-2">
      <span class="text-sm font-medium {positive ? 'text-[var(--success)]' : 'text-[var(--destructive)]'}">
        {positive ? '+' : ''}{change}%
      </span>
      <span class="text-xs text-muted-foreground">{period}</span>
    </div>
  {/if}
</div>
```

### Form Input

```svelte
<script lang="ts">
  import { Input } from '$lib/components/ui/input/index.js';
  interface Props {
    label: string;
    type?: string;
    placeholder?: string;
    value?: string;
    error?: string;
  }
  let { label, type = 'text', placeholder = '', value = $bindable(''), error }: Props = $props();
</script>

<div class="space-y-2">
  <label class="text-sm font-medium text-foreground">{label}</label>
  <Input type={type} bind:value placeholder={placeholder} class="min-h-[44px] {error ? 'border-[var(--destructive)]' : ''}" />
  {#if error}<p class="text-xs text-[var(--destructive)]">{error}</p>{/if}
</div>
```

### Empty State

```svelte
<script lang="ts">
  interface Props {
    title: string;
    description: string;
    action?: import('svelte').Snippet;
  }
  let { title, description, action }: Props = $props();
</script>

<div class="bg-card rounded-2xl p-12 shadow-[var(--shadow-card)] text-center">
  <h3 class="text-lg font-semibold text-foreground">{title}</h3>
  <p class="text-sm text-muted-foreground mt-1 max-w-sm mx-auto">{description}</p>
  {#if action}<div class="mt-6">{@render action()}</div>{/if}
</div>
```

### Skeleton / Error State

```svelte
<!-- Skeleton -->
<div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
  <div class="h-5 w-1/3 mb-4 rounded-md bg-muted animate-pulse" />
  {#each Array(3) as _}
    <div class="h-4 w-full mb-2 rounded-md bg-muted animate-pulse last:mb-0" />
  {/each}
</div>

<!-- Error State -->
<div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)] text-center">
  <div class="w-10 h-10 mx-auto mb-3 rounded-full bg-[var(--destructive)]/10 flex items-center justify-center">
    <span class="text-[var(--destructive)] text-lg font-semibold">!</span>
  </div>
  <h3 class="text-lg font-semibold text-foreground">Something went wrong</h3>
  <p class="text-sm text-muted-foreground mt-1">{errorMessage}</p>
</div>
```

### shadcn-svelte Component Quick Reference

| Component | Key Classes | Notes |
|-----------|------------|-------|
| Button | `min-h-[44px]`, variants: default/secondary/destructive/outline/ghost/link | Sizes: sm/default/lg/icon |
| Dialog | Overlay `z-30`, content `bg-card rounded-2xl p-6 shadow-[var(--shadow-modal)]` | Use Sheet for mobile |
| Badge | `text-xs font-medium` | Variants: default/secondary/destructive/outline |
| Table | `text-sm`, header `text-muted-foreground font-medium pb-3` | Row borders: `border-border/50 last:border-0` |
| Select | `min-h-[44px]` | Trigger inherits input styling |
| Tooltip | `z-50`, `bg-foreground text-background text-xs rounded-md px-2 py-1` | |
| Skeleton | `bg-muted animate-pulse rounded-md` | Vary widths for realism |

### Anti-AI-Slop Rules

No gratuitous gradients. No emoji as icons (use lucide-svelte). No decorative borders. No repeating sections. No `transition: all`. No generic lorem ipsum content.

---

## 5. Page Composition Recipes

### Rhythm Rules

Never repeat same section type consecutively. Alternate tall/compact sections (skyline rule). KPI cards: vary secondary elements (sparkline, badge, trend arrow, progress bar). Progress density: top = dense metrics (48px), bottom = less dense (14px). Min 4 sections, max 7.

### Recipe 1: SaaS Dashboard

```
Header → Hero KPI (wide, 48px metric) → KPI Grid (4-col) → Chart → Activity List → Quick Actions
```

### Recipe 2: E-Commerce Dashboard

```
Header → Hero (revenue + orders + AOV) → KPI Grid (2×2) → Chart → Product Table → Orders List → Footer Stats (3-col)
```

### Recipe 3: Analytics

```
Header + Date Picker → Hero Metric (comparison bar) → KPI Grid (sparklines) → Dual Chart (bar + line) → Breakdown → Data Table
```

### Recipe 4: Fintech / Finance

```
Header + Portfolio Selector → Hero (portfolio value, daily change) → KPI Grid (2×2) → Performance Chart → Holdings Table → Transactions List
```

### Recipe 5: Productivity

```
Header + Project Selector → Hero (project name, completion %) → KPI Grid (2×2) → Task Board (columns) → Activity Timeline → Team Section
```

---

## 6. Layout Rules

### 8px Grid Spacing Scale

All spacing derives from an 8px base grid. Use CSS custom properties (`--space-N`) for consistency.

| Variable | Size | Tailwind | Usage |
|----------|------|----------|-------|
| `--space-1` | 4px | `p-1` | Badge padding, icon gaps |
| `--space-2` | 8px | `p-2`, `gap-2` | Button padding, tight gaps |
| `--space-3` | 12px | `p-3`, `gap-3` | Card internal, list items |
| `--space-4` | 16px | `p-4`, `gap-4`, `mt-4` | Default card padding, icon→heading |
| `--space-5` | 20px | `p-5`, `mt-5` | Card accent→body text |
| `--space-6` | 24px | `p-6`, `gap-6`, `mt-6` | Section container px, heading→subtitle |
| `--space-8` | 32px | `p-8`, `mt-8` | Tablet container px, subtitle→content |
| `--space-10` | 40px | `mt-10`, `px-10` | Desktop container px, body→grid |
| `--space-12` | 48px | `py-12` | Mobile compact section py |
| `--space-16` | 64px | `py-16` | Mobile tall section py, tablet compact py |
| `--space-20` | 80px | `mt-20` | CTA/footer separation |
| `--space-24` | 96px | `py-24` | Tablet+ tall/compact section py |
| `--space-32` | 128px | `py-32` | Desktop tall section py |

**Rules**: Never use arbitrary spacing values — pick from the scale. Mobile-first `min-width` media queries (not `max-width`). Container horizontal padding scales: 24px → 32px → 40px.

### Hero Headline Responsive Pattern

Hero headlines on dark dev tool landing pages must scale across 4 breakpoints:

```svelte
<h1 class="text-4xl sm:text-5xl md:text-6xl lg:text-7xl font-bold tracking-tight">
  {headline}
</h1>
<!-- Subtitle -->
<p class="text-base sm:text-lg text-muted-foreground">
  {subtitle}
</p>
```

| Breakpoint | h1 Size | Rationale |
|------------|---------|-----------|
| Base (<640px) | 32px (text-4xl) | Minimum readable on 320px screens |
| sm (640px) | 48px (text-5xl) | Standard mobile landscape |
| md (768px) | 60px (text-6xl) | Tablet portrait |
| lg (1024px) | 72px (text-7xl) | Desktop — reference sites (Linear 64px, Supabase 72px) |

### Vertical Rhythm (research-backed)

Based on live-computed styles from Linear.app, Supabase.com, Vercel.com (see `references/spacing-research.md`).

| Section type | Mobile | Tablet (md) | Desktop (lg) |
|-------------|--------|-------------|--------------|
| Hero | 80/64 | 96/80 | 128/96 |
| Tall | 64/64 | 96/96 | 128/128 |
| Compact | 48/48 | 64/64 | 64/64 |

**Content gaps**: Badge→heading `mt-8`. Heading→subtitle `mt-6`. Subtitle→terminal `mt-10`. Terminal→CTA `mt-8`. CTA→microtext `mt-6`. Body→feature grid `mt-10`. Steps→CTA `mt-20`. Steps→footer `mt-20`.

**Card internal**: Icon→heading `mt-4`. Heading→accent `mt-2`. Accent→body `mt-2`. Body→body `mt-4` not `mt-3` (8px grid).

### Max widths

**Landing pages**: `max-w-1152px` (72rem) — wider than dashboards. Container: `mx-auto` + responsive px.

**Dashboards**: `max-w-1200px`. Page container: `max-w-[1200px] mx-auto px-6`.

**Grid**: KPI = `grid-cols-2 lg:grid-cols-4 gap-4`. Stats footer = `grid-cols-3 gap-4`. Dashboard = `grid-cols-[280px_1fr] gap-6`.

### z-index

10 (dropdowns), 20 (sticky headers), 30 (modal overlay), 50 (toasts).

---

## 7. Dark Mode

All tokens switch via `.dark` class. No hardcoded hex. Use `oklch` for perceptually uniform transitions.

```css
:root {
  --background: oklch(0.99 0 0);     --foreground: oklch(0.15 0 0);
  --card: oklch(1.0 0 0);            --card-foreground: oklch(0.15 0 0);
  --muted: oklch(0.95 0.01 270);     --muted-foreground: oklch(0.55 0.02 270);
  --border: oklch(0.90 0.01 270);    --ring: oklch(0.55 0.22 270);
  --shadow-card: 0 1px 3px oklch(0.15 0 0 / 0.05);
}
.dark {
  --background: oklch(0.13 0.01 270);   --foreground: oklch(0.92 0.01 270);
  --card: oklch(0.17 0.01 270);          --card-foreground: oklch(0.92 0.01 270);
  --muted: oklch(0.22 0.01 270);         --muted-foreground: oklch(0.65 0.01 270);
  --border: oklch(0.27 0.01 270);        --ring: oklch(0.65 0.22 270);
  --shadow-card: 0 1px 3px oklch(0 0 0 / 0.3);
}
```

**Rules**: Dark backgrounds 0.13–0.17 lightness (no pure black). Dark foregrounds 0.85–0.92 (no pure white — eye strain). Increase shadow opacity to 0.2–0.3 on dark. Reduce saturation by 0.03–0.05 chroma. Include `@media (prefers-color-scheme: dark)` as system fallback. Transition on `<html>`: `background-color 200ms ease, color 200ms ease, border-color 200ms ease`.

---

## Landing Page Recipe

**Always start with a sticky header nav** (not optional):
- Logo (left), nav links (center), CTA button (right)
- Height 56px, `backdrop-blur-md`, `border-bottom`, z-index 50
- Background: `oklch(0.13 0.01 270 / 0.85)` for dark, `oklch(0.99 0 0 / 0.85)` for light
- Hero section: `min-height: calc(100vh - 3.5rem)` to account for header

```
Header (sticky) → S1–S7 sections → Footer
```

Section layout:
```
S1 (TALL): Hero — gradient text, install terminal, CTAs
S2 (COMPACT): KPI Stats — 3 glass cards
S3 (TALL): Live Demo — terminal typing animation
S4 (COMPACT): How It Works — 3 horizontal steps + connecting lines
S5 (TALL): Features — 2x3 glass-card grid
S6 (COMPACT): Comparison Table — our column highlighted
S7 (TALL): Quick Start timeline + CTA + Footer
```

### Scroll-Reveal Pattern (Svelte 5)

```svelte
<script lang="ts">
  onMount(() => {
    const obs = new IntersectionObserver(
      (entries) => {
        entries.forEach(e => {
          if (e.isIntersecting) { e.target.classList.add('revealed'); obs.unobserve(e.target); }
        });
      },
      { threshold: 0.1 }
    );
    document.querySelectorAll('.scroll-reveal').forEach(el => obs.observe(el));
  });
</script>
<!-- CSS: .scroll-reveal { opacity:0; transform:translateY(12px); }
     .scroll-reveal.revealed { opacity:1; transform:translateY(0);
       transition: opacity 0.5s ease-out, transform 0.5s ease-out; } -->
```

Stagger: `[style="transition-delay: 100ms"]`, `[style="transition-delay: 200ms"]`, etc.

### Typing Terminal Pattern

Lines reveal one-by-one via `onMount` + `setInterval` (200ms per line). Use color-coded prefixes:
- ✓ / success → `var(--success)`
- ⚠ / warning → `var(--warning)`
- 🔴 / error → `var(--destructive)`
- dim → `var(--muted-foreground)`
Blinking cursor at end of last line via CSS `@keyframes blink { 50% { opacity:0 } }`.

### Dark-Only Site oklch Tokens

For CLI tools / dev products that are dark-only (no light mode toggle):

```css
:root {
  --background: oklch(0.13 0.01 270);    /* NOT pure black */
  --foreground: oklch(0.92 0.01 270);    /* NOT pure white */
  --card: oklch(0.17 0.01 270);
  --muted: oklch(0.22 0.01 270);
  --muted-foreground: oklch(0.65 0.01 270);
  --border: oklch(0.27 0.01 270);
  --accent: oklch(0.65 0.22 270);
  --success: oklch(0.72 0.19 145);
  --warning: oklch(0.78 0.15 85);
  --destructive: oklch(0.55 0.22 25);
  --shadow-card: 0 1px 3px oklch(0 0 0 / 0.3);    /* higher opacity on dark */
  --shadow-card-hover: 0 4px 12px oklch(0 0 0 / 0.4);
}
```

Key differences from two-mode sites:
- Shadows need 0.2–0.4 opacity (not 0.05–0.08) because dark-on-dark shadows are invisible
- Foreground at 0.92 not 0.98 — pure white causes eye strain on near-black
- Background at 0.13 — below 0.10 looks indistinguishable from #000 on most monitors

## Anti-Patterns

| Forbidden | Fix |
|-----------|-----|
| Bare content without cards | Wrap in `bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]` |
| Pure black (`#000`, `text-black`) | Use `text-foreground` (oklch 0.13–0.15) |
| Hardcoded hex colors | Use CSS variable tokens |
| Identical KPI cards | Vary secondary: sparkline, badge, trend, progress |
| Consecutive same sections | Alternate tall/compact per skyline rule |
| Shadow > 8% opacity (light) / > 40% (dark) | Adjust per theme |
| `transition: all` | Specific properties only (e.g. `transition: opacity 0.3s ease-out, transform 0.3s ease-out`) |
| `scale(0)` entrances | Use `translateY(8px) opacity:0` → normal |
| `ease-in` on UI | Use `ease-out` (entrance) or `ease-in-out` (exit) |
| Decorative gradients | Solid colors unless brand-directed |
| Emoji as icons | lucide-svelte or SVG |
| Arbitrary font sizes | Scale values only |
| **Inline styles for sizing/spacing/color** | **Tailwind classes only** — inline styles break responsive because `@media` can't override them. Exception: `transition-delay`, dynamic Svelte bindings, complex gradients. See `references/inline-style-elimination.md` for conversion patterns and docs page `.docs-content` CSS class pattern. |
| >7 or <4 sections per page | Consolidate or expand |
| Linear section heights | Alternate tall/compact (skyline) |
| Code rain / matrix effects | Looks messy in CSS. Use subtle radial gradient glow instead |
| Delivering design without visual QA | ALWAYS screenshot + vision_analyze before claiming done |
| Delegating design without loading design-engineering skill first | Load design-engineering + claude-design before ANY visual task |
| Landing page without sticky header/nav | ALWAYS include a sticky header with logo, nav links, and CTA. Height ~56px, backdrop-blur, z-50. Hero section uses `calc(100vh - 3.5rem)` instead of `100vh`. |

## Delegating Design to Subagents — Critical Pitfalls

When delegating website/landing page design to subagents, the prompt MUST include:

1. **Full design tokens** — paste the complete oklch CSS variable values inline (not just "use design system"). Subagents cannot load skills.
2. **Spacing rules explicitly** — `gap-6` between sections, `p-6` inside cards, `mt-4` for subtitles, `mb-4` between card header/body. Subagents consistently underestimate spacing.
3. **Typography scale table** — paste the full 14-step scale. Subagents use arbitrary sizes without it.
4. **Anti-pattern table** — paste the full anti-pattern list. Subagents will use emoji, `transition:all`, and `scale(0)` without explicit prohibition.
5. **Section structure** — list all sections with tall/compact labels and content requirements.
6. **Color rules** — "no pure black/white, all CSS variables, accent max 5 places per page"
7. **Header requirement** — "must include sticky header nav with logo, links, CTA"
8. **QA instruction** — "build must succeed, fix ALL errors until clean"

**Why this matters**: In the cora-cli website project, v1 and v2 subagent outputs were rated 2.5/10 because spacing was inconsistent, typography was arbitrary, and anti-patterns were present. Only after providing the FULL design system inline did v3 reach 7+/10.

### External Data-Driven Lookup

When you need product-type-specific design recommendations (which style, colors, typography for "fintech", "healthcare app", "creative agency", etc.), the **ui-ux-pro-max-skill** repo provides a searchable CSV database with 162 reasoning rules. See [`references/external-design-databases.md`](references/external-design-databases.md) for usage instructions. Key strengths: BM25 search with auto-domain detection, design dials (variance/motion/density 1–10), and per-product-type anti-patterns. Call via `terminal()` — do NOT install as a Hermes skill (too large, Claude Code–specific format).

**Inline styles rule**: When user says "tailwind standar kan?", ALL inline `style` attributes for sizing/spacing/color must become Tailwind responsive classes. This is non-negotiable — inline styles are the #1 cause of broken mobile layouts. See `sveltekit-playwright-screenshots` skill for conversion table.

**Content accuracy pitfall**: Subagents hallucinate feature docs that don't apply to the product. Example: subagent created a "Self-Hosted" docs page for a CLI tool that runs locally by default — the concept of "self-hosting" makes no sense for a tool that is inherently self-hosted. Always verify each docs page against the actual product capabilities before committing. If the tool has no server component, pages about "deploying", "self-hosting setup", or "server configuration" are likely wrong.

**Cross-project design system mismatch pitfall**: When migrating a project's website to match a "source of truth" design system (e.g., cora-cli matching uteke's design), copying **layout structure alone is NOT enough**. The CSS architecture, class naming, and variable tokens must also match. Symptoms: 3.5x larger CSS file (699 vs 196 lines), custom classes that don't exist in the source DS (e.g., `glass-card`, `accent-badge`, `terminal-header`/`terminal-body` vs `terminal-block`, `btn-primary` vs `cta-primary`). Fix: either (a) rewrite using the source DS as template, or (b) create explicit CSS class aliases. The recommended approach for our ecosystem is to use uteke's `app.css` as the base and only swap brand color (purple accent instead of amber).

---

## 9. Svelte 5 Component Template

```svelte
<script lang="ts">
  /** ComponentName — Brief description
   *  @slot default - Main content
   *  @slot action  - Top-right action area */

  interface Props {
    title?: string;
    description?: string;
    class?: string;
    children?: import('svelte').Snippet;
    action?: import('svelte').Snippet;
  }

  let { title, description, class: className = '', children, action }: Props = $props();
</script>

<div data-slot="component-name"
  class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)] transition-shadow hover:shadow-[var(--shadow-card-hover)] {className}">
  {#if title || action}
    <header class="flex items-start justify-between mb-4">
      <div>
        {#if title}<h3 class="text-xl font-semibold text-foreground">{title}</h3>{/if}
        {#if description}<p class="text-sm text-muted-foreground mt-1">{description}</p>{/if}
      </div>
      {#if action}<div class="flex-shrink-0 ml-4">{@render action()}</div>{/if}
    </header>
  {/if}
  {@render children?.()}
</div>
```

**Svelte 5 pattern reference**: Props → `let { x }: Props = $props()`. State → `let x = $state(0)`. Derived → `let x = $derived(...)`. Two-way bind → `x = $bindable('')`. Slots → `{@render children?.()}`. Events → `onclick={handler}` (not `on:click`).

---

## 10. SvelteKit Dashboard Page Template

```svelte
<script lang="ts">
  import { Button } from '$lib/components/ui/button/index.js';
  import { Badge } from '$lib/components/ui/badge/index.js';

  const revenue = { value: '$48,250', change: 12.5 };
  const orders  = { value: '1,284',  change: 8.2 };
  const customers = { value: '3,847', change: -2.1 };
  const conversion = { value: '4.2%', change: 0.8 };

  const recentOrders = [
    { id: '#1024', customer: 'Alex Johnson', amount: '$320', status: 'completed' },
    { id: '#1023', customer: 'Sarah Chen',  amount: '$150', status: 'pending' },
    { id: '#1022', customer: 'Mike Davis',   amount: '$475', status: 'completed' },
    { id: '#1021', customer: 'Emily Wilson',  amount: '$89',  status: 'failed' },
  ];

  function statusVariant(s: string) {
    return s === 'completed' ? 'default' : s === 'pending' ? 'secondary' : 'destructive';
  }
</script>

<svelte:head><title>Dashboard</title></svelte:head>

<main class="min-h-screen bg-background">
  <!-- Header -->
  <header class="border-b border-border bg-background/95 backdrop-blur-sm sticky top-0 z-20">
    <div class="max-w-[1200px] mx-auto px-6 h-16 flex items-center justify-between">
      <h1 class="text-xl font-semibold text-foreground">Dashboard</h1>
      <div class="flex items-center gap-3">
        <Button variant="outline" size="sm" class="min-h-[44px]">Export</Button>
        <div class="w-9 h-9 rounded-full bg-primary/10 flex items-center justify-center">
          <span class="text-sm font-semibold text-primary">A</span>
        </div>
      </div>
    </div>
  </header>

  <div class="max-w-[1200px] mx-auto px-6 py-6 space-y-6">

    <!-- S1: Hero KPI -->
    <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
      <div class="flex flex-col sm:flex-row sm:items-end sm:justify-between gap-4">
        <div>
          <p class="text-sm font-medium text-muted-foreground">Total Revenue</p>
          <p class="text-5xl font-bold text-foreground tracking-tight mt-1">{revenue.value}</p>
          <span class="text-sm font-medium text-[var(--success)] mt-2 inline-block">+{revenue.change}% vs last month</span>
        </div>
        <Button class="min-h-[44px]">View Report</Button>
      </div>
    </div>

    <!-- S2: KPI Grid -->
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
      {#each [revenue, orders, customers, conversion] as item}
        <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
          <span class="text-sm font-medium text-muted-foreground">Metric</span>
          <div class="text-4xl font-bold text-foreground tracking-tight mt-2">{item.value}</div>
          <span class="text-sm font-medium text-[var(--success)] mt-1 inline-block">+{item.change}%</span>
        </div>
      {/each}
    </div>

    <!-- S3: Chart -->
    <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
      <h3 class="text-xl font-semibold text-foreground mb-4">Revenue Overview</h3>
      <div class="h-[300px] flex items-center justify-center text-muted-foreground text-sm">
        Chart component
      </div>
    </div>

    <!-- S4: Table -->
    <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
      <h3 class="text-xl font-semibold text-foreground mb-4">Recent Orders</h3>
      <table class="w-full">
        <thead>
          <tr class="border-b border-border">
            <th class="text-left text-sm font-medium text-muted-foreground pb-3">Order</th>
            <th class="text-left text-sm font-medium text-muted-foreground pb-3">Customer</th>
            <th class="text-left text-sm font-medium text-muted-foreground pb-3">Amount</th>
            <th class="text-left text-sm font-medium text-muted-foreground pb-3">Status</th>
          </tr>
        </thead>
        <tbody>
          {#each recentOrders as order}
            <tr class="border-b border-border/50 last:border-0">
              <td class="py-3 text-sm text-foreground font-medium">{order.id}</td>
              <td class="py-3 text-sm text-foreground">{order.customer}</td>
              <td class="py-3 text-sm text-foreground">{order.amount}</td>
              <td class="py-3"><Badge variant={statusVariant(order.status)}>{order.status}</Badge></td>
            </tr>
          {/each}
        </tbody>
      </table>
    </div>

    <!-- S5: Footer Stats -->
    <div class="grid grid-cols-3 gap-4">
      <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
        <p class="text-sm text-muted-foreground">Avg. Order Value</p>
        <p class="text-2xl font-bold text-foreground mt-1">$142.30</p>
      </div>
      <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
        <p class="text-sm text-muted-foreground">Return Rate</p>
        <p class="text-2xl font-bold text-foreground mt-1">2.4%</p>
      </div>
      <div class="bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]">
        <p class="text-sm text-muted-foreground">Active Users</p>
        <p class="text-2xl font-bold text-foreground mt-1">891</p>
      </div>
    </div>

  </div>
</main>
```

---

## Delivery Checklist

- [ ] All content in cards (`bg-card rounded-2xl p-6 shadow-[var(--shadow-card)]`)
- [ ] Brand/accent ≤ 5 places per page
- [ ] No pure black — min `oklch(0.15 0 0)`
- [ ] `gap-6` between sections, consistent spacing
- [ ] No consecutive same section types
- [ ] Shadows ≤ 8% opacity
- [ ] Touch targets ≥ 44×44px
- [ ] Semantic tokens only — no hardcoded hex
- [ ] Font sizes from scale only
- [ ] Svelte 5 runes (`$props`, `$state`, `$derived`)
- [ ] Dark mode compatible (CSS variables)
- [ ] 4–7 sections per page
- [ ] Varied KPI cards, no identical clones
- [ ] No AI-slop (no emoji icons, no gratuitous gradients, no `transition: all`)
- [ ] No inline styles for font-size/font-weight/color/padding/margin — Tailwind classes only (see `references/inline-style-elimination.md` for conversion patterns)
- [ ] Responsive classes present (sm:, md:, lg:) — zero = broken mobile layout
- [ ] All spacing from 8px grid scale — no arbitrary values
- [ ] Vertical rhythm uses research-backed section padding (see references/spacing-research.md)
- [ ] Polish review pass (load `make-interfaces-feel-better` for micro-detail audit: concentric radius, tabular-nums, scale-on-press, motion restraint, etc.)
- [ ] If spacing "feels wrong", measure reference sites via browser console BEFORE guessing

## Spacing Research Methodology

When spacing "feels off" (user complaint or visual QA below 7/10), **measure real sites first**:

1. Navigate to 3+ reference sites via `browser_navigate`
2. Extract computed styles via `browser_console`:
   ```js
   // Find elements with meaningful padding
   const all = document.querySelectorAll('*');
   let count = 0;
   for (const el of all) {
     if (count >= 25) break;
     const s = getComputedStyle(el);
     const pt = parseFloat(s.paddingTop);
     const pb = parseFloat(s.paddingBottom);
     const mw = s.maxWidth;
     if ((pt >= 32 || pb >= 32) && mw !== 'none') {
       console.log(el.tagName, (el.className||'').toString().slice(0,50), {pt, pb, pl: s.paddingLeft, pr: s.paddingRight, maxW: mw, gap: s.gap});
       count++;
     }
   }
   // Also get h1/h2 sizing
   document.querySelectorAll('h1,h2').forEach((el,i) => {
     const s = getComputedStyle(el);
     console.log(`h${el.tagName[1]}_${i}`, {size: s.fontSize, lh: s.lineHeight, mb: s.marginBottom});
   });
   ```
3. Compile findings into a spacing scale table
4. Apply to project via Tailwind responsive classes

Good reference sites for dev tools: linear.app, vercel.com, supabase.com, raycast.com.

## Website QA Checklist

After any design iteration, run the 10-point design verification checklist: `references/website-qa-checklist.md`. Covers inline styles, 8px grid, section rhythm, container width, typography scale, color system, touch targets, responsive breakpoints, horizontal overflow, and docs pages.
