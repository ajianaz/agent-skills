# Auditing a Real Codebase (not a single HTML file)

The audit verb reference covers output format and grading rules. This file covers the **workflow** for auditing a real multi-page project (SvelteKit, Next.js, etc.) where the design isn't one artifact but spread across routes, components, layouts, and CSS tokens.

## Pre-flight

1. **Locate the repo** — `find` or `search_files` for project root.
2. **Detect framework** — check for `pubspec.yaml` (Flutter), `package.json` (SvelteKit/Next), `Cargo.toml` (Rust). **Flutter/Dart repos: use the Flutter adaptation below** — do NOT stop or try to read a nonexistent `flutter-ui-ux` skill.
3. **Map the file structure** — identify all route pages (`+page.svelte`), layouts (`+layout.svelte`), shared components (Header, Footer, Nav), and the CSS entry point (`app.css`, `globals.css`).
4. **Read CSS tokens first** — the `@theme` / `:root` / CSS custom properties block reveals the color system, font stack, and whether tokens are actually used inline. This is gate G48 (mid-render token improvisation).
5. **Check for shared design token packages** — many projects consume a shared theme package (e.g. `@codecora/theme`, `@company/design-tokens`). If `package.json` has a `github:` or `npm:` dependency on a theme package, **clone or read that repo** before grading. Compare:
   - Does `app.css` import the shared `tokens.css`?
   - Does `app.css` redefine colors locally (hex/oklch) instead of mapping from `--shared-*` variables?
   - Are fonts declared in the shared tokens but never loaded in `app.html`?
   - Are brand gradients hardcoded (`from-mauve to-pink`) instead of using `var(--brand-gradient)`?
   
   Token drift between shared package and local CSS is a **critical finding** — it means the project's colors can't be updated from the single source of truth. This check often reveals that a "design system" exists on paper but isn't actually consumed.
6. **Read `app.html`** — theme-color, favicon strategy, PWA manifest, font loading. Quick health check, not slop-audit.

## Flutter / Dart Adaptation

Many hallmark anti-patterns translate directly from web to Flutter. Use this mapping table when auditing a Flutter project.

### Pre-flight (Flutter)

1. **Read `pubspec.yaml`** — detect dependencies (google_fonts? custom font files?), Flutter version, Material 3 usage.
2. **Read the design system package** — in a monorepo, find the UI package (e.g. `packages/<app>_ui/lib/src/theme/`). Read:
   - Color constants file (hex palette)
   - Theme file (ThemeData, light/dark)
   - Typography file (TextTheme)
   - Key components (scaffold, button, card, text field)
3. **Read `AGENT.md` / `AGENTS.md`** if present — contains project conventions and architectural rules.
4. **Read the "face" pages first** — onboarding, dashboard, and the primary action page (POS/kasir for a cashier app, etc.)

### Anti-Pattern Translation (Web → Flutter)

| Web Tell | Flutter Equivalent | Code Signal |
|----------|-------------------|-------------|
| Material default palette | `Color(0xFF4CAF50)`, `Color(0xFF1976D2)` as brand colors | `usago_colors.dart` or similar |
| One-font page | System default font (no `google_fonts` or custom font in `pubspec.yaml`) | `pubspec.yaml` + typography file |
| Emoji as icon | Emoji in `Text()` widgets used as primary visual | Onboarding, headings, dialog titles |
| Icon-tile feature card | Every grid tile: `Container(tinted bg) → Container(circle bg) → Icon → Text` with identical structure | Dashboard/module grid |
| Centred everything | `CrossAxisAlignment.center` + `MainAxisAlignment.center` on every Column, no left-aligned text | Onboarding, landing pages |
| Rainbow dashboard | 7+ different `Color` values across grid tiles | `_moduleGrid` or similar |
| Mid-render token improv | Hardcoded `Color(0xFF...)` in widget files while design system constants exist | Any page/component `.dart` file |
| Same padding everywhere | Identical `EdgeInsets.all(16)` or `SizedBox(height: 16)` on every section | Page body widgets |
| Re-drawn UI chrome | Fake phone frames, mock status bars | Less common in Flutter, but watch for `Container` decorations mimicking device frames |
| Universal hover:scale | Not applicable (mobile has no hover) | — |
| Italic headers | `fontStyle: FontStyle.italic` on heading TextStyle | Typography file or inline styles |
| transition-all | `AnimatedContainer`/`AnimatedOpacity` with no duration/easing specified | Widget trees |
| Tabular nums missing | Monetary text without `FontFeature.tabularFigures()` — digits "dance" when values change | Typography file, money formatter widgets |
| Inconsistent border-radius | Multiple hardcoded `BorderRadius.circular(X)` values (10, 12, 16, 20) without a scale | Theme file, component files |

