# Review Laporan P13 — Cache dan Queue

**Status: direvisi 3 Desember 2026.** Temuan di bawah sudah ditutup pada
`report.typ`, PDF final, dan kode `pertemuan13`. Dokumen ini disimpan sebagai
catatan review.

## Acuan

- Berkas yang direview: `report.typ`, `references.yaml`, `diagrams.typ`, `assets/`.
- Kode: branch `pertemuan13`, commit `ebb1a5a`.
- Pengukuran query: commit `17fe485`, sebelum perbaikan invalidasi teknologi;
  skrip `database/scripts/measure-queries.php` dengan `SESSION_DRIVER=file`.
- PDF final: 18 halaman; artifact `PPWL-B2-P13-557554-AtalariqBarraHadinugraha.pdf`
  memiliki hash SHA-256 yang sama dengan `report.pdf`.

## Yang diperbaiki

| Lokasi | Temuan | Perbaikan |
|---|---|---|
| `app/Http/Controllers/TechnologyController.php` | `update`, `quickUpdate`, `bulk`, dan `destroy` tidak menghapus `portfolio.featured`, padahal card unggulan menampilkan nama teknologi. | `PortfolioCache::forget(FEATURED)` ditambahkan pada empat jalur tulis. |
| `tests/Feature/PortfolioCacheTest.php` | Belum ada test untuk invalidasi teknologi. | Dua test baru: update dan delete teknologi menghapus cache featured. Suite menjadi 115 test, 477 assertion. |
| `report.typ` Tabel 5 dan 3.5 | Matriks invalidasi tidak memuat `technologies`; klaim “setiap jalur tulis” tidak benar. | Baris `technologies` ditambahkan dan narasi diperbarui. |
| `report.typ` 3.1 | Versi PHP 8.4.26/Node 24.22.3 tidak dijelaskan terhadap pin `.mise.toml` 8.5.12/24.21.0. | Ditambahkan keterangan bahwa pengujian memakai lingkungan Nix; pin repositori tetap 8.5.12/24.21.0. |
| `database/scripts/measure-queries.php` | Angka Lampiran tidak punya skrip yang bisa dijalankan. | Skrip ditambahkan; `SESSION_DRIVER=file` didokumentasikan; outputnya cocok dengan Lampiran. |
| `report.typ` block `queue:work` dan log | Output terminal memakai nomor baris. | Keduanya memakai `file: "terminal"` tanpa nomor. |
| `report.typ` sitasi | SHA pendek `17fe485`. | Sitasi dan URL memakai SHA penuh `ebb1a5a091366724e84d669ce4be855611f2000c`; pengukuran tetap menyebut `17fe485`. |
| `report.typ` 3.13 | Menyebut “Modul memakai Laravel 12…”. | Ditulis ulang sebagai penjelasan proyek, tanpa referensi modul. |
| `report.typ` 3.8 | Klaim “0,12 detik” tanpa perintah/output. | Angka dihapus; diganti “response kembali tanpa menunggu job”. |
| `report.typ` Gambar 3–5 | Lebar 92%/84%, di atas pedoman 70–80%. | Gambar 3–4 menjadi 80%, Gambar 5 menjadi 78%. |
| `report.typ` 3.12, 4.1, Tabel 6 | Jumlah test lama 113/470 dan 13 test baru. | Menjadi 115/477 dan 15 test baru; Tabel 6 memuat invalidasi technology. |

## Verifikasi

- Suite: **115 passed (477 assertions)**, 16,61 s, PHP 8.4.26, SQLite in-memory.
- Skrip pengukuran: output `database/scripts/measure-queries.php` sama dengan
  Lampiran (home 7/2, about 5/3, experience 3/1, education 3/1, projects 9/7).
- PDF: 18 halaman, compile Typst 0.15.1 tanpa warning.
- Artifact: SHA-256 `579e0b9c6d68c16d72527dc27fdcced9a86246b624e85a7de1b2a5ca30193029`.
- Semua halaman dirender dan diperiksa: Tabel 5 muat, Gambar 3–5 terbaca,
  block terminal tanpa nomor, TOC dan nomor halaman cocok.

## Sisa

- Commit `ebb1a5a` masih lokal; branch `pertemuan13` perlu di-push agar URL
  sitasi di PDF dapat dibuka.
- `main` belum memuat P12/P13; kompendium masih edisi P10.
