# PPWL — Praktikum Pemrograman Web Lanjutan

## Identitas

- **Kode Matkul:** PPWL
- **Nama Lengkap:** Praktikum Pemrograman Web Lanjutan
- **Format:** paper-style
- **Referensi:** modul pertemuan, `TASK.md`, repository kode, dan `REVIEW.md`

## Format laporan

- Times New Roman 11pt, 1,5 spasi, margin 3/2/2/2 cm.
- First-line indent 17pt (≈0,6 cm), `par-spacing: 0.65em`, justified. Ini
  sama dengan template `book` lokal; 1,27 cm hanya jika rubrik memintanya.
- `Lampiran` sebelum `Daftar Pustaka` (urutan IEEE); isinya data mentah saja.
- Cover memuat identitas; cover tidak bernomor. Isi mulai halaman 1 dengan
  page number polos di tengah.
- Heading “Bab 1.”; tabel booktabs, caption di atas; gambar caption di bawah,
  tidak dijustifikasi.
- TOC saja. `Daftar Gambar`/`Daftar Tabel` hanya jika entri lebih dari lima,
  dan digabung satu halaman bila perlu.
- Code block Zebraw 8,5–9pt: line number, zebra halus, header file polos,
  language label, tanpa border, non-breakable. Terminal/test output tanpa line
  number. Blok panjang dipecah; baris panjang diformat sebelum masuk laporan.
- Diagram memakai fletcher `flow`/`dnode`; semua node berukuran sama dan
  kanvas konsisten.
- Gambar tunggal 70–80%; screenshot ponsel 2-up 30% × 10,7 cm.

## Struktur

```text
Cover
Daftar Isi
Pendahuluan (Latar Belakang, Rumusan Masalah, Tujuan, Batasan)
Dasar Teori
Metode / Hasil dan Pembahasan
Penutup (Kesimpulan, Saran)
Lampiran (hanya data mentah)
Daftar Pustaka
```

- Jangan menduplikasi perintah reproduksi atau bukti tes di lampiran.
- Setiap klaim teknis punya sitasi, perintah, tes, atau screenshot.
- Repositori GitHub masuk `Daftar Pustaka` (author, tahun, GitHub, URL, tanggal
  akses) dan dikutip di body. Format akses mengikuti `lang`: `Diakses`,
  `[Daring]`, `Tersedia pada` untuk laporan Indonesia.
- Bagian penjelasan padat diberi diagram/tabel/gambar; bukan dekorasi.

## Template

Gunakan `lab-report:0.5.0`. Contoh paper ada di
`~/Works/_archive/ppwl-laprak/laprak/p12-rest-api-rate-limit`.
