---
name: ui-style
description: Apply a curated real-world UI design system (Airbnb, Apple, Linear, Notion, Stripe, etc.) when building or restyling any frontend/UI. Use whenever the task involves frontend work — building components, pages, landing sites, dashboards — or when the user asks to follow / reference a specific brand or named visual style. Reads the chosen style's DESIGN.md (colors, typography, spacing, radii, components) and follows it.
---

# UI Style — build frontends from real-world design systems

A local design-system library (from the `awesome-design-md` collection) holds dozens of real product UIs. Each style is one directory with a complete `DESIGN.md` (YAML design tokens: colors, typography, spacing, radii, component rules). When building/restyling UI, read the user's chosen style's `DESIGN.md` and follow it faithfully.

## Resource locations
- Library root: `~/.claude/ui-styles/`
- Style index (name + one-line description): `~/.claude/ui-styles/INDEX.md`
- Full spec for one style: `~/.claude/ui-styles/design-md/<style>/DESIGN.md`

If the library is missing, tell the user to run this skill's `install.sh` (or clone `awesome-design-md` to `~/.claude/ui-styles`).

## Workflow
1. **Pick the style**:
   - User named a style ("use linear", "reference stripe") → resolve to `design-md/<style>/DESIGN.md`. Case-insensitive, fuzzy match (e.g. "linear" → `linear.app`).
   - Not specified → read `INDEX.md`, recommend 2–3 candidates that fit the project with their one-line descriptions, and let the user choose. **Do not silently pick one.**
   - No match → read `INDEX.md`, list options, ask the user to confirm.
2. **Read the spec**: Read the chosen `DESIGN.md` in full (the file is large — read the whole thing, not just the top).
3. **Apply to code** — treat `DESIGN.md` as the single source of truth:
   - Use its `colors`; don't invent color values.
   - Use its `typography` (family/size/weight/line-height).
   - Use its radii, spacing, shadows, borders.
   - Follow its component descriptions (buttons, cards, nav, inputs) and their states.
   - If no stack is given, follow the project's existing stack; for new projects prefer React + Tailwind and map tokens into the Tailwind config / CSS variables.
4. **Report**: Before building, briefly state the chosen style and its signature traits (primary color, type, corner language) so the user can confirm direction.

## Maintenance
- Update the library: `git -C ~/.claude/ui-styles pull`, then rebuild the index: `python3 ~/.claude/ui-styles/build-index.py`.
- This is a global skill — available across all your Claude Code sessions (terminal, SDK, and any bots that share `~/.claude`).
