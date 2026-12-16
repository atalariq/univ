#!/usr/bin/env bash
# Membuat folder pertemuan baru beserta NOTES.md.
# Pemakaian: mise run new-session <folder-matkul> <nomor> <topik>
set -euo pipefail

if [ $# -lt 3 ]; then
  echo "pemakaian: new-session <folder-matkul> <nomor> <topik>" >&2
  echo "contoh:    new-session semester-3/ppwl-... 13 deployment" >&2
  exit 1
fi

course="$1"
number="$2"
topic="$3"

if [ ! -d "$course" ]; then
  echo "folder mata kuliah tidak ada: $course" >&2
  exit 1
fi

case "$number" in
  ''|*[!0-9]*) echo "nomor pertemuan harus angka 1-99: $number" >&2; exit 1 ;;
esac
num=$((10#$number))
if [ "$num" -lt 1 ] || [ "$num" -gt 99 ]; then
  echo "nomor pertemuan harus 1-99: $number" >&2
  exit 1
fi
slug=$(printf '%s' "$topic" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd 'a-z0-9-')
[ -n "$slug" ] || { echo "topik tidak menghasilkan slug yang valid: $topic" >&2; exit 1; }
dir=$(printf '%s/p%02d-%s' "$course" "$num" "$slug")

if [ -e "$dir" ]; then
  echo "sudah ada: $dir" >&2
  exit 1
fi

mkdir "$dir"
printf '# Pertemuan %s: %s\n\n> Catatan belum ditulis.\n' "$number" "$topic" > "$dir/NOTES.md"
echo "dibuat: $dir"
