#!/usr/bin/env bash
# Mengompres gambar: PNG lewat oxipng, JPEG lewat magick.
# Pemakaian: mise run images [berkas...]
# Tanpa argumen, yang diperiksa hanya gambar yang berubah/baru (belum di-commit)
# dan berkas gambar yang belum dilacak.
set -euo pipefail

targets=()
if [ $# -gt 0 ]; then
  targets=("$@")
else
  while IFS= read -r -d '' f; do targets+=("$f"); done < <(
    { git diff --name-only -z --diff-filter=AM HEAD -- '*.png' '*.jpg' '*.jpeg' 2>/dev/null
      git ls-files -z --others --exclude-standard -- '*.png' '*.jpg' '*.jpeg' 2>/dev/null
    }
  )
fi

if [ ${#targets[@]} -eq 0 ]; then
  echo "tidak ada gambar untuk dikompres"
  exit 0
fi

size_of() { wc -c < "$1"; }
before=0
after=0
failed=0
for f in "${targets[@]}"; do
  [ -f "$f" ] || continue
  size_before=$(size_of "$f")
  lower=$(printf '%s' "$f" | tr '[:upper:]' '[:lower:]')
  case "$lower" in
    *.png)
      if ! oxipng -q --strip safe --opt max "$f" >/dev/null 2>&1; then
        echo "gagal oxipng: $f" >&2
        failed=1
        continue
      fi
      ;;
    *.jpg | *.jpeg)
      if ! magick "$f" -strip -interlace Plane -quality 82 "$f" >/dev/null 2>&1; then
        echo "gagal magick: $f" >&2
        failed=1
        continue
      fi
      ;;
    *) continue ;;
  esac
  size_after=$(size_of "$f")
  before=$((before + size_before))
  after=$((after + size_after))
  printf '%-60s %6s -> %6s KB\n' "$(basename "$f")" "$((size_before / 1024))" "$((size_after / 1024))"
done

if [ "$before" -gt 0 ]; then
  printf '\ntotal %s KB -> %s KB\n' "$((before / 1024))" "$((after / 1024))"
fi
exit "$failed"
