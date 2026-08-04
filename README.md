# agent-skills

Personal AI agent skill pack — curated skills for Hermes Agent.

Clone ke Hermes manapun, langsung jalan.

## Categories

### `product/` — CodeCora Products

| Skill | Version | Binary Required |
|-------|---------|-----------------|
| [uteke](product/uteke) | v0.11.0 | `uteke` binary (install: `curl -sSL codecora.dev/install \| sh`) |
| [cora-code](product/cora-code) | v0.12.0 | `cora` binary (`cargo install cora-code`) |
| [covecto](product/covecto) | v1.0.0 | `covecto` binary |

### `design/` — Frontend & UI/UX

| Skill | Description |
|-------|-------------|
| [design-engineering](design/design-engineering) | Professional UI design engine (SvelteKit + shadcn-svelte) |
| [hallmark](design/hallmark) | Anti-AI-slop design skill for greenfield pages |
| [make-interfaces-feel-better](design/make-interfaces-feel-better) | UI polish review — micro-details |
| [mobile-ux-psychology](design/mobile-ux-psychology) | Mobile UI/UX grounded in behavioral psychology |

### `flutter/` — Flutter Development

| Skill | Description |
|-------|-------------|
| [flutter-ui-ux](flutter/flutter-ui-ux) | Flutter UI/UX patterns (adapted from SpeakQuery + Emil Kowalski) |

### `other/` — Workflow Skills (no binary deps)

| Skill | Description |
|-------|-------------|
| [hybrid-memory](other/hybrid-memory) | Hybrid memory system (SQLite + Uteke) |
| [humanizer](other/humanizer) | Remove AI-generated writing signs |
| [copywriting](other/copywriting) | Copywriting techniques for natural AI text |

### `extensions/` — Hermes Agent Extensions

| Extension | Description |
|-----------|-------------|
| [uteke-recall](extensions/uteke-recall) | Auto-inject Uteke recall into agent context |
| [uteke-extract](extensions/uteke-extract) | Auto-extract memories from conversations |

## Install

### Install all

```bash
./install.sh --all
```

### Pick and choose

```bash
./install.sh --product          # uteke + cora-code + covecto
./install.sh --design           # all design skills
./install.sh --flutter          # flutter-ui-ux
./install.sh --other            # hybrid-memory + humanizer + copywriting
./install.sh --extensions       # uteke-recall + uteke-extract

# Combine
./install.sh --design --flutter --other
```

### Manual

Copy any skill directory to `~/.hermes/skills/<category>/` or your Hermes profile's skill directory.

## License

MIT. See [LICENSE](LICENSE) for attribution details.

## Source

Product skills sourced from [codecoradev/skill-suites](https://github.com/codecoradev/skill-suites).
Design and Flutter skills adapted from Hermes Agent skill library.
