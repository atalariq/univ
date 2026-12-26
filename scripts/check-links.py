#!/usr/bin/env python3
"""Periksa tautan relatif dan larangan wikilink di semua berkas markdown.

Dipakai lewat `mise run links`. Keluar dengan kode 1 kalau ada tautan yang
menunjuk ke berkas atau folder yang tidak ada, atau kalau ada `[[wikilink]]`.
"""

from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

LINK = re.compile(r"\]\(([^)\s]+)\)")
REF_LINK = re.compile(r"^\[[^\]]+\]:\s*(\S+)", re.M)
WIKILINK = re.compile(r"\[\[[^\]\n]+\]\]")
FENCED_CODE = re.compile(r"(?m)^[ \t]*(`{3,}|~{3,})[^\n]*\n.*?\n[ \t]*\1[ \t]*$", re.S)
CODE_SPAN = re.compile(r"`[^`\n]*`")


def git_ignored(root: Path, rel_paths: list[str]) -> set[str]:
    if not rel_paths or not (root / ".git").exists():
        return set()
    try:
        proc = subprocess.run(
            ["git", "-C", str(root), "check-ignore", "--stdin", "-z"],
            input="\0".join(rel_paths).encode("utf-8"),
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            check=False,
        )
    except FileNotFoundError:
        return set()
    if proc.returncode not in (0, 1):
        return set()
    return {p for p in proc.stdout.decode("utf-8", errors="replace").split("\0") if p}


def iter_markdown(root: Path):
    candidates: list[Path] = []
    for path in root.rglob("*.md"):
        if ".git" in path.parts or ".worktrees" in path.parts or ".agents" in path.parts:
            continue
        if any(part.endswith(".local") for part in path.parts):
            continue
        candidates.append(path)
    rels = [p.relative_to(root).as_posix() for p in candidates]
    ignored = git_ignored(root, rels)
    for path, rel in zip(candidates, rels):
        if rel not in ignored:
            yield path


def check(root: Path) -> tuple[int, int]:
    missing = 0
    wikilinks = 0
    existing_targets: list[tuple[Path, str, str]] = []
    for md in sorted(iter_markdown(root)):
        try:
            raw = md.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        text = CODE_SPAN.sub("", FENCED_CODE.sub("", raw))
        for wl in WIKILINK.findall(text):
            print(f"{md.relative_to(root)}: wikilink dilarang: {wl}")
            wikilinks += 1
        targets = LINK.findall(text) + REF_LINK.findall(text)
        for target in targets:
            target = target.strip("<>")
            if target.startswith(("http://", "https://", "mailto:", "#")):
                continue
            clean = target.split("#", 1)[0]
            if not clean:
                continue
            resolved = (md.parent / clean).resolve()
            if not resolved.exists():
                print(f"{md.relative_to(root)}: {target}")
                missing += 1
                continue
            try:
                rel_target = resolved.relative_to(root).as_posix()
            except ValueError:
                continue
            existing_targets.append((md, target, rel_target))
    ignored_targets = git_ignored(root, sorted({rel for _, _, rel in existing_targets}))
    for md, target, rel_target in existing_targets:
        if rel_target in ignored_targets:
            print(f"{md.relative_to(root)}: {target} (diabaikan git)")
            missing += 1
    return missing, wikilinks


def main() -> int:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve()
    missing, wikilinks = check(root)
    if missing or wikilinks:
        print(f"\n{missing} tautan rusak, {wikilinks} wikilink dilarang")
        return 1
    print("semua tautan relatif hidup (0 wikilink)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
