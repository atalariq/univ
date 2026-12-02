# Praktikum Pemrograman Web Lanjut

Folder `ppwl-praktikum-pemrograman-web-lanjut`, semester 3.

## Overview

Praktikum ini membangun aplikasi web dinamis dengan Laravel di atas MySQL, mengikuti pola MVC. Satu proyek portofolio dipakai lintas pertemuan dengan branch terpisah per pertemuan, sedangkan kodenya tinggal di repository lain sesuai `AGENTS.md` mata kuliah ini. Folder pertemuan memuat catatan, laporan Typst, aset tangkapan layar, dan modul dari dosen.

Urutan materinya: instalasi Laravel (p02), CRUD PHP tanpa framework (p03), routing dan view Blade (p04), controller dan model (p05), CRUD Laravel (p06), Eloquent ORM (p07), seeder dan pagination (p08), authentication dan middleware (p09), dashboard dengan unggah berkas dan galeri (p10), search, filter, dan sorting (p11), REST API dengan rate limit (p12), cache dan queue (p13), lalu testing dan deployment (p14). p03 menyimpan kode PHP mentah di `src/`, pertemuan lain menyimpan kode di repo terpisah.

Materi dosen dikumpulkan di `00-materials.local/` dalam bentuk modul dan slide dari pertemuan 2 sampai 14. Beberapa berkas di sana salinan identik dengan `module.local.pdf` di folder pertemuan, terlihat dari hash yang sama. `00-compendium/` adalah proyek Typst terpisah berisi kompendium catatan praktikum.

## Pertemuan

| Nomor | Topik | Status | Tanggal |
| --- | --- | --- | --- |
| 2 | Instalasi Laravel | catatan | 2026-09-03 iirc |
| 3 | CRUD PHP | catatan | 2026-09-02 iirc |
| 4 | Routing dan view Blade | catatan | 2026-09-15 iirc |
| 5 | Controller dan model | catatan | 2026-09-16 iirc |
| 6 | CRUD Laravel | catatan | 2026-09-27 iirc |
| 7 | Eloquent ORM | catatan | 2026-10-06 iirc |
| 8 | Seeder dan pagination | catatan | 2026-10-27 iirc |
| 9 | Authentication dan middleware | catatan | 2026-10-29 iirc |
| 10 | Dashboard, unggah berkas, dan galeri | catatan | 2026-11-03 iirc |
| 11 | Search, filter, dan sorting | catatan | 2026-11-12 iirc |
| 12 | REST API dan rate limit | catatan | 2026-11-17 iirc |
| 13 | Cache dan queue | catatan | 2026-11-26 iirc |
| 14 | Testing dan deployment | catatan | 2026-12-03 iirc |

## Materi

Isi `00-materials.local/`:

- `p2-instalasi-laravel.module.pdf`: modul instalasi Laravel.
- `p3-crud_php-laravel_intro.module.pdf`: modul CRUD PHP dan pengantar Laravel.
- `p4-routing-dan-view.slide.pdf`: slide routing dan view.
- `p5-controller-dan-model.module.pdf`: modul controller dan model.
- `p6-crud.slide.pdf`: slide CRUD Laravel.
- `p7-eloquent-orm.slide.pdf`: slide Eloquent ORM.
- `p8-seeder-pagination.slide.pdf`: slide seeder dan pagination.
- `p9-auth.module.pdf`: modul autentikasi.
- `p9-auth.slide.pdf`: slide autentikasi.
- `p9-authentication.slide.pdf`: slide autentikasi versi lain.
- `p9-authentication-middleware.slide.pdf`: slide autentikasi dan middleware.
- `p9-middleware-rbac.module.pdf`: modul middleware dan RBAC.
- `p10-auth.slide.pdf`: slide autentikasi untuk pertemuan 10.
- `p10-auth_login.module.pdf`: modul login.
- `p10-file_upload.module.pdf`: modul unggah berkas.
- `p11-export_import.module.pdf`: modul export dan import data.
- `p12-email-notification-queue.module.pdf`: modul email notification dan queue.
- `p12-restful-api.module.pdf`: modul RESTful API.
- `p13-api.module.pdf`: modul API.
- `p14-deployment.module.pdf`: modul deployment.
- `p14-deployment-docker-ci_cd.module.pdf`: modul deployment dengan Docker dan CI/CD.

## Artefak

- `summary.typ`: ringkasan praktikum lintas pertemuan. Hasil PDF dikompilasi
  secara lokal dan tidak di-commit.
- `00-compendium/RINGKASAN.md` dan `ringkasan.pdf`: tanya-jawab singkat untuk
  review dan pertanyaan asprak.
- `p14-testing-deployment/QUESTIONS.md`: daftar pertanyaan P14, Laravel Rust,
  industri, AI, dan semester 4.

## Status

Dari 13 pertemuan, semuanya sudah punya catatan. Pertemuan 7 tidak punya slot submission, jadi hanya berisi catatan dan tugas.

