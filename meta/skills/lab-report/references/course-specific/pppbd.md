# PPPBD — Praktikum Pemrograman Perangkat Bergerak Dasar

## Identitas

- **Kode Matkul:** PPPBD
- **Nama Lengkap:** Praktikum Pemrograman Perangkat Bergerak Dasar
- **Format:** codelab, bukan paper-style
- **Referensi:** modul pertemuan, `TASK.md`, dan repository Android

## Format laporan

- Arial 11pt, margin 2,5 cm, page number polos di tengah.
- Tanpa first-line indent; jarak antarparagraf 1,2em. Aturan indentasi paper
  IEEE tidak berlaku untuk codelab.
- Judul, subjudul “Codelab: <nama aplikasi>”, lalu identitas inline
  `Nama - Kelas - NIM` tepat di bawah subjudul.
- Metadata memakai group header abu-abu: `Aplikasi`, `Build`, `Library`,
  `Repository`. Identitas tidak masuk metadata.
- Code block Zebraw 9pt: line number, zebra putih–abu, header file polos,
  language label, tanpa border, non-breakable. Terminal/test output tanpa
  line number.
- Diagram memakai fletcher `flow`/`dnode`; node seragam.
- Screenshot ponsel 2-up sekitar 30% lebar dan 10,7 cm tinggi; caption tidak
  dijustifikasi.
- Gambar hasil 70–80% bila tunggal.
- Referensi memakai `url: { value, date }` (bukan `urldate`). Repo cukup di
  metadata `Repository`; tambahkan entry pustaka hanya jika body mengutipnya.

## Struktur

```text
Judul
Subtitle
Identitas inline
Metadata (group header)
Sebelum mulai
1. <Langkah>
...
Hasil
Penutup
```

- Tidak ada `Cocokkan kode akhir`, `Ringkasan penugasan`, `Tabel sembilan
  konsep`, `Batas hasil praktikum`, atau duplikasi `Lampiran`.
- `Sebelum mulai` menjelaskan aplikasi, titik awal, tool, dan hasil akhir.
- Setiap langkah memuat file, aksi, kode, dan “Periksa hasilnya”.
- `Hasil` memuat screenshot operasi yang diminta.
- `Penutup` menjelaskan komponen (Entity, DAO, Database, ViewModel, Flow,
  Coroutine, LazyColumn, SQLite, Room) dan batasan nyata dalam prosa.

## Android/Kotlin/Compose

- Catat versi AGP, Gradle, JDK, compile/target SDK, minimum SDK, Kotlin,
  Compose BOM, dan library utama.
- Compose: `setContent`, state (`remember`, `rememberSaveable`, `ViewModel`),
  dan preview.
- Navigation: graph, action, argumen, Back.
- Networking: base URL, endpoint, converter, asynchronous call, error path.
- Gradle: tulis task yang dijalankan dan hasilnya.
- Jika sandbox tidak bisa menjalankan Gradle/emulator, tulis batasnya di
  `Penutup`, bukan bagian meta terpisah.

## Template

Gunakan `codelab:0.2.0` dan `lab-report:0.5.0`. Contoh ada di repository
`~/Kuliah/meta/template/typst/packages/codelab/0.2.0`.

## Android/Kotlin specifics

- For ViewBinding, state that it is enabled and that the binding class is
  generated from the layout.
- For Compose, state the BOM, `setContent`, and where state lives (`remember`,
  `rememberSaveable`, `ViewModel`). Use the `viewModel()` factory correctly.
- For navigation, state the graph, action, argument, and Back behavior.
- For networking, state base URL, endpoint, converter, asynchronous call, and
  error path. Do not claim a live response unless observed.
- For permissions, state the manifest entry and runtime request.
- For Gradle, state the exact task and its result.
