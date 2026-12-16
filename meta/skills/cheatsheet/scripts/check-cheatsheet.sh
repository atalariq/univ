#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: check-cheatsheet.sh [--max-pages N] [--max-gap-mm N] FILE.typ

Compile a Typst exam cheatsheet and verify print constraints.
Options:
  --max-pages N     Maximum allowed pages (default: 2)
  --max-gap-mm N    Maximum empty space at the bottom of any column in mm
                    (default: 25). Use 999 to disable this check.
  -h, --help        Show this help

Checks: compile succeeds; PDF is A4 landscape; page count <= max; no read
truncation markers; no tables; three column bottoms are not excessively empty.
Requires: bash, typst, pdfinfo, pdftotext, python3.
EOF
}

max_pages=2
max_gap=25
while [[ $# -gt 0 ]]; do
  case "$1" in
    --max-pages)
      [[ $# -ge 2 ]] || { echo "ERROR: --max-pages needs a value" >&2; exit 2; }
      max_pages=$2; shift 2 ;;
    --max-gap-mm)
      [[ $# -ge 2 ]] || { echo "ERROR: --max-gap-mm needs a value" >&2; exit 2; }
      max_gap=$2; shift 2 ;;
    -h|--help)
      usage; exit 0 ;;
    --)
      shift; break ;;
    -*)
      echo "ERROR: unknown option: $1" >&2; usage >&2; exit 2 ;;
    *)
      break ;;
  esac
done
[[ $# -eq 1 ]] || { usage >&2; exit 2; }
src=$1
[[ -f "$src" ]] || { echo "ERROR: file not found: $src" >&2; exit 2; }

for cmd in typst pdfinfo pdftotext python3 mktemp; do
  command -v "$cmd" >/dev/null 2>&1 || {
    echo "ERROR: required command not found: $cmd. Install it and rerun." >&2
    exit 2
  }
done

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
pdf="$tmpdir/check.pdf"

if ! typst compile "$src" "$pdf" >"$tmpdir/typst.log" 2>&1; then
  echo "FAIL compile: $src" >&2
  cat "$tmpdir/typst.log" >&2
  exit 1
fi

status=0

# Source checks: these catch mistakes before they become layout problems.
if grep -nE 'Showing lines [0-9]+-[0-9]+|Use offset=|KB limit' "$src" >"$tmpdir/markers"; then
  echo "FAIL: read/truncation marker found in source:"
  cat "$tmpdir/markers"
  status=1
fi
# Flag rendered table calls, but ignore an unused helper definition such as
# `#let compare(..cells) = table(`. A real call is caught by `#compare(`.
if grep -nE '#(table|compare)[[:space:]]*\(|(^|[^A-Za-z])table[[:space:]]*\(' "$src" \
  | grep -vE '^[0-9]+:[[:space:]]*#let[[:space:]]+.*=[[:space:]]*table[[:space:]]*\(' \
  >"$tmpdir/tables"; then
  echo "FAIL: table construct found; replace it with lists or short prose:"
  cat "$tmpdir/tables"
  status=1
fi

# PDF geometry, page count, and column whitespace.
if ! pdfinfo "$pdf" >"$tmpdir/info"; then
  echo "FAIL: pdfinfo could not read compiled PDF" >&2
  exit 1
fi
pdftotext -bbox-layout "$pdf" "$tmpdir/page.html" 2>/dev/null || {
  echo "FAIL: pdftotext could not read compiled PDF" >&2
  exit 1
}

if ! python3 - "$src" "$tmpdir/info" "$tmpdir/page.html" "$max_pages" "$max_gap" <<'PY'
import re
import sys
import xml.etree.ElementTree as ET

src, info_path, html_path, max_pages_s, max_gap_s = sys.argv[1:6]
max_pages = int(max_pages_s)
max_gap = float(max_gap_s)
failed = False

info = open(info_path, encoding="utf-8", errors="replace").read()
m = re.search(r"^Pages:\s+(\d+)", info, re.M)
pages = int(m.group(1)) if m else -1
print(f"INFO: pages={pages} (max {max_pages})")
if pages < 1 or pages > max_pages:
    print(f"FAIL: page count {pages} exceeds max {max_pages}")
    failed = True

m = re.search(r"^Page size:\s+([\d.]+) x ([\d.]+) pts", info, re.M)
if m:
    w, h = float(m.group(1)), float(m.group(2))
    # A4 landscape in PDF points, with tolerance for rounding.
    if abs(w - 841.89) > 2 or abs(h - 595.276) > 2:
        print(f"FAIL: page size is {w:.2f} x {h:.2f} pt, expected A4 landscape (841.89 x 595.28 pt)")
        failed = True
    else:
        print("INFO: page size A4 landscape")
else:
    print("FAIL: could not parse page size from pdfinfo")
    failed = True

ns = "{http://www.w3.org/1999/xhtml}"
try:
    root = ET.parse(html_path).getroot()
except ET.ParseError:
    # Fall back to namespace-agnostic parsing; pdftotext output is XHTML.
    root = ET.parse(html_path).getroot()

def words_of(page):
    out = []
    for el in page.iter():
        if el.tag.endswith("word"):
            a = el.attrib
            try:
                out.append((float(a["xMin"]), float(a["xMax"]), float(a["yMax"])))
            except (KeyError, ValueError):
                pass
    return out

pages_el = [el for el in root.iter() if el.tag.endswith("page")]
if len(pages_el) != pages:
    print(f"FAIL: bbox pages={len(pages_el)} differs from pdfinfo pages={pages}")
    failed = True

for i, page in enumerate(pages_el, 1):
    try:
        width = float(page.attrib["width"])
        height = float(page.attrib["height"])
    except (KeyError, ValueError):
        print(f"FAIL: page {i} has no readable dimensions")
        failed = True
        continue
    if abs(width - 841.89) > 2 or abs(height - 595.276) > 2:
        print(f"FAIL: page {i} is {width:.2f} x {height:.2f} pt, expected A4 landscape")
        failed = True
    words = words_of(page)
    bounds = [0.0, width / 3.0, 2.0 * width / 3.0, width + 1.0]
    gaps = []
    for c in range(3):
        ys = [y for xmin, xmax, y in words if bounds[c] <= xmin < bounds[c + 1]]
        if not ys:
            gaps.append(None)
        else:
            gaps.append((height - max(ys)) / 72.0 * 25.4)
    shown = ["empty" if g is None else f"{g:.1f}" for g in gaps]
    print(f"INFO: page {i} column bottom gaps mm: [{', '.join(shown)}]")
    if max_gap < 999:
        for c, g in enumerate(gaps, 1):
            if g is None:
                print(f"FAIL: page {i} column {c} is empty")
                failed = True
            elif g > max_gap:
                print(f"FAIL: page {i} column {c} has {g:.1f} mm blank bottom (max {max_gap:g} mm)")
                failed = True

sys.exit(1 if failed else 0)
PY
then
  status=1
fi

if [[ $status -ne 0 ]]; then
  echo "RESULT: FAIL: $src"
  exit 1
fi
echo "RESULT: PASS: $src"
