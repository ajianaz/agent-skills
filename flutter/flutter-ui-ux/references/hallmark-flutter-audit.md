# Hallmark Audit - Flutter Mobile Adaptation

When running hallmark audit on a Flutter/Dart codebase (not web), most anti-patterns need Flutter-equivalent mapping. Many web-specific tells (hero gradient, AI nav/footer, 3-column feature grid) don't apply directly to native mobile.

## Pre-flight for Flutter

Read these files first, in order:
1. `pubspec.yaml` - check for custom font deps (`google_fonts`, `google_fonts_flutter`, custom `.ttf`/`.otf` assets)
2. Theme file (usually `lib/src/theme/`) - color palette, typography, dark mode
3. Design system package (if modular) - reusable widgets, token system
4. Key pages - dashboard/home, onboarding, one module page, one detail page

## Flutter-Equivalent Anti-Patterns

### Critical (ships as AI-slop)

| Web Tell | Flutter Equivalent | Code Signal |
|----------|--------------------|-------------|
| **Inter-everywhere** | No custom font; system default (Roboto/SF Pro) | No `google_fonts` dep, no `fontFamily` in `TextTheme`, system default only |
| **Material default palette** | `Colors.green`, `Colors.blue`, `0xFF4CAF50`, `0xFF1976D2` as primary/secondary | Hardcoded Material hex constants in color file, especially Green 500 / Blue 700 |
| **Icon-tile feature card** | Every grid tile: `Container(color: X.withOpacity(0.08))` + circle icon + label. Identical structure, only icon/color differs | `_GridTile` widgets with same `BoxDecoration` pattern, `withValues(alpha: 0.08/0.15)` everywhere |
| **Generic emoji as icon** | Emoji in headings, onboarding, paywall dialogs | `Text('Tips Cepat ...')`, `Text('... Fitur Pro')`, emoji in `AppBar` titles |
| **Pure black/white surfaces** | `Color(0xFFFFFFFF)` surface, `Color(0xFF000000)` background - no tinting | Untinted pure white/black in dark theme `ThemeData` |
| **Default-attractor sameness** | Every module page: `Scaffold(title) -> AppBar + actions -> BlocConsumer -> ListView.builder -> FAB` | Identical page skeleton across all module pages, no "signature moment" per module |

### Major (looks AI-generated)

| Web Tell | Flutter Equivalent | Code Signal |
|----------|--------------------|-------------|
| **Centred everything** | Logo centered, text centered, input centered, button centered - usually in onboarding | `TextAlign.center` on heading, subtext, input, button in same screen. `CrossAxisAlignment.center` + `MainAxisAlignment.center` for full screen |
| **Mismatched icon colors** | 7+ different icon colors on one screen (rainbow dashboard) | Each module tile has unique `color:` - green, blue, orange, teal, purple, cyan, etc. in single grid |
| **Token improvisation (dark mode)** | Dark theme has inline `Color(0xFF121212)` that doesn't match the adaptive color system | Two sources of truth for dark mode: adaptive color class AND hardcoded `Color()` in `ThemeData.dark` |
| **One-font page** | No `google_fonts` dependency, no custom `TextTheme` with named fonts | `pubspec.yaml` missing font deps, `ThemeData` using default `TextTheme` |
| **Identical page structure** | All list pages look the same - search bar + list + FAB. No visual differentiation between modules | `StockListPage`, `TransactionListPage`, `WalletListPage` all follow identical `Scaffold -> Search -> ListView -> FAB` pattern |

### Minor (small taste issues)

| Web Tell | Flutter Equivalent | Code Signal |
|----------|--------------------|-------------|
| **Every section padded the same** | All `SizedBox(height: 16/24)` identical across sections | No spacing variation - tight areas and spacious areas get same `padding` |
| **No tabular-nums for financial** | Money amounts shift when values change | No `fontFeatures: [FontFeature.tabularFigures()]` on monetary `Text` widgets in POS/finance app |
| **Border radius inconsistency** | 10px inputs, 12px cards, 16px onboarding cards, 20px bottom sheets - no scale | Multiple hardcoded `BorderRadius.circular(N)` values without a radius token system |
| **Inline TextField bypassing design system** | Direct `TextField` with inline `InputDecoration` instead of app's custom styled input component | `TextField(decoration: InputDecoration(...))` in bottom sheets or forms instead of the app's styled input component |
| **CSV typo in export** | Typos in generated/exported text | Typo in CSV header strings |