### What Does NOT Apply to Mobile

- **AI Nav / AI Footer**: Mobile apps use `BottomNavigationBar`, not nav+footer. Bottom nav is a platform convention, not a slop tell.
- **Universal hover:scale-105**: No hover on mobile.
- **Web responsiveness gates (320/375/414/768)**: Flutter handles this via `MediaQuery`; check for `LayoutBuilder` responsiveness instead.
- **CSS token system**: Flutter uses `ThemeData` + `ColorScheme` + const classes. The equivalent of "mid-render token improvisation" is hardcoded `Color()` in widget files.
- **3-column feature grid**: On mobile, grids are 2-4 columns at most. The tell is "identical card structure" not "3 columns specifically."

### Flutter-Specific Checks

- **Material 3 `colorSchemeSeed`**: If used, it auto-generates surface tones — verify the seed color isn't `Colors.green` (Material default).
- **Dark mode**: Check if `ThemeData.dark()` uses hardcoded colors or routes through an adaptive color class. Two sources of truth for the same color = token improvisation.
- **`const` constructors**: Flutter's `const` keyword prevents dynamic theming. If a widget is `const` but uses colors, it can't adapt to dark mode. This is a Flutter-specific constraint web doesn't have.
- **Monorepo module colors**: In a Melos/Flutter monorepo, each module package may define its own color in a `Module` class. These should reference the design system's color constants, not inline hex — but if the module package doesn't depend on the UI package, hex is unavoidable. Use the same hex value as the design system constant.

## Scan Order (per page)

For each route page, read in this order:
1. **Page component** (`+page.svelte`) — hero structure, grid layout, section rhythm, CTA pattern, typography choices.
2. **Layout wrapper** (`+layout.svelte`) — nav structure, footer, overall page chrome.
3. **Reused components** (Header, Footer, Card, etc.) — these are audited once but affect every page.

## Anti-Pattern Quick-Reference for Code Audit

| Tell | Code Signal | File(s) |
|------|-------------|---------|
| AI Nav | `sticky top-0`, wordmark left, links center-right, CTA right, backdrop-blur, border-bottom | Header / Nav component |
| AI Footer | `border-t`, `text-center`, copyright-only, muted color | Footer component |
| Centred everything | `text-center` on hero, sections, headings, CTA — no `text-left` anywhere | All page components |
| 3-column grid | `grid-cols-3` with equal card structure | Homepage, listing pages |
| Emoji as icon | Emoji rendered as primary visual in cards/UI (not inside game content) | Card components |
| One-font page | Single `font-family` in CSS tokens, no display font | `app.css` tokens |
| Universal hover:scale-105 | `hover:scale-105` on every clickable element | All interactive components |
| transition-all / unspecific | `transition-colors` without duration/easing | Buttons, links |
| Same padding everywhere | `py-XX px-4` formula repeated identically across sections | Page components |
| Icon-tile card | Card = icon top + heading + body, 3 equal columns | Feature/value sections |
| Mismatched icons | Mix of emoji, unicode symbols, fullwidth chars, CSS-drawn marks | Whole codebase |

## Genre-Aware Considerations

Some patterns that are slop on a SaaS landing page are **appropriate** on other genres:
- **Edtech / kids**: Rounded corners, centered content, playful fonts, emoji *in game content* are audience-appropriate. But emoji as the *only* visual system in the UI shell is still a tell.
- **Playful genre**: Centred layout is more acceptable but should still have at least one asymmetric element to avoid looking templated.
- **The AI Nav and AI Footer** are tells regardless of genre — a kids' game site can still have a distinctive nav.

