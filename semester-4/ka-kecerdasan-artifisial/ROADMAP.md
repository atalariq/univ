# Roadmap: Kecerdasan Artifisial

Rencana mencuri start sebelum kuliah dimulai. Cakupan mata kuliah belum
diketahui; urutan di bawah mengikuti pembagian buku AIMA, yang dipakai banyak
silabus pengantar AI.

## Model mental inti

- **Agen dan lingkungannya.** AI dibingkai sebagai agen yang mengamati, memilih
  aksi, dan dinilai dengan ukuran kinerja. Sifat lingkungan (teramati penuh atau
  sebagian, deterministik atau stokastik) menentukan teknik yang cocok.
- **Pencarian sebagai pemecahan masalah.** Banyak masalah bisa dirumuskan
  sebagai ruang keadaan, aksi, dan tujuan. BFS, DFS, UCS, dan A\* berbeda pada
  urutan menjelajah dan jaminannya. Heuristik admissible menjaga A\* tetap
  optimal.
- **Ketidakpastian dengan probabilitas.** Aturan Bayes dan model grafis
  menggantikan logika ya atau tidak ketika data berisik.
- **Belajar dari data.** Supervised, unsupervised, dan reinforcement learning.
  Generalisasi, overfitting, serta pembagian data latih, validasi, dan uji
  adalah inti evaluasi.
- **Skala mengalahkan kepintaran buatan tangan.** Esai Sutton menyebut metode
  umum yang memanfaatkan komputasi cenderung menang dalam jangka panjang. Ini
  klaim yang layak diperdebatkan, bukan hukum.

## Bacaan untuk curi start

1. Stuart Russell dan Peter Norvig, *Artificial Intelligence: A Modern Approach*
   (edisi 4, 2020). Bab 2 (agen) dan 3 (pencarian) dulu.
2. Alan M. Turing, "Computing Machinery and Intelligence", *Mind*, 1950.
3. Ashish Vaswani dkk., "Attention Is All You Need", NeurIPS 2017. Baca
   setelah dasar pencarian dan probabilitas, sebagai jembatan ke LLM.

## Ide konten Learn in Public

- A\* divisualisasikan di terminal: kenapa heuristik yang meremehkan jarak tetap
  menemukan jalur terpendek.
- Membaca "Attention Is All You Need" dengan metode tiga lintasan Keshav, ditulis
  sebagai catatan belajar.
- Agen yang saya pakai setiap hari (Claude, Pi, Codex) dilihat dari kerangka agen
  AIMA: sensor, aktuator, ukuran kinerja.
