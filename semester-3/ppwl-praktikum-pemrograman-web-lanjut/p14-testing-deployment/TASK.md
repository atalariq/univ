# Tugas — Pertemuan 14: Testing dan Deployment

Sumber otoritatif: `module.local.pdf`, Bagian A (Testing) dan Bagian B
(Production, B1–B13).

## Cakupan

1. Menjelaskan peran feature test, `phpunit.xml`, `RefreshDatabase`, dan factory.
2. Menjalankan suite feature test proyek dan mencatat jumlah test, assertion,
   serta durasi.
3. Menjelaskan perbedaan development dan production: `APP_DEBUG`, document root,
   aset, dan queue worker.
4. Meninjau Dockerfile multi-stage dan `compose.prod.yaml` (app, queue, db,
   volume, healthcheck).
5. Menjalankan stack production lokal, lalu memverifikasi homepage, API, queue,
   dan log.
6. Menulis laporan praktikum yang memuat bukti perintah dan hasilnya.

## Adaptasi proyek

- Modul memakai Apache/PHP 8.3/GitLab/port 8012; proyek memakai
  nginx+php-fpm/PHP 8.5/GitHub/port 8080.
- Modul meminta container `queue`; proyek menambahkannya pada
  `compose.prod.yaml`.
- Factory domain belum dipakai; test memakai helper privat dan `UserFactory`.
  Perbedaan ini dijelaskan di laporan.

## Keluaran

- `report.typ` dan `report.pdf` (paper, `lab-report 5.0.0`).
- Aset screenshot/log secukupnya.
- Laporan disalin ke `artifacts/PPWL-B2-P14-557554-AtalariqBarraHadinugraha.pdf`.