## Slop-Test Gate Mapping for Multi-File Projects

When a gate references "the page", check across all pages:
- **G1 (purple gradient hero)**: Check every hero section across routes.
- **G9 (default-attractor sameness)**: Compare homepage grid vs games page grid vs about page — if they share identical card/section structure, flag it.
- **G30 (emoji as icon)**: Scan *all* card/icon usage across components, not just one page.
- **G49 (wrap-to-two-lines)**: Especially risky with i18n strings — check longest locale strings.

## Live Site Verification (optional but recommended)

If the project is deployed, browse the live site to verify what the code actually renders. Code audit alone misses runtime issues (font loading, emoji rendering differences, responsive breakpoints). Use `browser_navigate` + `browser_vision` or `browser_snapshot` for visual confirmation.

**Pitfall:** `browser_vision` / `vision_analyze` may fail if the vision model is unavailable. Fall back to code-level audit only — it's more thorough anyway for multi-page apps.

## Pitfall: shadcn / component-library dashboards are not landing pages

**Problem.** Many SvelteKit/Next apps have a marketing landing page (`+page.svelte`) AND a dashboard behind auth (`(app)/+layout.svelte` + route pages). The dashboard uses shadcn/ui, Radix, or similar component libraries. These library-backed dashboard pages are **genre-appropriate** — a sidebar layout with form cards, data tables, and badge status indicators is the correct pattern for a SaaS dashboard. Flagging them for "AI tells" produces noise and wastes the user's time.

**Rule.** Audit the landing/marketing pages with full Hallmark rigour. For dashboard/app pages behind auth:
- **Skip** these tells entirely: AI Nav (shadcn Sidebar IS the genre), AI Footer (dashboards don't have marketing footers), 3-column feature grid (data tables and card grids are functional, not decorative), centred-everything (form layouts are correctly left-aligned by the component library).
- **Still flag**: transition-all, hover:scale on interactive elements, invented metrics, tabular-nums on number columns, token improvisation (inline colours outside the theme system).
- **State explicitly** in the output: "Dashboard pages are clean — standard shadcn layout, no slop patterns" so the user knows you didn't skip them by accident.

**Scan order adjustment.** Read the landing page first (highest slop risk), then the app layout shell, then spot-check 1–2 dashboard pages. Don't read every dashboard page unless the user asks.

## Output Format

Follow the audit verb format exactly:
```
[severity] Tell name — file:line
  why it's a tell (one line)
  → fix (one line)
```

End with:
```
Summary — N critical · M major · K minor
Verdict — [ships as slop | reads as AI-generated | close, fix the minors]
```

Include a **prioritized fix list** ordered by impact × effort, since the user will want actionable next steps.

## Workflow: Audit → Issues → Implement

**Pitfall:** After producing the audit, do NOT hand off implementation to a different role/person unless the user explicitly says so. The user who asked for the audit typically wants the fixes done, not just listed. Default flow:

1. Produce audit findings (ranked punch list)
2. Create GitHub Issues with proper detail (problem, files, proposed solution, acceptance criteria, testing steps, dependencies)
3. **Implement the fixes** — commit, push, PR
4. Close resolved issues

Only stop at step 2 if the user explicitly says "just the issues" or "I'll implement this myself."

### Issue creation patterns

When creating GitHub issues from audit findings:

- **Create labels first** if the repo doesn't have design/UI labels. Use `gh label create` with Catppuccin-hex colors for visual consistency (e.g. `area:design-system` #8957E5, `area:ui-ux` #F5C2E7, `priority:high` #F38BA8).
- **Split design token standardization from UI/UX fixes** into separate issues. Token standardization (mapping local CSS vars to shared `--cc-*` tokens, loading fonts, using `var(--brand-gradient)`) is a prerequisite for color-related UI fixes — doing them in the right order avoids rework.
- **Cross-reference dependencies** in issue bodies: "Dependency: Should be done after or alongside #N (design token standardization) to avoid rework on color values."
- **Include acceptance criteria** with checkboxes — `pnpm check` passes, `pnpm build` succeeds, visual regression verified.
- **Scope explicitly** — state which pages are in scope (landing) vs out of scope (dashboard, which is clean).
