# ui-style — a Claude Code skill for real-world UI design systems

A [Claude Code](https://claude.com/claude-code) **skill** that lets Claude build or restyle frontends by following a curated library of real product design systems (Airbnb, Apple, Linear, Notion, Stripe… 70+ styles). You name a style; Claude reads that style's `DESIGN.md` (colors, typography, spacing, radii, components) and uses it as the single source of truth for the UI.

Design library: [awesome-design-md](https://github.com/dddddps/awesome-design-md) — each style is a folder with a complete `DESIGN.md` of design tokens.

## How it works

```
~/.claude/
├── skills/ui-style/SKILL.md     ← this skill (auto-loaded by Claude Code)
└── ui-styles/                    ← the design library (cloned by install.sh)
    ├── INDEX.md                  ← style name + one-line description (for quick picking)
    └── design-md/<style>/DESIGN.md
```

When a task involves frontend/UI work, the skill triggers automatically:
1. Resolve the style you asked for (fuzzy match, e.g. `linear` → `linear.app`); if none given, it recommends candidates from `INDEX.md` and lets you choose.
2. Read that style's `DESIGN.md` in full.
3. Apply its tokens to the code (colors, type, radii, components) — no invented values.

Because skills live in `~/.claude`, this works across **all** your Claude Code sessions — terminal, the Agent SDK, and any bots that share `~/.claude`.

## Install

```bash
git clone https://github.com/dddddps/claude-ui-style-skill.git
cd claude-ui-style-skill
bash install.sh
```

`install.sh` will:
- clone the design library to `~/.claude/ui-styles` (or `git pull` if present),
- copy the skill to `~/.claude/skills/ui-style`,
- generate `~/.claude/ui-styles/INDEX.md`.

Then open a new Claude Code session.

> Requirements: [Claude Code](https://claude.com/claude-code), `git`, and Python 3.

### Options
- Use a different design-library repo: `DESIGN_REPO=https://github.com/you/your-fork.git bash install.sh`
- Use a non-default Claude dir: `CLAUDE_DIR=/path/to/.claude bash install.sh`

## Usage

In any Claude Code session:

- `做个落地页，用 stripe 风格` / "build a landing page in the Stripe style"
- `这个 dashboard 参考 linear`
- `有哪些 UI 风格可选？` / "what UI styles are available?"
- `airbnb 的主色和字体是什么` / "what's Airbnb's primary color and font?"

## Update the library

```bash
git -C ~/.claude/ui-styles pull
python3 ~/.claude/ui-styles/build-index.py
```

## Credits

- Design systems: [awesome-design-md](https://github.com/dddddps/awesome-design-md) (see also [getdesign.md](https://getdesign.md)).
- Skill packaging for Claude Code.

## License

[MIT](./LICENSE)
