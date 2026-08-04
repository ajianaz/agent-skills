# Slide Deck Audit — Hallmark + Copywriting + Humanizer for Presentations

Applied when auditing HTML slide decks (reveal.js-style, custom HTML presentations). Web pages and slide decks share visual anti-patterns, but slide decks have additional structural tells specific to the format.

## Extraction

Slide decks often render via JS, so snapshot/text extraction may fail. Use browser_console to:

1. `document.querySelectorAll('section.slide')` — count and enumerate slides
2. `slide.innerText` or `slide.textContent` — extract text per slide
3. Navigate by toggling `.active` class on `.slide-wrapper` elements
4. Take screenshots of representative slides (title, content-heavy, code-heavy, closing)

## Slide-Specific Hallmark Patterns

### Structural Uniformity (minor–major)
Every slide follows identical layout: same header position, same padding, same footer bar. In moderation this is cohesion; in excess it becomes template-slop.
- **Tell:** Section divider slides are all visually identical
- **Tell:** Content slides all have the same 3-block layout (label → code → explanation)
- **Fix:** Break the grid on 1-2 slides. Left-align body text on some. Vary divider slides.

### "Feature Card" Uniformity
Multiple slides presenting parallel information (e.g., 5 agents, 5 use cases) where every entry gets identical visual treatment — same card size, same structure, same hierarchy.
- **Tell:** N items all rendered as identical-height blocks
- **Fix:** Vary density — give the most important item more space, compress less important ones.

## Slide-Specific Copywriting Patterns

### Repeated Structural Labels (major)
Labels reused across slides create a templated, AI-generated feel even if the content is original.
- **"YANG SEBENARNYA"** repeated on every code/prompt slide — use once, then drop
- **"Kenapa ini berguna:" / "Kenapa ini powerful:"** on every use case slide — vary or merge into main text
- **"Key insight:"** prefix — remove the label, state the insight directly
- **"Pattern [X]:"** formula at the end of every technical slide
- **Fix:** Use the label once on first occurrence to set audience expectation, then stop. By slide 5+, the audience knows the convention.

### "Demand" or "Over-justifying" (minor)
Defensive language like "Ini bukan demo. Ini produksi nyata." or "Bukan teori, bukan demo setup — ini yang sebenarnya."
- **Fix:** Let the real data speak. If you have 30 real cron jobs, that IS the proof. The defensive line adds nothing.

### Formulaic Comparisons (minor)
"Lebih murah dari 1 kopi Starbucks per bulan" — cliché cost comparison.
- **Fix:** State the real number. "Rp 0 sampai Rp 29.000/bulan" is enough.

## Slide-Specific Humanizer Patterns

### Staccato Drama in Titles
Short declarative fragments stacked for manufactured punch: "Ini bukan demo. Ini produksi nyata."
- See humanizer §31 (manufactured punchlines). In slide decks this is extra common in transition/closing slides.

### Grandiose Labels
"Transformasi hari ini", "pattern paling advanced", "pattern paling powerful"
- See humanizer §4 (promotional language) and §1 (undue emphasis on significance)

### Em Dashes in Slide Copy
Even in slide decks, em dashes are an AI tell per humanizer §14.

## Bootcamp / Technical Deck Specifics

Technical training decks have different standards than marketing pages:
- **Code blocks are content, not decoration** — don't flag code-heavy slides as "text-heavy"
- **Uniform structure is MORE acceptable** in training material where predictability aids learning
- **Real examples > polish** — a deck with actual cron expressions from production beats a prettier deck with made-up examples
- **Audience tolerance for repetition is higher** in live training (people need to see the pattern 3x to learn it)

Adjust severity down 1 level for bootcamp/training content vs marketing/web content.

## Audit Output Format

```
## 🏛️ Hallmark Audit — Design & Visual
Table: Tell | Where | Severity | Fix
Score: N critical · M major · K minor

## ✍️ Copywriting Audit — Content Quality
Table: Pattern | Where | Severity | Fix
Score: N critical · M major · K minor

## 🔧 Humanizer Audit — AI Language Patterns
Table: AI Pattern | Where | Fix
Score: N critical · M major · K minor

## Summary
Consolidated table + top 3 fixes by impact.
```

## Worked Example

Session: AKALA Bootcamp Sesi 3 slide audit (Jul 31, 2026)
- 35-slide HTML deck, reveal.js-style horizontal navigation
- File hosted on S3, downloaded locally for audit
- 0 critical, 5 major, 13 minor across all three skills
- Top fix: kill repeated structural labels ("YANG SEBENARNYA", "Kenapa ini berguna") after first use
- File: `/tmp/sesi3-v3-fixed.html` (also had 7 broken `{code_block()}` rendering issues fixed separately)
