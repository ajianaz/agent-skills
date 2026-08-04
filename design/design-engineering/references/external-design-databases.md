# External Design Databases & Reference Systems

Curated inventory of external, data-driven design reference systems that complement this skill's opinion-driven approach. These provide searchable lookup tables for product-type recommendations, color palettes, font pairings, UX guidelines, and framework-specific patterns.

---

## UI/UX Pro Max Skill (Claude Code)

**Repo:** https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
**Size:** ~2.5MB, 300+ files, pure-Python core (zero pip deps)
**Architecture:** CSV-based BM25 search engine + design system generator

### Key Data Assets

| CSV | Rows | What it covers |
|-----|------|----------------|
| styles.csv | 67 | UI styles (Glassmorphism, Brutalism, Claymorphism, Aurora, etc.) with keywords, colors, effects, accessibility, performance ratings |
| colors.csv | 161 | Full semantic color palettes per product type (primary, secondary, accent, background, foreground, muted, destructive, etc.) |
| products.csv | ~200 | Product types with style recommendations, landing page patterns, dashboard styles, color focus |
| ui-reasoning.csv | 162 | **The most valuable file.** Product-type → recommended pattern, style priority, color mood, typography mood, key effects, decision rules (JSON), anti-patterns, severity. Covers SaaS, fintech, healthcare, gaming, legal, NFT, dating, restaurant, fitness, etc. |
| typography.csv | 57 | Font pairings with Google Fonts URLs, CSS imports, Tailwind config, mood/style keywords |
| ux-guidelines.csv | 99 | UX issues with Do/Don't examples, code examples, severity ratings |
| charts.csv | 25 | Chart type recommendations with accessibility grades |
| icons.csv | — | Icon library recommendations with import code |
| motion.csv | — | GSAP animation snippets by intensity tier |
| google-fonts.csv | 1600+ | Full Google Fonts catalog |
| 22 stack CSVs | — | Framework-specific guidelines (React, Next.js, Vue, Svelte, Flutter, SwiftUI, etc.) |

### Design Dials Concept (Reusable)

Three 1–10 sliders that bias search results without replacing them:
- **Variance (1–10):** 1=centered/minimal → 10=bold/asymmetric
- **Motion (1–10):** 1=subtle → 10=complex (pulls GSAP snippets from motion.csv)
- **Density (1–10):** 1=spacious → 10=dense/dashboard (overrides spacing scale)

Implementation: bucket into low/mid/high tiers, inject extra keywords into style search.

### Persistence Pattern (Reusable)

"Master + Overrides" — saves design decisions to `design-system/<project-slug>/MASTER.md` with optional per-page overrides in `design-system/<project-slug>/pages/<page>.md`. MASTER.md is never overwritten without `--force`. Page overrides take precedence when they exist.

### How to Use the Search Engine

```bash
# Clone the repo
git clone --depth 1 https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git

# Domain search (auto-detects domain)
python ui-ux-pro-max-skill/src/ui-ux-pro-max/scripts/search.py "saas dashboard"
python ui-ux-pro-max-skill/src/ui-ux-pro-max/scripts/search.py "healthcare app" -d color
python ui-ux-pro-max-skill/src/ui-ux-pro-max/scripts/search.py "fintech" -d style

# Stack-specific search
python ui-ux-pro-max-skill/src/ui-ux-pro-max/scripts/search.py "performance" -s svelte

# Generate full design system
python ui-ux-pro-max-skill/src/ui-ux-pro-max/scripts/search.py "SaaS dashboard" --design-system

# With design dials
python ui-ux-pro-max-skill/src/ui-ux-pro-max/scripts/search.py "creative agency" --design-system --variance 9 --motion 7 --density 5
```

### Hermes Integration Notes

- **Do NOT install as-is.** It's Claude Code–specific (`.claude/skills/` structure, `$ARGUMENTS` routing).
- **Footprint:** 2.5MB+, too large for Hermes skill loading.
- **Best use:** Clone to a known path, call `search.py` via `terminal()` during design sessions for data-driven recommendations. The output is markdown-formatted and token-optimized.
- **Overlap with hallmark:** Hallmark handles the actual code generation and anti-slop rules. This database handles the "what style/colors/typography for this product type?" question that Hallmark doesn't address.
- **Overlap with design-engineering:** This skill has 5 page composition recipes; ui-ux-pro-max has 162 product-type reasoning rules. The external database is far more comprehensive for product-type lookup.

### Key Reasoning Rule Example (ui-reasoning.csv)

For **SaaS (General):**
- Recommended Pattern: Hero + Features + CTA
- Style Priority: Glassmorphism + Flat Design
- Color Mood: Trust blue + Accent contrast
- Key Effects: Subtle hover (200-250ms) + Smooth transitions
- Decision Rules: `{"if_ux_focused": "prioritize-minimalism", "if_data_heavy": "add-glassmorphism"}`
- Anti-Patterns: Excessive animation + Dark mode by default

For **Healthcare App:**
- Style Priority: Neumorphism + Accessible & Ethical
- Color Mood: Calm blue + Health green
- Decision Rules: `{"must_have": "wcag-aaa-compliance", "if_medication": "red-alert-colors"}`
- Anti-Patterns: Bright neon colors + Motion-heavy animations

For **Creative Agency:**
- Style Priority: Brutalism + Motion-Driven
- Key Effects: CRT scanlines + Neon glow + Glitch effects
- Anti-Patterns: Corporate minimalism + Hidden portfolio
