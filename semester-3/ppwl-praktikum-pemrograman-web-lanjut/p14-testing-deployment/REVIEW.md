# Handoff Laporan P14 — Testing dan Deployment

**Status: selesai 3 Desember 2026.** Laporan, kode, dan pipeline sudah
diperbarui. Dokumen ini mencatat apa yang berubah, bukti yang dipakai, dan
apa yang belum dikerjakan.

## Acuan

- Berkas laporan: `report.typ`, `references.yaml`, `diagrams.typ`, `assets/`.
- Kode: `code/` branch `pertemuan14`, commit `aa9c836`.
- Modul: `module.local.pdf`, Bagian A dan B1–B13. Tugas: `TASK.md`.
- PDF final: 16 halaman, SHA-256
  `3ff7dc87b92e8ce2630a0b9628b17ef8e1548b84d2412330592c2ab03cf2a452`.
- Artifact: `artifacts/PPWL-B2-P14-557554-AtalariqBarraHadinugraha.pdf`,
  hash sama dengan `report.pdf`.

## Yang berubah

### Kode

| Commit | Isi |
|---|---|
| `183d57e` | PHP statis 8.5.8 dan Composer 2.11.3 lewat `scripts/install-php.sh`, dipin sha256. `scripts/doctor.php` dan `tests/bootstrap.php` memeriksa GD/JPEG sebelum test. |
| `7696541` | Laravel Boost; `composer audit` bersih setelah `laravel/framework` 13.45.0, CommonMark 2.10.11, Symfony 8.2. |
| `ba43c20` | `Dockerfile` mengompilasi empat ekstensi dalam satu pass `-j"$(nproc)"`. |
| `afa0c9f` | Migrasi `repository_url` nullable dan regression test. |
| `dc55c12` | `.gitlab-ci.yml` dengan job `test` dan `compose:validate`. |
| `47171ba` | README ditulis ulang untuk pembaca; CHANGELOG diperbarui. |
| `0e02ba7` | `phpunit.xml` menetapkan `APP_KEY`; `tests/TestCase.php` memanggil `withoutVite()`. Job `test` menyalin `.env.example`. |

### Laporan

- Versi lingkungan: PHP 8.5.8 statis (lokal), PHP 8.5.13 (container), Laravel
  13.45.0, Node 24.21.0, Docker 29.9.3, Compose 5.7.1.
- Suite: 116 test, 482 assertion, 18,36 detik. Tabel sebaran diperbarui.
- Bagian baru 3.3: lingkungan uji yang reproducible, termasuk pesan galat asli,
  uji negatif `disable_functions=imagejpeg`, serta ketergantungan `.env` dan
  `public/build` yang dilepas lewat `APP_KEY` dan `withoutVite()`.
- Bagian baru 3.7, 3.8, 3.9: build image berhasil (183 detik), verifikasi stack,
  dan bug `repository_url` yang ditemukan saat verifikasi.
- Bagian baru 3.10: pipeline GitLab, dengan diagram alur.
- Tabel 4 diisi status nyata, bukan `Belum`.
- Penutup dan Saran ditulis ulang.
- Lampiran ditambah batas rate limit API dan daftar advisory sebelum pembaruan.
- Sitasi dan URL `repo_p14` memakai commit `aa9c8368a81c7cdf1356a478885ff46ba5affaed`.

### Aset

`assets/prod-home.png`, `prod-admin-dashboard.png`, `prod-login.png`,
`prod-dashboard.png`, `prod-projects-list.png`. Yang dipakai di laporan:
homepage dan dashboard admin.

## Bukti pengukuran

- `mise run test` → 116 passed, 482 assertions, 18.36s, PHP 8.5.8.
- `mise run doctor` → semua pemeriksaan lulus, `gd: JPEG ok`, `gd: imagejpeg ok`.
- `docker compose -p ppwl-prod -f compose.prod.yaml build` → 183 detik build
  pertama, 70 detik setelah `composer.lock` berubah.
- `docker compose ps` → `app Up`, `db Up (healthy)`, `queue Up`.
- Endpoint: `/` 200, `/projects` 200, `/login` 200, `/api/projects` JSON,
  `/storage/projects/dotfiles/thumbnail.jpg` 200, `/.env` 403,
  `/halaman-yang-tidak-ada` 404.
- Rate limit API: 59 request 200 lalu 3 request 429 dalam 62 request.
- Rate limit kontak: request ke-4 menghasilkan 429.
- Queue: `SendContactNotification` RUNNING lalu DONE 3s; `jobs` 0, `failed_jobs` 0.
- `composer audit` → tidak ada advisory.
- Clone baru di `/tmp`: `mise install`, `mise run php:install`, `composer install`,
  `mise run doctor`, dan `php artisan test` menghasilkan 116 test lulus tanpa
  `public/build` dan tanpa `.env` buatan tangan.

## Sisa

- Pipeline GitLab `#3146652708` (commit `aa9c836`) lulus: `test` 01m52s,
  `compose:validate` 00m13s. Setelah `main` disamakan, pipeline `#3146912535`
  juga lulus dengan commit yang sama. Pipeline pertama (`#3146635018`) gagal karena
  `pdo_mysql` tidak dipasang di job `test`; `scripts/doctor.php` yang
  menghentikannya.
- Stack production dan dev sudah dihentikan dengan `docker compose ... down`
  tanpa `-v`. Volume `ppwl-prod_db-data`, `ppwl-prod_app-storage`, dan
  `ppwl-dev_db-data` utuh, jadi `up -d` langsung jalan tanpa seeder ulang.
- Database production lokal masih memuat 12 proyek hasil seeder.
- `storage/logs` tidak berada di volume. Log hilang saat container diganti;
  `LOG_CHANNEL=stderr` menutup kebutuhan itu lewat `docker compose logs`.
- Task Aven untuk `dotfiles`: `DOT-QRXP` (deklarasikan `programs.nix-ld.enable`
  secara eksplisit), `DOT-NDAS` (`pkgs.php85` sebagai fallback offline), dan
  `DOT-0MQ7` (dev shell dengan `make autoconf bison re2c`).
- Branch `main` sudah di-fast-forward ke `aa9c836` dan di-push ke GitHub dan
  GitLab, sehingga `main` dan `pertemuan14` menunjuk commit yang sama.
