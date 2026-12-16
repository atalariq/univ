#!/usr/bin/env python3
"""Validate the repo's skill library under meta/skills/.

Checks the directory/name match, frontmatter fields required by the Agent
Skills specification (name, description <= 1024 chars, license), rejects an
unquoted ": " in a plain frontmatter continuation (YAML would read it as a
nested mapping and Pi drops the skill), resolves Markdown links and internal
reference paths, checks evals/description.json shape, and verifies that
.agents/skills symlinks mirror meta/skills.

Usage: python3 scripts/check-skills.py [--root PATH]
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MARKDOWN_LINK = re.compile(r"\]\(([^)\s]+)\)")
SKILL_PATH = re.compile(r"`((?:references|scripts|assets)/[^`\n]+)`")
CODE_SPAN = re.compile(r"`[^`\n]*`")
NOT_RELATIVE = ("http://", "https://", "mailto:", "#")
NAME_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
MAP_KEYS = {"metadata"}


def frontmatter(text: str) -> dict:
    if not text.startswith("---\n"):
        raise SystemExit("missing frontmatter")
    end = text.find("\n---", 4)
    if end == -1:
        raise SystemExit("unterminated frontmatter")
    data: dict[str, str] = {}
    key = None
    for line in text[4:end].splitlines():
        if line.startswith((" ", "\t")) and key:
            stripped = line.strip()
            if key in MAP_KEYS and re.match(r"^[A-Za-z0-9_.-]+:\s", stripped):
                data[key] += " " + stripped
                continue
            if ": " in line:
                raise SystemExit(f"unquoted ': ' in {key} continuation; quote the value")
            data[key] += " " + stripped
            continue
        if ":" not in line:
            continue
        key, value = line.split(":", 1)
        key = key.strip()
        if ": " in value and not value.lstrip().startswith(('"', "'")):
            raise SystemExit(
                f"unquoted ': ' in {key}; YAML reads it as a nested mapping and Pi drops the skill"
            )
        stripped = value.strip()
        if stripped.startswith((">", "|")):
            data[key] = ""
        else:
            data[key] = stripped.strip('"').strip("'")
    return data


def check_paths(skill_dir: Path, root: Path) -> int:
    failures = 0
    for path in sorted(skill_dir.rglob("*.md")):
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            clean_line = CODE_SPAN.sub("", line)
            for pattern, text_line in ((MARKDOWN_LINK, clean_line), (SKILL_PATH, line)):
                for match in pattern.finditer(text_line):
                    target = match.group(1)
                    if target.startswith(NOT_RELATIVE) or target.startswith("/"):
                        continue
                    clean = target.split("#", 1)[0]
                    if pattern is SKILL_PATH:
                        clean = clean.split()[0]
                    if not clean:
                        continue
                    base = path.parent if pattern is MARKDOWN_LINK else skill_dir
                    if not (base / clean).exists():
                        print(f"{path.relative_to(root)}:{number}: {target} does not resolve", file=sys.stderr)
                        failures += 1
    return failures


def check_eval(skill_dir: Path, root: Path) -> int:
    path = skill_dir / "evals" / "description.json"
    if not path.is_file():
        return 0
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        print(f"{path.relative_to(root)}: {error}", file=sys.stderr)
        return 1
    if not isinstance(data, list) or not data:
        print(f"{path.relative_to(root)}: expected a non-empty list", file=sys.stderr)
        return 1
    failures = 0
    for entry in data:
        if (
            not isinstance(entry, dict)
            or not isinstance(entry.get("query"), str)
            or not entry["query"].strip()
            or not isinstance(entry.get("should_trigger"), bool)
        ):
            print(
                f"{path.relative_to(root)}: every entry needs a non-empty string query and boolean should_trigger",
                file=sys.stderr,
            )
            failures += 1
    return failures


def check_symlinks(skills_dir: Path, agents_dir: Path, names: set[str]) -> int:
    failures = 0
    if not agents_dir.is_dir():
        print(".agents/skills: directory missing", file=sys.stderr)
        return 1
    for link in sorted(agents_dir.iterdir()):
        if not link.is_symlink():
            print(f".agents/skills/{link.name}: expected a symlink", file=sys.stderr)
            failures += 1
            continue
        target = (link.parent / link.readlink()).resolve()
        expected = (skills_dir / link.name).resolve()
        if target != expected:
            print(f".agents/skills/{link.name}: points to {target}, expected {expected}", file=sys.stderr)
            failures += 1
    for name in sorted(names):
        if not (agents_dir / name).exists():
            print(f".agents/skills/{name}: missing symlink", file=sys.stderr)
            failures += 1
    return failures


def check_root(root: Path) -> int:
    skills_dir = root / "meta" / "skills"
    agents_dir = root / ".agents" / "skills"
    failures = 0
    names: set[str] = set()
    for skill in sorted(p for p in skills_dir.iterdir() if p.is_dir()):
        file = skill / "SKILL.md"
        if not file.is_file():
            print(f"{skill.name}: missing SKILL.md", file=sys.stderr)
            failures += 1
            continue
        try:
            meta = frontmatter(file.read_text(encoding="utf-8"))
        except SystemExit as error:
            print(f"{skill.name}: {error}", file=sys.stderr)
            failures += 1
            continue
        if len(skill.name) > 64 or not NAME_RE.match(skill.name):
            print(f"{skill.name}: name must be 1-64 lowercase letters, digits, hyphens", file=sys.stderr)
            failures += 1
        if meta.get("name") != skill.name:
            print(f"{skill.name}: name is {meta.get('name')!r}", file=sys.stderr)
            failures += 1
        desc = meta.get("description", "")
        if not desc or not (1 <= len(desc) <= 1024):
            print(f"{skill.name}: description must be 1-1024 characters (got {len(desc)})", file=sys.stderr)
            failures += 1
        if len(meta.get("compatibility", "")) > 500:
            print(f"{skill.name}: compatibility exceeds 500 characters", file=sys.stderr)
            failures += 1
        if not meta.get("license"):
            print(f"{skill.name}: missing license field", file=sys.stderr)
            failures += 1
        if skill.name in names:
            print(f"{skill.name}: duplicate name", file=sys.stderr)
            failures += 1
        names.add(skill.name)
        failures += check_paths(skill, root)
        failures += check_eval(skill, root)

    failures += check_symlinks(skills_dir, agents_dir, names)
    if failures:
        print(f"\n{failures} skill check(s) failed", file=sys.stderr)
        return 1
    print(f"skills ok: {len(names)} ({', '.join(sorted(names))})")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=str(ROOT), help="repo root to validate")
    args = parser.parse_args()
    return check_root(Path(args.root).resolve())


if __name__ == "__main__":
    raise SystemExit(main())
