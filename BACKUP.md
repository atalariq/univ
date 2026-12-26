# Backup data internal

Repo ini publik. Berkas kuliah internal (materi dosen, soal ujian, rekaman,
screenshot, bank soal, `.env.local`) tidak boleh di-commit; berkas seperti itu
tinggal lokal dengan akhiran `.local` atau di `bank-soal.local/`. Jangan
mengandalkan `.git/info/exclude`: berkas itu tidak ikut ter-clone maupun
ter-backup.

Karena tidak ada di Git, berkas-berkas itu perlu backup terpisah.

## Strategi

- **restic** ke **Cloudflare R2** (bucket yang sama dengan backup host lain,
  prefix `kuliah`), terenkripsi client-side (AES-256) dan terdeduplikasi.
- **Bukan rclone sync**: `rclone sync` mencerminkan penghapusan dan tidak punya
  snapshot/retensi; rclone hanya cocok untuk menyalin repo restic ke disk
  eksternal (lapisan offline 3-2-1).
- Yang di-backup: path di `~/.config/kuliah-backup/paths` — default
  `/home/atalariq/Kuliah` (kecuali `.git`, `.direnv`, `.worktrees`, cache,
  `node_modules`) dan `/home/atalariq/Works/software-engineering/Books`
  (buku pihak ketiga 165 MB). Ini mencakup seluruh berkas `.local`,
  `bank-soal.local/`, `.env.local`, dan berkas ter-track (kecil).
- Retensi: harian 7, mingguan 4, bulanan 6. `check --read-data-subset=10%`
  setelah backup; `prune` terpisah (bulanan).
- Jadwal: systemd user timer harian `02:30` dengan `Persistent=true` dan
  `RandomizedDelaySec=30m` (laptop sering tidur; timer mengejar jadwal
  terlewat).

## Konfigurasi (di luar repo, mode 600)

`~/.config/kuliah-backup/`:

- `repository` — URL restic, `s3:https://<account>.r2.cloudflarestorage.com/backups/kuliah`
- `password` — password repositori restic (simpan salinan offline di
  password manager; kehilangan password = data tidak bisa dipulihkan)
- `env` — `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_DEFAULT_REGION=auto`
- `paths` — satu path absolut per baris yang di-backup (opsional; default repo ini)

Kredensial tidak pernah ditaruh di repo ini. Untuk mesin baru: pulihkan
kredensial R2 (token Object Read & Write, bucket `backups`), password restic,
dan age key sops milikmu, lalu jalankan restore.

## Perintah

```bash
bash scripts/backup-local.sh --help
bash scripts/backup-local.sh config-check
bash scripts/backup-local.sh run          # backup + check subset 10%
bash scripts/backup-local.sh snapshots
bash scripts/backup-local.sh restore-test # pulihkan ke /tmp dan verifikasi
bash scripts/backup-local.sh prune        # bulanan, setelah yakin
```

Di dev shell Nix, `restic` tersedia; di luar itu skrip memakai
`nix run nixpkgs#restic`.

## Jadwal

Unit systemd user tersedia sebagai salinan di `scripts/systemd/`. Pasang di
mesin (sekali):

```bash
mkdir -p ~/.config/systemd/user
cp scripts/systemd/kuliah-backup.{service,timer} ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now kuliah-backup.timer
systemctl --user start kuliah-backup.service   # backup manual sekarang
journalctl --user -u kuliah-backup.service -n 50
```

## 3-2-1

R2 menyediakan salinan off-site. Untuk lapisan kedua, salin repo restic (atau
jalankan backup terpisah) ke disk eksternal sesekali lalu lepaskan disknya
(offline rule). Uji restore minimal tiap kuartal dengan `restore-test`.
