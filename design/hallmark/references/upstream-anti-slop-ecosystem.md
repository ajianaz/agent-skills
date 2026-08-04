# Upstream Anti-Slop Ecosystem: taste-skill and Companions

Source: https://github.com/Leonxlnx/taste-skill (69.4k stars, MIT)

Hallmark already encodes most of what taste-skill teaches. This file documents the **unique ideas from taste-skill's companion skills that are NOT yet in Hallmark's rules** — each is a candidate for future absorption.

## Companion Skills Worth Knowing

### gpt-taste (design-taste-frontend variant)
- **Python-driven randomization**: Simulate `random.choice()` with a deterministic seed (prompt char count) to force layout variety. Prevents the model from always picking the first option.
- **AIDA structure enforcement**: Attention → Interest → Desire → Action as mandatory page flow.
- **2-Line Hero Iron Rule**: H1 must NEVER exceed 2-3 lines. Font size shrinks and container widens to enforce this.
- **Gapless Bento Grid**: `grid-flow-dense` mandatory. Mathematically verify `col-span`/`row-span` interlock. Zero empty cells.
- **Mandatory `<design_plan>` pre-flight**: Agent must output a structured plan block before any UI code.

### soft-skill / high-end-visual-design
- **"Double-Bezel" (Doppelrand) nested architecture**: Cards/containers sit inside an outer shell (bg + hairline border + padding + large radius) with an inner core (own bg + inner highlight shadow + mathematically smaller radius). Creates physical machined-hardware feel.
- **"Button-in-Button" trailing icon**: Arrow icons in buttons never sit naked next to text. They get their own circular wrapper, flush with button's right inner padding.
- **Creative Variance Engine**: Pick 1 of 3 vibe archetypes (Ethereal Glass, Editorial Luxury, Soft Structuralism) + 1 of 3 layout archetypes (Asymmetrical Bento, Z-Axis Cascade, Editorial Split) per project.
- **Magnetic button hover physics**: On hover, button scales down slightly (active:scale-[0.98]) while inner icon translates diagonally and scales up — internal kinetic tension.

### minimalist-skill / minimalist-ui
- **1px border discipline**: ALL card borders are exactly `1px solid #EAEAEA`. Border-radius max 8-12px. No rounded-full for containers.
- **Muted pastel accent system**: Pale Red (#FDEBEC), Pale Blue (#E1F3FE), Pale Green (#EDF3EC), Pale Yellow (#FBF3DB) — each with paired text color.
- **Anti-AI-copywriting ban**: "Elevate", "Seamless", "Unleash", "Next-Gen", "Game-changer", "Delve" all banned. Plain specific language only.
- **Faux-OS window chrome**: When mocking software, wrap in minimalist container with three small gray circles (macOS window controls).

### brutalist-skill / industrial-brutalist-ui
- **Dual archetype commitment**: Pick Swiss Industrial Print (light) OR Tactical Telemetry (dark). Never mix both in one interface.
- **Zero border-radius**: All corners exactly 90 degrees. Absolute rejection of `border-radius`.
- **ASCII syntax decoration**: `[ DELIVERY SYSTEMS ]`, `< RE-IND >`, `>>>`, `///` as framing elements.
- **Halftone/dithering/CRT scanlines**: CSS post-processing effects using `mix-blend-mode: multiply` and `repeating-linear-gradient`.
- **Registration marks**: `®`, `©`, `™` as structural geometric elements.

### stitch-skill / stitch-design-taste
- **DESIGN.md export format for Google Stitch**: Translates anti-slop directives into Stitch's semantic design language (descriptive natural-language rules + precise values).
- **Density/Variance/Motion spectrum scoring**: 1-10 scales with evocative labels ("Art Gallery Airy" to "Cockpit Dense").
- **Inline image typography**: Embed small contextual photos directly between words in headlines as visual punctuation.

### image-to-code-skill
- **Image-first pipeline**: Generate design images → deep analysis → implementation. Never start with freeform coding.
- **Section-specific images**: One image per section, not one giant compressed board. Ensures text readability, spacing visibility, button detail.
- **Fresh regeneration over cropping**: Never crop a section from a larger image. Generate a fresh standalone image instead.
- **Anti-drift implementation**: Final coded result must still feel like the same website as the generated references.

## Ideas Worth Absorbing (Priority Order)

1. **Double-Bezel component pattern** from soft-skill — distinct from Hallmark's current card approach
2. **Python-driven randomization** from gpt-taste — structural variety enforcement that doesn't depend on project memory
3. **Muted pastel accent system** from minimalist-skill — currently no Hallmark theme uses this palette family
4. **Fresh regeneration over cropping** from image-to-code — relevant for enrichment archetypes
5. **Density/Variance/Motion scoring** from stitch-skill — could enrich the genre detection step

## Ideas Already Covered by Hallmark

- Em-dash ban ✓ (anti-patterns)
- 3-column equal cards ban ✓
- Section numbering eyebrows ban ✓
- "Quietly in use at" ban ✓
- Scroll cues ban ✓
- AI-purple gradient ban ✓
- Hero headline ≤ 2 lines ✓
- Color consistency lock ✓
- Shape consistency lock ✓
- GSAP canonical skeletons ✓
- Reduced motion mandatory ✓
- Design system routing ✓
- Redesign audit protocol ✓
