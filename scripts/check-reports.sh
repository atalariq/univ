#!/usr/bin/env bash
# Mengompilasi semua laporan Typst yang ter-track (report.typ dan report/main.typ,
# serta main.typ di folder pertemuan). Laporan yang memakai aset `.local`
# dilewati kalau asetnya tidak ada, misalnya di CI atau clone baru.
# Pemakaian: mise run reports
set -uo pipefail
cd "$(git rev-parse --show-toplevel)"

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
ok=0 skipped=0 failed=0

while IFS= read -r -d '' f; do
  if err=$(typst compile --root . "$f" "$out/report.pdf" 2>&1); then
    ok=$((ok + 1))
  elif grep -m1 '^error' <<<"$err" | grep -qE 'file not found .*\.local[./]'; then
    echo "dilewati (aset lokal tidak ada): $f"
    skipped=$((skipped + 1))
  else
    echo "GAGAL: $f" >&2
    grep -m1 -A1 '^error' <<<"$err" >&2
    failed=$((failed + 1))
  fi
done < <(git ls-files -z 'semester-*/report.typ' 'semester-*/main.typ')

echo "laporan: $ok ok, $skipped dilewati, $failed gagal"
[ "$failed" -eq 0 ]
