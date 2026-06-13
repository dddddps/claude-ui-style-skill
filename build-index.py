#!/usr/bin/env python3
"""Rebuild INDEX.md by scanning design-md/<style>/DESIGN.md frontmatter
(name + description). Installed to ~/.claude/ui-styles/build-index.py.

Run after updating the library:  python3 ~/.claude/ui-styles/build-index.py
"""
import os, re

ROOT = os.path.dirname(os.path.abspath(__file__))
base = os.path.join(ROOT, "design-md")
rows = []
for name in sorted(os.listdir(base)):
    d = os.path.join(base, name, "DESIGN.md")
    if not os.path.isfile(d):
        continue
    with open(d, encoding="utf-8") as f:
        txt = f.read()
    desc = ""
    m = re.search(r'^description:\s*(.+)$', txt, re.MULTILINE)
    if m:
        desc = m.group(1).strip().strip('"')
        first = re.split(r'(?<=[.。])\s', desc)[0]
        desc = (first[:180] + "…") if len(first) > 180 else first
    rows.append((name, desc))

with open(os.path.join(ROOT, "INDEX.md"), "w", encoding="utf-8") as f:
    f.write("# UI style index (awesome-design-md)\n\n")
    f.write(f"{len(rows)} styles. Full spec in `design-md/<style>/DESIGN.md`.\n\n")
    for name, desc in rows:
        f.write(f"- **{name}** — {desc}\n")
print(f"Wrote INDEX.md with {len(rows)} styles")
