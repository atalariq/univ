#!/usr/bin/env bash
# new-laporan.sh — scaffold folder laporan praktikum baru (Typst lab-report 0.5.0)
# Usage: ./new-laporan.sh [nama-folder]
# Example: ./new-laporan.sh "pertemuan-8-bootstrap"
#
# Auto-detects TEMPLATE_DIR from script location.

set -euo pipefail

# ── Config ────────────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="${TEMPLATE_DIR:-"$SCRIPT_DIR/../templates"}"

# ── Colors ────────────────────────────────────────────────────────────────────

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

ok()   { echo -e "${GREEN}✓${RESET} $*"; }
info() { echo -e "${CYAN}→${RESET} $*"; }
warn() { echo -e "${YELLOW}!${RESET} $*"; }
die()  { echo -e "${RED}✗ ERROR:${RESET} $*" >&2; exit 1; }

# ── Validate template ─────────────────────────────────────────────────────────

[[ -d "$TEMPLATE_DIR" ]] || die "Template dir not found: $TEMPLATE_DIR"
[[ -f "$TEMPLATE_DIR/report.typ" ]] || die "Template report.typ not found in $TEMPLATE_DIR"
[[ -f "$TEMPLATE_DIR/references.yaml" ]] || die "Template references.yaml not found in $TEMPLATE_DIR"

# ── CLI args ──────────────────────────────────────────────────────────────────

usage() {
    cat <<'USAGE_TEXT'
Pemakaian: new-laporan.sh [opsi] [nama-folder]

Opsi metadata (bila tak diberikan, ditanyakan; bila stdin bukan TTY, dibaca per baris):
  --author NAMA        --id NIM           --class KELAS
  --course NAMA        --course-code KODE --lecturer NAMA
  --meeting N          --title JUDUL
  -h, --help
USAGE_TEXT
}

FOLDER_NAME=""
META_AUTHOR="" META_ID="" META_CLASS="" META_COURSE=""
META_COURSE_CODE="" META_LECTURER="" META_MEETING="" META_TITLE=""
while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help) usage; exit 0 ;;
        --author) META_AUTHOR="$2"; shift 2 ;;
        --id) META_ID="$2"; shift 2 ;;
        --class) META_CLASS="$2"; shift 2 ;;
        --course) META_COURSE="$2"; shift 2 ;;
        --course-code) META_COURSE_CODE="$2"; shift 2 ;;
        --lecturer) META_LECTURER="$2"; shift 2 ;;
        --meeting) META_MEETING="$2"; shift 2 ;;
        --title) META_TITLE="$2"; shift 2 ;;
        -*) die "opsi tidak dikenal: $1 (pakai --help)" ;;
        *) [[ -z "$FOLDER_NAME" ]] || die "argumen berlebih: $1"; FOLDER_NAME="$1"; shift ;;
    esac
done

if [[ -z "$FOLDER_NAME" ]]; then
    if [[ -t 0 ]]; then
        echo -e "${BOLD}Nama folder laporan:${RESET}"
        echo -e "${CYAN}(contoh: pertemuan-8-bootstrap)${RESET}"
        read -r FOLDER_NAME
    else
        die "nama folder wajib diberikan (pakai --help untuk bantuan)"
    fi
fi

[[ -n "$FOLDER_NAME" ]] || die "Nama folder tidak boleh kosong."
[[ -d "$FOLDER_NAME" ]] && die "Folder '$FOLDER_NAME' sudah ada."

# ── Metadata ──────────────────────────────────────────────────────────────────

echo ""
echo -e "${BOLD}Isi metadata laporan (kosongkan jika belum tahu):${RESET}"
echo ""

prompt() {
    local label="$1"
    local var_name="$2"
    local default="${3:-}"
    local current="${!var_name:-}"
    if [[ -n "$current" ]]; then
        return 0
    fi
    local display_default=""
    [[ -n "$default" ]] && display_default=" [${default}]"
    local value=""
    if [[ -t 0 ]]; then
        read -r -p "  $label$display_default: " value
    else
        IFS= read -r value || value=""
    fi
    printf -v "$var_name" '%s' "${value:-$default}"
}

prompt "Nama lengkap" META_AUTHOR "Atalariq Barra Hadinugraha"
prompt "NIM" META_ID "25/557554/SV/26192"
prompt "Kelas" META_CLASS "B2"
prompt "Nama matkul" META_COURSE
prompt "Kode matkul" META_COURSE_CODE
prompt "Nama dosen" META_LECTURER
prompt "Pertemuan ke-" META_MEETING
prompt "Judul praktikum" META_TITLE

# ── Scaffold ──────────────────────────────────────────────────────────────────

echo ""
info "Membuat folder: $FOLDER_NAME/"

mkdir -p "$FOLDER_NAME/assets"
mkdir -p "$FOLDER_NAME/src"

# Copy logo if exists
if [[ -f "$TEMPLATE_DIR/assets/logo.png" ]]; then
    cp "$TEMPLATE_DIR/assets/logo.png" "$FOLDER_NAME/assets/logo.png"
    ok "assets/logo.png"
else
    warn "logo.png tidak ditemukan di template, skip."
fi

# Copy references.yaml
cp "$TEMPLATE_DIR/references.yaml" "$FOLDER_NAME/references.yaml"
ok "references.yaml"

# Generate report.typ with metadata injected
YEAR=$(date +%Y)
esc() { printf '%s' "$1" | sed -e 's/[\\&|]/\\&/g'; }

sed \
    -e "s|author: \"…\"|author: \"$(esc "${META_AUTHOR}")\"|g" \
    -e "s|id: \"…\"|id: \"$(esc "${META_ID}")\"|g" \
    -e "s|class: \"…\"|class: \"$(esc "${META_CLASS}")\"|g" \
    -e "s|course: \"…\"|course: \"$(esc "${META_COURSE}")\"|g" \
    -e "s|course-code: \"…\"|course-code: \"$(esc "${META_COURSE_CODE}")\"|g" \
    -e "s|lecturer: \"…\"|lecturer: \"$(esc "${META_LECTURER}")\"|g" \
    -e "s|meeting: \"…\"|meeting: \"$(esc "${META_MEETING}")\"|g" \
    -e "s|title: \"…\"|title: \"$(esc "${META_TITLE}")\"|g" \
    -e "s|year: [0-9]\\{4\\}|year: ${YEAR}|g" \
    "$TEMPLATE_DIR/report.typ" > "$FOLDER_NAME/report.typ"

ok "report.typ (metadata injected)"

# ── Summary ───────────────────────────────────────────────────────────────────

echo ""
echo -e "${BOLD}Struktur yang dibuat:${RESET}"
find "$FOLDER_NAME" | sort | sed 's|[^/]*/|  |g'

echo ""
echo -e "${GREEN}${BOLD}Selesai!${RESET} Mulai ngerjain laporan dengan:"
echo ""
echo -e "  ${CYAN}cd $FOLDER_NAME${RESET}"
echo ""
echo -e "Lalu minta agent: ${BOLD}\"tulis laporan ini\"${RESET} atau ${BOLD}\"buat draft laporan dari source code ini\"${RESET}"
