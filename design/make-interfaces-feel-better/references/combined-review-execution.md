# Combined Review Execution Pattern

Real-world dispatch strategy, dedup logic, and scoring for running make-interfaces-feel-better + hallmark simultaneously. Derived from actual review of `codecoradev/web-landing` (SvelteKit 5 + Tailwind v4, 22 source files).

## Dispatch Strategy

### Option A: Single Combined Subagent (Recommended)

Run both reviews in a single `delegate_task` call. The subagent gets a detailed prompt with both skill instructions and produces one unified report.

**Pros:** One dispatch, one summary, no merge step needed. Subagent has full context of both reviews while writing findings.
**Cons:** Larger prompt, longer single run (~5 min for a medium codebase).

**Prompt template:**
```
You are a UI review specialist. Perform TWO reviews of the codebase at {clone_path}:

## Review 1: make-interfaces-feel-better (19 principles)
[Load the skill's 19 rules and reference files for typography, surfaces, animations, icons, performance]
Focus: Per-component CSS bugs, missing :active states, wrong hit areas, token bypass.

## Review 2: hallmark (58 slop-test gates)
[Load hallmark SKILL.md + references/anti-patterns.md]
Focus: Cross-page patterns, template repetition, AI-slop tells, invented metrics.

## Output Format
1. miifb findings table (Severity / Principle / File / Before / After)
2. Hallmark findings table (Gate / Severity / Status / Detail)
3. Overlap analysis: which findings were flagged by BOTH skills
4. Prioritized fix plan (HIGH first, then by effort)

## Scoring
- miifb: A (≤2 HIGH) / B+ (3 HIGH, ≤5 MED) / B (3 HIGH, >5 MED) / C (4+ HIGH)
- hallmark: A (≤1 HIGH) / A- (2 HIGH, ≤4 MED) / B (2+ HIGH, >4 MED)
```

### Option B: Parallel Separate Subagents (Faster)

Run two `delegate_task` calls in parallel — one miifb-only, one hallmark-only. Then merge results manually.

**Pros:** Faster total wall time (parallel). Better isolation.
**Cons:** Requires manual merge/dedup step. Two summaries to synthesize.

**Best when:** Large codebase (>50 files) or when you want to review one skill's output before running the other.

## Dedup Logic

After both reviews complete (or within the combined subagent):

1. **Identify overlap** — same component + same category flagged by both skills:
   - Example: `scrollReveal.ts` flagged by miifb (rule #4: interruptible) AND hallmark (animation gate: no reduced-motion check) → one finding, two confirmations
   - Example: `.btn` flagged by miifb (rule #12: scale on press) AND hallmark (interaction gate: hollow hover) → confirmed real issue

2. **Consolidate** — merge into single finding with both rule numbers cited:
   ```
   | HIGH | scrollReveal.ts:42 | No reduced-motion guard | Check matchMedia + skip animation | miifb #4 + hallmark animation gate — both flag |
   ```

3. **Count unique findings** — `total_raw - overlap_count = unique_findings`. Overlap reduces the raw count but increases confidence.

4. **Score adjustment** — Overlap findings do NOT double-count toward severity totals. Use the higher severity of the two.

## Fix Plan Template

After dedup, organize findings into a phased plan:

| Phase | Scope | Issues | Est. Time |
| --- | --- | --- | --- |
| Phase 1: Critical | HIGH findings (accessibility blockers, broken interactions) | # | ~35 min |
| Phase 2: Polish | MEDIUM findings (token compliance, animation tuning) | # | ~35 min |
| Phase 3: Structural | Architecture refactors (template dedup, shared components) | # | ~1 hr |
| Phase 4: Cleanup | LOW findings (minor polish, nice-to-have) | # | ~15 min |

**Ordering rule:** Phase 1 first (a11y), then by dependency (Phase 2 token fixes may be needed before Phase 3 refactor).

## Pitfalls

- **Wrong repo**: Always confirm the target repo before dispatching. In one session, three wrong repos were reviewed before finding the correct one. Clone first, verify `package.json` contents match expected stack.
- **Live site 404**: The live site may be down (CF Worker issue, DNS not resolving). Note this in the verdict and fall back to source-only review.
- **Browser unavailable**: Playwright/Chrome not available on CTO VM. All reviews are source-only — catches ~80% of issues. Note "source-only, not visually verified" in the verdict.
- **Subagent can't write to clone dir**: `write_file` may be denied for files in `/tmp/`. Save the combined report to the profile cache dir instead.
- **Token mismatch**: `GITHUB_TOKEN` in `.env` ≠ `gh auth` token. Always use `gh` CLI for GitHub operations, never raw `urllib` with the env token.
