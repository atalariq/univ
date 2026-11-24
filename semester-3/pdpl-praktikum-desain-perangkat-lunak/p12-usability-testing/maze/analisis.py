#!/usr/bin/env python3
"""Ringkas ekspor CSV Maze menjadi tabel yang bisa disalin ke laporan.

Skrip ini tidak mengarang angka. Kolom yang tidak ada ditandai, dan hasil
coding manual tetap harus diperiksa pada dashboard Maze.

Contoh:
    python3 maze/analisis.py
    python3 maze/analisis.py maze/data/*.csv --md maze/data/ringkasan.md
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path
from statistics import mean

META = {
    "study id",
    "block id",
    "block type",
    "block title",
    "block description",
    "participant id",
    "started at",
    "completed at",
    "device type",
    "os",
    "vendor",
    "model",
    "browser",
    "browser version",
    "language",
    "source",
    "mission type",
    "path",
    "screen id",
    "screen duration",
    "x coordinate",
    "y coordinate",
    "total click count",
    "total misclick count",
    "reach email",
    "campaign id",
    "campaign provider",
    "prompt id",
    "cohort provider",
    "cohort user id",
}


def norm(value: str) -> str:
    return re.sub(r"\s+", " ", (value or "").strip().lower())


def read_rows(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8-sig") as handle:
        sample = handle.read(4096)
        handle.seek(0)
        try:
            dialect = csv.Sniffer().sniff(sample, delimiters=",;\t")
        except csv.Error:
            dialect = csv.excel
        return [row for row in csv.DictReader(handle, dialect=dialect)]


def column(rows: list[dict[str, str]], *names: str) -> str | None:
    if not rows:
        return None
    available = {norm(key): key for key in rows[0]}
    for name in names:
        key = available.get(norm(name))
        if key:
            return key
    return None


def value(row: dict[str, str], key: str | None) -> str:
    if not key:
        return ""
    return (row.get(key) or "").strip()


def truthy(text: str) -> bool:
    return norm(text) in {"true", "1", "yes", "ya", "y", "direct", "indirect"}


def number(text: str) -> float | None:
    cleaned = (text or "").strip().replace("%", "").replace(",", ".")
    if not cleaned:
        return None
    try:
        return float(cleaned)
    except ValueError:
        return None


def percent(part: int, total: int) -> str:
    return f"{part / total * 100:.0f}%" if total else "–"


def dedupe(values: list[str]) -> list[str]:
    seen, result = set(), []
    for item in values:
        if item and item not in seen:
            seen.add(item)
            result.append(item)
    return result


def prototype_summary(rows: list[dict[str, str]]) -> dict:
    block_col = column(rows, "block title", "block", "blok")
    part_col = column(rows, "participant id", "participant", "responden")
    screen_col = column(rows, "screen name", "screen", "layar", "screen id")
    direct_col = column(rows, "direct success", "direct")
    indirect_col = column(rows, "indirect success", "indirect")
    giveup_col = column(rows, "give up", "giveup", "unfinished")
    duration_col = column(rows, "duration (ms)", "duration ms", "durasi (ms)")
    screen_duration_col = column(rows, "screen duration", "durasi layar")
    misclick_col = column(rows, "misclick rate", "misclick rate (%)")
    click_col = column(rows, "total click count", "clicks")
    misclick_count_col = column(rows, "total misclick count")

    groups: dict[tuple[str, str], list[dict[str, str]]] = defaultdict(list)
    for row in rows:
        block = value(row, block_col) or "Tanpa nama blok"
        participant = value(row, part_col) or "tanpa-id"
        groups[(block, participant)].append(row)

    participants = sorted({participant for _, participant in groups})
    labels = {participant: f"R{index + 1}" for index, participant in enumerate(participants)}

    per_block: dict[str, list[dict]] = defaultdict(list)
    for (block, participant), group in groups.items():
        first = group[0]
        screens = dedupe([value(row, screen_col) for row in group])
        directs = [truthy(value(row, direct_col)) for row in group] if direct_col else []
        indirects = [truthy(value(row, indirect_col)) for row in group] if indirect_col else []
        giveups = [truthy(value(row, giveup_col)) for row in group] if giveup_col else []

        durations = [number(value(row, duration_col)) for row in group] if duration_col else []
        durations = [item for item in durations if item is not None]
        if durations:
            duration = max(durations) / 1000
        else:
            screens_duration = [
                number(value(row, screen_duration_col)) for row in group
            ] if screen_duration_col else []
            screens_duration = [item for item in screens_duration if item is not None]
            duration = sum(screens_duration) if screens_duration else None

        misclicks = [number(value(row, misclick_col)) for row in group] if misclick_col else []
        misclicks = [item for item in misclicks if item is not None]
        clicks = [number(value(row, click_col)) for row in group] if click_col else []
        clicks = [item for item in clicks if item is not None]
        misclick_counts = [
            number(value(row, misclick_count_col)) for row in group
        ] if misclick_count_col else []
        misclick_counts = [item for item in misclick_counts if item is not None]

        if direct_col and any(directs):
            outcome = "direct"
        elif indirect_col and any(indirects):
            outcome = "indirect"
        elif giveup_col and any(giveups):
            outcome = "unfinished"
        elif direct_col or indirect_col:
            outcome = "unfinished"
        else:
            outcome = "tidak-diukur"

        per_block[block].append(
            {
                "participant": labels[participant],
                "outcome": outcome,
                "duration_s": round(duration, 1) if duration is not None else None,
                "misclick_pct": round(max(misclicks), 1) if misclicks else None,
                "clicks": int(max(clicks)) if clicks else None,
                "misclick_count": int(max(misclick_counts)) if misclick_counts else None,
                "screens": screens,
            }
        )

    result = []
    for block, sessions in per_block.items():
        total = len(sessions)
        directs = sum(1 for item in sessions if item["outcome"] == "direct")
        indirects = sum(1 for item in sessions if item["outcome"] == "indirect")
        unfinished = sum(1 for item in sessions if item["outcome"] == "unfinished")
        known = sum(1 for item in sessions if item["outcome"] != "tidak-diukur")
        durations = [item["duration_s"] for item in sessions if item["duration_s"] is not None]
        misclicks = [item["misclick_pct"] for item in sessions if item["misclick_pct"] is not None]
        paths = Counter(" → ".join(item["screens"]) for item in sessions if item["screens"])

        result.append(
            {
                "block": block,
                "n": total,
                "direct": directs,
                "indirect": indirects,
                "unfinished": unfinished,
                "measured": known,
                "avg_duration_s": round(mean(durations), 1) if durations else None,
                "avg_misclick_pct": round(mean(misclicks), 1) if misclicks else None,
                "paths": [
                    {"path": path, "count": count}
                    for path, count in paths.most_common()
                ],
                "sessions": sessions,
            }
        )
    return {"blocks": result}


def question_summary(rows: list[dict[str, str]]) -> dict:
    block_col = column(rows, "block title", "block", "blok")
    block = value(rows[0], block_col) if block_col else "Tanpa nama blok"
    ignored = META | {"block type", "block description"}
    questions = {}

    if not rows:
        return {"block": block, "questions": questions}

    for key in rows[0]:
        if norm(key) in ignored:
            continue
        answers = [value(row, key) for row in rows if value(row, key)]
        if not answers:
            continue
        numeric = [number(item) for item in answers]
        if all(item is not None for item in numeric) and all(0 <= item <= 10 for item in numeric):
            counts = Counter(int(item) for item in numeric)
            questions[key] = {
                "type": "numeric",
                "n": len(answers),
                "mean": round(mean(numeric), 2),
                "distribution": {str(score): counts.get(score, 0) for score in sorted(counts)},
            }
        elif len(set(answers)) <= 12:
            counts = Counter(answers)
            questions[key] = {
                "type": "choice",
                "n": len(answers),
                "distribution": dict(counts.most_common()),
            }
        else:
            questions[key] = {"type": "open", "n": len(answers), "answers": answers}
    return {"block": block, "questions": questions}


def render(summary: dict, source: list[Path]) -> str:
    lines = ["# Ringkasan hasil Maze", "", "Sumber:"]
    lines += [f"- `{path.name}`" for path in source]
    lines.append("")

    for block in summary["blocks"]:
        lines += [f"## {block['block']}", ""]
        lines += [
            "| Metrik | Nilai |",
            "| --- | --- |",
            f"| Peserta | {block['n']} |",
            f"| Direct | {block['direct']} ({percent(block['direct'], block['n'])}) |",
            f"| Indirect | {block['indirect']} ({percent(block['indirect'], block['n'])}) |",
            f"| Belum selesai | {block['unfinished']} ({percent(block['unfinished'], block['n'])}) |",
        ]
        if block["avg_duration_s"] is not None:
            lines.append(f"| Rata-rata durasi | {block['avg_duration_s']} detik |")
        if block["avg_misclick_pct"] is not None:
            lines.append(f"| Rata-rata misclick | {block['avg_misclick_pct']}% |")
        lines.append("")

        if block["paths"]:
            lines += ["Jalur yang tercatat:", ""]
            for item in block["paths"]:
                lines.append(f"- {item['path']} — {item['count']} peserta")
            lines.append("")

        if block["measured"] == 0:
            lines += [
                "> Kolom Direct/Indirect Success tidak ditemukan. Kemungkinan ini",
                "> ekspor Free Explore. Lakukan coding manual dari urutan layar.",
                "",
            ]

    for block in summary.get("questions", []):
        lines += [f"## {block['block']}", ""]
        for question, payload in block["questions"].items():
            lines.append(f"### {question}")
            lines.append("")
            if payload["type"] == "numeric":
                distribution = ", ".join(
                    f"{score}: {count}" for score, count in payload["distribution"].items()
                )
                lines.append(f"- n = {payload['n']}, rata-rata = {payload['mean']}")
                lines.append(f"- Sebaran: {distribution}")
            elif payload["type"] == "choice":
                for option, count in payload["distribution"].items():
                    lines.append(f"- {option}: {count}")
            else:
                lines.append(f"- n = {payload['n']}")
                for answer in payload["answers"]:
                    lines.append(f"- \"{answer}\"")
            lines.append("")

    return "\n".join(lines).rstrip() + "\n"


def split_blocks(rows: list[dict[str, str]]) -> list[list[dict[str, str]]]:
    block_col = column(rows, "block title", "block", "blok")
    if not block_col:
        return [rows]
    groups: dict[str, list[dict[str, str]]] = {}
    for row in rows:
        block = value(row, block_col) or "Tanpa nama blok"
        groups.setdefault(block, []).append(row)
    return list(groups.values())


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("files", nargs="*", type=Path, help="File CSV ekspor Maze")
    parser.add_argument("--md", type=Path, help="Tulis ringkasan Markdown ke file ini")
    parser.add_argument("--json", type=Path, help="Tulis ringkasan JSON ke file ini")
    args = parser.parse_args()

    files = args.files or sorted((Path(__file__).parent / "data").glob("*.csv"))
    if not files:
        print(
            "Tidak ada CSV. Simpan ekspor Maze ke maze/data/ atau sebutkan path-nya.",
            file=sys.stderr,
        )
        return 2

    summary: dict = {"blocks": [], "questions": []}
    for path in files:
        rows = read_rows(path)
        if not rows:
            print(f"Lewati {path.name}: kosong", file=sys.stderr)
            continue
        for group in split_blocks(rows):
            block_type = value(group[0], column(group, "block type")) or ""
            is_prototype = "prototype" in norm(block_type) or bool(
                column(group, "direct success", "indirect success")
            )
            if is_prototype:
                summary["blocks"].extend(prototype_summary(group)["blocks"])
            else:
                summary["questions"].append(question_summary(group))

    markdown = render(summary, files)
    if args.md:
        args.md.write_text(markdown, encoding="utf-8")
        print(f"Markdown: {args.md}")
    else:
        print(markdown)
    if args.json:
        args.json.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
        print(f"JSON: {args.json}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
