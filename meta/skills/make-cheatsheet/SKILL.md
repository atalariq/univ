---
name: make-cheatsheet
license: MIT
description: >-
  Menyusun cheatsheet ujian padat yang siap cetak dari materi kuliah di repositori Kuliah. Gunakan saat pengguna meminta membuat, merevisi, merapikan, memadatkan, atau memperbaiki cheatsheet UAS/UTS, contekan belajar, ringkasan ujian, atau cheatsheet Typst agar muat satu lembar A4 bolak-balik. Skill ini mengatur pemilihan materi, kepadatan, tata letak tiga kolom, dan verifikasi cetak; bukan untuk slide presentasi (gunakan make-slides), bukan untuk membuat laporan praktikum atau paper, bukan pengganti skill typst untuk sintaks umum, dan bukan penyuntingan prosa di luar cheatsheet.
compatibility: Membutuhkan bash, typst CLI, pdfinfo, pdftotext, dan python3.
---

# Cheatsheet ujian

Satu pekerjaan: menyusun cheatsheet ujian yang padat dan siap cetak dari materi kuliah di repositori ini.

## Sumber dan batas

- Baca materi sebelum menulis: `NOTES.md`, catatan pertemuan `pXX-*/NOTES.md`, slide lokal, dan dokumen pendukung di folder mata kuliah. Untuk PDF sumber, muat skill `read-pdf`; laporkan jika skill atau tool-nya tidak tersedia.
- Tulis hanya ke target yang diminta, biasanya `semester-3/<mata-kuliah>/pxx-uas-cheatsheet/cheatsheet.typ`. Jangan menyentuh folder pertemuan lain atau mata kuliah lain.
- Asumsikan pengguna belum membaca materi aslinya. Jelaskan istilah, peran, mekanisme, dan alasan di balik keputusan; jangan hanya menebalkan kata kunci.
- Untuk sintaks Typst yang tidak jelas, baca skill `typst`. Untuk penyuntingan bahasa Indonesia, ikuti `prose-id`. Untuk slide presentasi, gunakan `make-slides`; jangan mengubah cheatsheet menjadi deck.

## Default tampilan

Gunakan default ini kecuali pengguna meminta lain:

- A4 landscape, maksimal 2 halaman (satu lembar bolak-balik), 3 kolom.
- Margin 3,2–3,5 mm; teks DejaVu Sans 7,2–7,5 pt; paragraf rapat tanpa terasa sesak.
- Aliran kolom memakai `#columns(3, gutter: 2.8mm)[...]`, bukan grid manual per halaman. Grid manual membuat satu kolom meluber dan meninggalkan kolom lain kosong.
- Tanpa header, footer, callout, atau kotak hiasan.
- Pakai daftar dan paragraf penjelas, bukan tabel. Tabel memakan ruang vertikal dan memecah alur baca saat ujian.
- Judul topik dan subbagian harus mudah dipindai: garis tipis di bawah topik, kata kunci tebal di awal penjelasan, lalu kalimat yang menjelaskan.

Template awal ada di `assets/cheatsheet-template.typ`. Salin, lalu isi materinya. Jangan menyalin seluruh slide kata demi kata.

## Isi yang harus masuk

Untuk setiap konsep penting, cari jawaban atas pertanyaan ini:

- Apa definisi atau masalah yang diselesaikan?
- Bagaimana mekanismenya bekerja, dan apa yang membedakannya dari pendekatan lain?
- Apa kelebihan, keterbatasan, trade-off, serta kapan dipilih atau dihindari?
- Bagaimana hubungannya dengan konsep pembanding utama?
- Contoh, rumus, angka, atau kasus pendek apa yang membuatnya dapat diuji?

Untuk studi kasus, batasi 2–3 contoh mini yang menunjukkan pola memilih dan membedakan alternatif. Utamakan materi yang dapat dipakai menjawab soal, bukan narasi ulang slide. Semua topik utama materi harus punya tempat; pangkas pengulangan dan detail sekunder sebelum mengecilkan huruf.

## Alur kerja

1. Tentukan cakupan ujian dan target file. Jika belum ada target, cari `pxx-uas-cheatsheet/cheatsheet.typ` di folder mata kuliah.
2. Baca materi yang relevan. Untuk PDF lokal, ikuti `read-pdf` dan verifikasi rumus yang penting terhadap halaman sumber. Catat istilah, rumus, peran, langkah proses, dan trade-off yang mudah tertukar.
3. Tulis cheatsheet dengan urutan yang mudah dipindai. Mulai dari fondasi, lalu framework/metode/topik, lalu perbandingan, contoh singkat, dan jebakan ujian.
4. Kompilasi dan jalankan `bash .agents/skills/make-cheatsheet/scripts/check-cheatsheet.sh` pada file target. Perbaiki halaman, kolom kosong, tabel, atau teks yang terpotong.
5. Baca hasil render (PNG/PDF) sebelum menyerahkan. Periksa hierarki, keterbacaan, dan apakah masih ada ruang kosong berlebihan.

## Verifikasi

Jalankan dari akar repositori:

```bash
bash .agents/skills/make-cheatsheet/scripts/check-cheatsheet.sh \
  semester-3/<mata-kuliah>/pxx-uas-cheatsheet/cheatsheet.typ
```

Skrip mengompilasi file ke direktori sementara, lalu memeriksa jumlah halaman, ukuran A4 landscape, penanda pemotongan bacaan, penggunaan tabel, dan ruang kosong bawah tiap kolom. Gunakan `--help` untuk opsi batas halaman dan ruang kosong. Jangan menganggap lulus pemeriksaan otomatis sebagai bukti cetak fisik; sebutkan bahwa cetak fisik belum diuji.

## Gotchas

- Tabel (`#table`, `#compare`, atau `table(`) sering menghabiskan ruang vertikal dan merusak keseimbangan kolom. Ganti dengan daftar.
- `#columns(3, gutter: 2.8mm)[...]` mengalirkan teks lintas halaman dan menyeimbangkan kolom. Jangan kembali ke `#side[...]` grid manual kecuali ada alasan kuat.
- Penanda pemotongan bacaan seperti `Showing lines ... Use offset=...` bisa ikut tersalin ke file Typst. Jangan menulis seluruh hasil bacaan besar tanpa memeriksa batasnya; skrip akan menolak penanda itu.
- Karakter `@` dalam teks seperti `Scrum@Scale` dianggap referensi Typst. Tulis `Scrum\@Scale` atau bungkus dengan backtick.
- Tanda `<` di teks seperti `<1` dapat dianggap awal label. Tulis "di bawah 1", `\<1`, atau bungkus dengan backtick.
- Rumus dalam `$...$` dengan nama multi-huruf dapat dianggap variabel tak dikenal. Pakai backtick untuk rumus seperti `E = (O + 4M + P) / 6`.
- Jika mengganti tanda pisah panjang dengan koma, periksa hasilnya; penggantian otomatis bisa menghasilkan `*: ` yang janggal.
- Kolom terakhir yang hanya berisi beberapa baris meninggalkan ruang kosong besar. Tambahkan penjelasan yang berguna atau padatkan bagian lain sampai kolom terisi.
- Jangan mengubah mata kuliah lain atau file lama di luar target meskipun topiknya mirip.

## Batas yang belum terbukti

Keterbacaan di kertas tetap perlu dicek setelah dicetak. Skill ini hanya memverifikasi hasil kompilasi digital dan isi file.
