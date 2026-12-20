#!/usr/bin/env bash
# Compile and review a Typst slide deck: structure, fonts, density, thumbnails.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: check-slides.sh [options] FILE.typ

Compile a Typst slide deck and produce review artifacts.

Options:
  --max-words N     Warn when a page has more than N words (default 45; 0 disables)
  --aspect W:H      Expected page aspect ratio (default 16:9)
  --out-dir DIR     Directory for preview PDF, PNGs, and contact sheet
                    (default /tmp/make-slides-check-<name>-<pid>)
  --ppi N           PNG resolution for review images (default 72)
  --no-images       Compile and inspect PDF only; do not render PNGs
  -h, --help        Show this help

Checks: compile succeeds; pages > 0; page aspect matches --aspect; fonts are
embedded; reports words per page and warns above --max-words; writes preview
PDF, page PNGs, and contact.png for visual inspection.
Requires: bash, typst, pdfinfo, pdffonts, pdftotext, python3; pdftoppm and
ImageMagick montage when images are enabled.
EOF
}

max_words=45
aspect="16:9"
out_dir=""
ppi=72
render_images=1

while [[ $# -gt 0 ]]; do
  case "$1" in
    --max-words)
      [[ $# -ge 2 ]] || { echo "ERROR: --max-words needs a value" >&2; exit 2; }
      max_words=$2; shift 2 ;;
    --aspect)
      [[ $# -ge 2 ]] || { echo "ERROR: --aspect needs a value like 16:9" >&2; exit 2; }
      aspect=$2; shift 2 ;;
    --out-dir)
      [[ $# -ge 2 ]] || { echo "ERROR: --out-dir needs a value" >&2; exit 2; }
      out_dir=$2; shift 2 ;;
    --ppi)
      [[ $# -ge 2 ]] || { echo "ERROR: --ppi needs a value" >&2; exit 2; }
      ppi=$2; shift 2 ;;
    --no-images)
      render_images=0; shift ;;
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
[[ $max_words =~ ^[0-9]+$ ]] || { echo "ERROR: --max-words must be a non-negative integer" >&2; exit 2; }
[[ $ppi =~ ^[0-9]+$ ]] || { echo "ERROR: --ppi must be a positive integer" >&2; exit 2; }

commands=(typst pdfinfo pdffonts pdftotext python3)
if [[ $render_images -eq 1 ]]; then
  commands+=(pdftoppm)
fi
for cmd in "${commands[@]}"; do
  command -v "$cmd" >/dev/null 2>&1 || {
    echo "ERROR: required command not found: $cmd. Install it and rerun." >&2
    exit 2
  }
done

name=$(basename "$src" .typ)
if [[ -z "$out_dir" ]]; then
  out_dir="/tmp/make-slides-check-${name}-$$"
fi
mkdir -p "$out_dir"
pdf="$out_dir/preview.pdf"

if ! typst compile "$src" "$pdf" >"$out_dir/typst.log" 2>&1; then
  echo "FAIL compile: $src" >&2
  cat "$out_dir/typst.log" >&2
  exit 1
fi

pdfinfo "$pdf" >"$out_dir/info.txt"
pdffonts "$pdf" >"$out_dir/fonts.txt"
pdftotext -layout "$pdf" "$out_dir/slides.txt"

status=0
python3 - "$out_dir/info.txt" "$out_dir/fonts.txt" "$out_dir/slides.txt" "$aspect" "$max_words" <<'PY' || status=1
import re
import sys

info_path, fonts_path, text_path, aspect_s, max_words_s = sys.argv[1:6]
max_words = int(max_words_s)
try:
    aspect_w, aspect_h = (float(x) for x in aspect_s.split(":", 1))
    expected_ratio = aspect_w / aspect_h
except (ValueError, ZeroDivisionError):
    print(f"FAIL: invalid --aspect value: {aspect_s!r} (want W:H, e.g. 16:9)")
    sys.exit(1)

info = open(info_path, encoding="utf-8", errors="replace").read()
m = re.search(r"^Pages:\s+(\d+)", info, re.M)
pages = int(m.group(1)) if m else 0
if pages < 1:
    print("FAIL: PDF has no pages")
    sys.exit(1)

m = re.search(r"^Page size:\s+([\d.]+) x ([\d.]+) pts", info, re.M)
if not m:
    print("FAIL: could not read page size from pdfinfo")
    sys.exit(1)
width, height = float(m.group(1)), float(m.group(2))
ratio = width / height
if abs(ratio - expected_ratio) > expected_ratio * 0.02:
    print(
        f"FAIL: page aspect is {ratio:.3f} ({width:.1f} x {height:.1f} pt),"
        f" expected {aspect_s} ({expected_ratio:.3f})"
    )
    sys.exit(1)
print(f"INFO: pages={pages}; page size {width:.1f} x {height:.1f} pt; aspect {aspect_s}")

# pdffonts prints aligned columns; read the header to find the emb column.
font_lines = open(fonts_path, encoding="utf-8", errors="replace").read().splitlines()
if font_lines:
    header = font_lines[0]
    emb_col = header.find("emb")
    if emb_col >= 0:
        missing = []
        for line in font_lines[2:]:
            if len(line) <= emb_col + 2:
                continue
            if line[emb_col : emb_col + 3].strip().lower() == "no":
                missing.append(line.split()[0])
        if missing:
            print("FAIL: fonts not embedded: " + ", ".join(missing))
            sys.exit(1)
        print(f"INFO: fonts embedded ({max(len(font_lines) - 2, 0)} font rows)")

text = open(text_path, encoding="utf-8", errors="replace").read()
page_texts = text.split("\f")
if page_texts and not page_texts[-1].strip():
    page_texts.pop()
if len(page_texts) != pages:
    print(f"FAIL: pdftotext pages={len(page_texts)} differs from pdfinfo pages={pages}")
    sys.exit(1)

counts = []
for page in page_texts:
    words = re.findall(r"[A-Za-z0-9À-ÖØ-öø-ÿ][\w'’-]*", page)
    counts.append(len(words))

if counts:
    print(f"INFO: words per page (max {max_words if max_words else 'off'}): {counts}")
    if max_words:
        over = [(i + 1, n) for i, n in enumerate(counts) if n > max_words]
        for page_no, n in over:
            print(f"WARN: page {page_no} has {n} words (>{max_words}); inspect density")
        if over:
            print("WARN: dense pages found; split, cut, or show a visual instead of prose")
if max(counts, default=0) < 4:
    print("FAIL: every page looks empty or text extraction failed")
    sys.exit(1)
PY

if [[ $status -ne 0 ]]; then
  echo "RESULT: FAIL: $src"
  echo "ARTIFACTS: $out_dir"
  exit 1
fi

if [[ $render_images -eq 1 ]]; then
  pdftoppm -png -r "$ppi" "$pdf" "$out_dir/page" >/dev/null 2>&1 || {
    echo "FAIL: pdftoppm could not render pages" >&2
    echo "ARTIFACTS: $out_dir"
    exit 1
  }
  if command -v montage >/dev/null 2>&1; then
    pages=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')
    if [[ "${pages:-0}" -le 6 ]]; then
      cols=3
    else
      cols=4
    fi
    montage "$out_dir"/page-*.png -thumbnail 480x -tile "${cols}x" \
      -geometry +6+6 -background '#cbd5e1' "$out_dir/contact.png"
    echo "CONTACT: $out_dir/contact.png"
  else
    echo "INFO: ImageMagick montage not found; inspect page PNGs in $out_dir"
    ls "$out_dir"/page-*.png 2>/dev/null | head -20 || true
  fi
fi

echo "PDF: $out_dir/preview.pdf"
echo "ARTIFACTS: $out_dir"
echo "RESULT: PASS: $src"
