#!/usr/bin/env bash
# Local shell-first PDF deck audit helper for read-only research workflows.
# Requires: bash; optional poppler-utils (pdfinfo, pdffonts, pdftotext, pdftoppm)
# and python3 (for per-page word counts).
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: audit-deck.sh [options] <pdf-path>

Inspect a compiled PDF slide deck with local poppler-utils and emit a
deterministic Markdown audit report (metadata, fonts, text preview, optional
PNG renders) suitable for read-only research subagents.

Options:
  --render               Render pages to PNG via pdftoppm (-png -r 150)
  --render-dir DIR       Output directory for rendered PNGs
                         (default: /tmp/deck-audit-<basename>)
  --preview-lines N      Number of lines to include from pdftotext (default: 40)
  -h, --help             Show this help and exit

Missing poppler tools are reported gracefully with a Nix hint instead of
aborting the report.
EOF
}

render=0
render_dir=""
preview_lines=40
positional=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --render)
      render=1
      shift
      ;;
    --render-dir)
      [[ $# -ge 2 ]] || { echo "ERROR: --render-dir requires a directory path" >&2; exit 2; }
      render_dir=$2
      shift 2
      ;;
    --preview-lines)
      [[ $# -ge 2 ]] || { echo "ERROR: --preview-lines requires an integer" >&2; exit 2; }
      preview_lines=$2
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      while [[ $# -gt 0 ]]; do
        positional+=("$1")
        shift
      done
      break
      ;;
    -*)
      echo "ERROR: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      positional+=("$1")
      shift
      ;;
  esac
done

if [[ ${#positional[@]} -ne 1 ]]; then
  usage >&2
  exit 2
fi

pdf_path=${positional[0]}
if [[ ! -f "$pdf_path" ]]; then
  echo "ERROR: PDF file not found: $pdf_path" >&2
  exit 1
fi

if [[ ! "$preview_lines" =~ ^[0-9]+$ ]]; then
  echo "ERROR: --preview-lines must be a non-negative integer" >&2
  exit 2
fi

base_name=$(basename "$pdf_path")
stem=${base_name%.*}
if [[ -z "$render_dir" ]]; then
  render_dir="/tmp/deck-audit-${stem}"
fi

has_poppler_tool() {
  local tool=$1
  command -v "$tool" >/dev/null 2>&1 && "$tool" -v >/dev/null 2>&1
}

missing_hint() {
  local tool=$1
  echo "MISSING: \`${tool}\` is not available in this environment."
  echo "Hint: \`nix run nixpkgs#poppler-utils -- ${tool} \"${pdf_path}\"\`"
}

echo "# Deck Audit: ${base_name}"
echo
echo "- Source: \`${pdf_path}\`"
echo "- Preview lines: ${preview_lines}"
if [[ $render -eq 1 ]]; then
  echo "- Render PNGs: enabled (\`${render_dir}\`)"
else
  echo "- Render PNGs: disabled (pass \`--render\` to export PNGs at 150 DPI)"
fi

echo
echo "## PDF Info (\`pdfinfo\`)"
echo
if has_poppler_tool pdfinfo; then
  echo '```text'
  if ! pdfinfo "$pdf_path" 2>&1; then
    echo "ERROR: pdfinfo failed (corrupt or encrypted PDF?)"
  fi
  echo '```'
else
  missing_hint pdfinfo
fi

echo
echo "## Fonts (\`pdffonts\`)"
echo
if has_poppler_tool pdffonts; then
  echo '```text'
  if ! pdffonts "$pdf_path" 2>&1; then
    echo "ERROR: pdffonts failed (corrupt or encrypted PDF?)"
  fi
  echo '```'
else
  missing_hint pdffonts
fi

echo
echo "## Text Preview (\`pdftotext\`, first ${preview_lines} lines)"
echo
if has_poppler_tool pdftotext; then
  tmp_txt=$(mktemp)
  trap 'rm -f "$tmp_txt"' EXIT
  if ! pdftotext -layout "$pdf_path" "$tmp_txt" 2>&1; then
    echo "ERROR: pdftotext failed (corrupt or encrypted PDF?)"
  else
    total_lines=$(wc -l < "$tmp_txt" | tr -d ' ')
    echo "- Extracted lines: ${total_lines}"
    if command -v python3 >/dev/null 2>&1; then
      python3 - "$tmp_txt" <<'PY'
import re
import sys
from pathlib import Path

text = Path(sys.argv[1]).read_text(encoding="utf-8", errors="replace")
pages = text.split("\f")
if pages and not pages[-1].strip():
    pages.pop()
counts = [
    len(re.findall(r"[A-Za-z0-9À-ÖØ-öø-ÿ][\w'’-]*", p))
    for p in pages
]
print(f"- Pages in text extract: {len(pages)}")
print(f"- Words per page: {counts}")
PY
    fi
    echo
    if [[ "$preview_lines" -gt 0 ]]; then
      echo '```text'
      head -n "$preview_lines" "$tmp_txt"
      echo '```'
    fi
  fi
else
  missing_hint pdftotext
fi

if [[ $render -eq 1 ]]; then
  echo
  echo "## Rendered Pages (\`pdftoppm -png -r 150\`)"
  echo
  if has_poppler_tool pdftoppm; then
    mkdir -p "$render_dir"
    run_dir=$(mktemp -d "${render_dir}/run-XXXXXX")
    if ! pdftoppm -png -r 150 "$pdf_path" "${run_dir}/page" 2>&1; then
      rmdir "$run_dir" 2>/dev/null || true
      echo "ERROR: pdftoppm failed (corrupt or encrypted PDF?)"
    else
      echo "- Output directory: \`${run_dir}\`"
      for img in "${run_dir}"/page-*.png; do
        [[ -e "$img" ]] || continue
        echo "- \`${img}\`"
      done
    fi
  else
    missing_hint pdftoppm
  fi
fi
