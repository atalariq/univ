#!/usr/bin/env bash
# Backup data lokal/internal repo Kuliah ke repositori restic terenkripsi.
#
# Konfigurasi default (di luar repo, mode 600):
#   ~/.config/kuliah-backup/repository  -> URL repositori restic (s3:https://.../backups/kuliah)
#   ~/.config/kuliah-backup/password    -> password repositori restic
#   ~/.config/kuliah-backup/env         -> AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, AWS_DEFAULT_REGION
# Override direktori: KULIAH_BACKUP_CONFIG=/path
#
# Subperintah: run (default), dry-run, init, snapshots, check, prune,
#              restore-test, config-check, --help

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CONFIG_DIR="${KULIAH_BACKUP_CONFIG:-$HOME/.config/kuliah-backup}"

usage() {
    cat <<'USAGE_TEXT'
Pemakaian: backup-local.sh <perintah> [opsi]

Perintah:
  run            Backup sekarang lalu check --read-data-subset=10%
  dry-run        Tampilkan apa yang akan di-backup tanpa mengunggah
  init           Inisialisasi repositori restic baru
  snapshots      Daftar snapshot
  check          restic check --read-data-subset=10%
  prune          forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 lalu prune
  restore-test   Pulihkan snapshot terbaru ke direktori sementara dan verifikasi
  config-check   Pastikan berkas konfigurasi ada dan 600
  -h, --help     Bantuan ini

Konfigurasi: ~/.config/kuliah-backup/{repository,password,env} (mode 600).
Semua data dienkripsi client-side oleh restic sebelum dikirim ke R2.
USAGE_TEXT
}

die() { echo "ERROR: $*" >&2; exit 1; }

# restic dari PATH, atau lewat nix kalau belum terpasang
if command -v restic >/dev/null 2>&1; then
    restic() { command restic "$@"; }
else
    command -v nix >/dev/null 2>&1 || die "restic tidak ditemukan dan nix tidak tersedia"
    restic() { nix run nixpkgs#restic -- "$@"; }
fi

load_config() {
    local repo_file="$CONFIG_DIR/repository"
    local pass_file="$CONFIG_DIR/password"
    local env_file="$CONFIG_DIR/env"

    [[ -f "$repo_file" ]] || die "tidak ada $repo_file (jalankan: backup-local.sh config-check)"
    [[ -f "$pass_file" ]] || die "tidak ada $pass_file"
    [[ -f "$env_file" ]] || die "tidak ada $env_file"
    chmod 700 "$CONFIG_DIR" 2>/dev/null || true
    local mode
    mode="$(stat -c '%a' "$env_file" 2>/dev/null || echo '?')"
    [[ "$mode" == "600" ]] || echo "PERINGATAN: mode $env_file $mode, seharusnya 600" >&2

    set -a
    # shellcheck disable=SC1090
    . "$env_file"
    set +a
}

run_restic() {
    restic --repository-file "$CONFIG_DIR/repository" --password-file "$CONFIG_DIR/password" "$@"
}

backup_paths() {
    local pf="$CONFIG_DIR/paths"
    if [[ -f "$pf" ]]; then
        grep -v '^[[:space:]]*#' "$pf" | grep -v '^[[:space:]]*$'
    else
        printf '%s\n' "$REPO_ROOT"
    fi
}

backup_args() {
    printf '%s\n' \
        --tag kuliah-local --host "$(hostname)" \
        --exclude "$REPO_ROOT/.git" \
        --exclude "$REPO_ROOT/.direnv" \
        --exclude "$REPO_ROOT/.worktrees" \
        --exclude "$REPO_ROOT/.ruff_cache" \
        --exclude "$REPO_ROOT/.rumdl_cache" \
        --exclude "node_modules" \
        --exclude "__pycache__" \
        --exclude "*.pyc"
}

cmd_run() {
    load_config
    mapfile -t extra < <(backup_args)
    mapfile -t paths < <(backup_paths)
    run_restic backup "${extra[@]}" "$@" "${paths[@]}"
    run_restic check --read-data-subset=10%
}

cmd_dry() {
    load_config
    mapfile -t extra < <(backup_args)
    mapfile -t paths < <(backup_paths)
    run_restic backup --dry-run --verbose "${extra[@]}" "$@" "${paths[@]}" | tail -30
}

cmd_config_check() {
    local repo_file="$CONFIG_DIR/repository" pass_file="$CONFIG_DIR/password" env_file="$CONFIG_DIR/env"
    [[ -d "$CONFIG_DIR" ]] || die "tidak ada $CONFIG_DIR"
    [[ -s "$repo_file" ]] || die "repository kosong/tidak ada"
    [[ -s "$pass_file" ]] || die "password kosong/tidak ada"
    [[ -s "$env_file" ]] || die "env kosong/tidak ada"
    for f in "$repo_file" "$pass_file" "$env_file"; do
        chmod 600 "$f"
    done
    echo "config ok: $CONFIG_DIR (repository, password, env mode 600)"
}

case "${1:-run}" in
    -h|--help) usage ;;
    run) shift || true; cmd_run "$@" ;;
    dry-run) shift || true; cmd_dry "$@" ;;
    init) load_config; shift || true; run_restic init "$@" ;;
    snapshots) load_config; shift || true; run_restic snapshots "$@" ;;
    check) load_config; shift || true; run_restic check --read-data-subset=10% "$@" ;;
    prune)
        load_config; shift || true
        run_restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune "$@"
        run_restic check --read-data-subset=10%
        ;;
    restore-test)
        load_config; shift || true
        target="$(mktemp -d "${TMPDIR:-/tmp}/kuliah-restore.XXXXXX")"
        echo "restore target: $target"
        run_restic restore latest --target "$target" "$@"
        restored="$target$REPO_ROOT"
        [[ -d "$restored" ]] || restored="$target"
        total_restored=$(find "$target" -type f | wc -l)
        echo "files restored: $total_restored"
        for p in $(backup_paths); do
            [[ -e "$p" ]] || continue
            if [[ -e "$target$p" ]]; then echo "present: $p"; else echo "MISSING: $p"; fi
        done
        for check in ".env.local" "bank-soal.local"; do
            if [[ -e "$REPO_ROOT/$check" ]]; then
                [[ -e "$target$REPO_ROOT/$check" ]] && echo "present: $REPO_ROOT/$check" || echo "MISSING: $REPO_ROOT/$check"
            fi
        done
        echo "sample listing:"
        find "$restored" -maxdepth 2 -type f | head -5
        echo "hapus manual setelah verifikasi: $target"
        ;;
    config-check) cmd_config_check ;;
    *) echo "Perintah tidak dikenal: $1" >&2; usage; exit 2 ;;
esac