## Patterns That Don't Apply to Flutter

These web-specific Hallmark anti-patterns have no Flutter equivalent - skip them:

- **The AI nav** - Flutter uses `NavigationBar` / `BottomNavigationBar`, not custom HTML nav bars. Material 3 NavigationBar is fine.
- **The AI footer** - Mobile apps don't have footers. Skip.
- **Full-viewport centred hero** - Mobile screens are inherently full-viewport. Skip unless the onboarding literally does `SizedBox(height: MediaQuery.of(context).size.height)` with centered content.
- **Purple gradient hero** - Rare in Flutter apps; Material 3 discourages gradient backgrounds.
- **3-column feature grid** - On mobile, grids are 2-3 columns by necessity. Flag only if desktop/tablet layout also uses identical 3-col without variation.
- **Hover-only affordances** - Flutter is touch-first. Skip.
- **`transition-all`** - Flutter's implicit animations are property-specific by default. Skip.
- **`hover:scale-105`** - No hover on mobile. Skip.
- **Re-drawn UI chrome** - No fake browser bars in native apps. Skip.
- **Lazy-loaded LCP** - Flutter's asset system doesn't have this pattern. Skip.

## Flutter-Specific Bonus Checks

Not from Hallmark, but caught during Flutter audit:

1. **No `const` on `Icon`/`SizedBox`/`EdgeInsets`** - Flutter performance. `const Icon(Icons.home)` vs `Icon(Icons.home)`.
2. **`CircularProgressIndicator` without `strokeWidth` customization** - looks default/template. Custom stroke width = design intent.
3. **Mixed notification systems** - `ScaffoldMessenger.of(context).showSnackBar` mixed with custom `XxxSnackBar.show` in same app.
4. **`double.infinity` width with `color:` background** - full-width colored header strips. Common AI pattern for "summary banners". Consider `Card` or themed container.
5. **FAB stacking** - Multiple FABs (`FloatingActionButton` + `FloatingActionButton.small`) without visual hierarchy differentiation beyond size.

## Audit Output Format

Same as Hallmark audit verb:
```
[severity] Tell name - file:line
  why it's a tell (one line)
  -> fix (one line)
```

End with:
```
Summary - N critical, M major, K minor
Verdict - [ships as slop | reads as AI-generated | close, fix the minors]
```

Include a **prioritized fix list** ordered by impact x effort.

## Audit-to-GitHub-Issues Workflow

After producing findings, convert to actionable GitHub Issues.

### Issue Body Template

Each issue must contain these sections:

1. **Problem** - What is wrong and which hallmark anti-pattern it maps to. Be specific about why this matters for the target audience.
2. **Files** - Exact file paths with approximate line numbers. Quote the problematic code.
3. **Proposed Solution / Options** - Strategy options with trade-offs. NOT just "fix this". Give 2-3 approaches when possible, with a recommendation and why.
4. **Acceptance Criteria** - Verifiable checklist. The implementer must be able to check these off.
5. **Testing** - Concrete steps: which screens to open, what to verify, light/dark mode.
6. **Dependency** - Other issues that must complete first (if any). Use "Blocked by: #NNN".

### Epic + Child Pattern

1. Create EPIC issue first with:
   - Overview of all findings
   - Table: issue number, title, severity, effort, status
   - Dependency graph (ASCII or text)
   - Recommended execution order (trivial first, foundational second, dependent last)
2. Create child issues. Tag each with `ui-ux` + module label (e.g. `module:ui`, `module:dompet`) + priority label.
3. Assign all issues to the user.

### Execution Order Heuristic

- Ship trivial fixes immediately (typos, emoji removal)
- Foundational changes next (brand color, font)
- Dependent changes after their blockers
- Independent changes can parallel

## Monorepo Audit Notes

For Melos monorepos (like usago-mobile), read files from the design system package first (`usago_ui`), then sample pages from each feature package. The design system package IS the audit target for most anti-patterns - individual packages just reveal whether they follow or bypass the design system.