#import "@atalariq/lab-report:0.4.0": *

#let labels = (
  cover-title: "LAPORAN PRAKTIKUM",
  meeting: "Pertemuan",
  prepared-by: "Disusun Oleh:",
  name: "Nama",
  id: "NIM",
  class: "Kelas",
  lecturer: "Dosen Pengampu",
  toc: "Daftar Isi",
  tof: "Daftar Gambar",
  tot: "Daftar Tabel",
  figure: "Gambar",
  table: "Tabel",
  bibliography: "Daftar Pustaka",
)

#show: report.with(
  font: ("Times New Roman",),
  font-size: 11pt,
  leading: 0.9em,
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  first-line-indent: 1.27cm,
  heading-numbering: "bab",
  heading-align: center,
  code-theme: "thesis",
  code-size: 9pt,
  code-padding: 4pt,
  code-numbering: "",
  header-left: [Laporan Praktikum],
  header-right: [Pemrograman Web Lanjutan],
  footer-center: context counter(page).display(),
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  labels: labels,
)

#cover(
  title: [Search, Filter, dan Sorting],
  author: [Jane Doe],
  id: [25/000000/SV/00000],
  class: [B2],
  course: [Praktikum Pemrograman Web Lanjutan],
  lecturer: [Dr. John Doe],
  meeting: [11],
  logo: image("assets/logo.png", width: 6cm),
  institution: (
    "D-IV Teknologi Rekayasa Perangkat Lunak",
    "Departemen Teknik Elektro dan Informatika",
    "Sekolah Vokasi",
    "Universitas Gadjah Mada",
    "Yogyakarta",
    "2026",
  ),
  labels: labels,
)

#toc(title: labels.toc)
#tof(title: labels.tof)
#tot(title: labels.tot)

= Pendahuluan

== Latar Belakang

Contoh ini menunjukkan format laporan PPWL: Times New Roman 11pt, spasi 1,5,
margin 3/2/2/2 cm, penomoran “Bab 1.”, dan sitasi IEEE.

== Tujuan Praktikum

+ Menunjukkan komposisi komponen 0.4.0.
+ Menjaga istilah teknis tetap dalam bahasa Inggris bila lebih natural.

= Dasar Teori

== Query parameter

Query parameter adalah pasangan kunci-nilai pada URL. Dokumentasi Typst dapat
dijadikan contoh sitasi @typst.

= Hasil dan Pembahasan

== Contoh kode

#codeblock(
  ```php
  <?php
  $projects = Project::query()
      ->published()
      ->paginate(9)
      ->withQueryString();
  ```,
  file: "ProjectController.php",
)

Kode di atas memakai codly 2.x dengan tema `thesis`, line numbers, dan file
badge.

== Contoh tabel

#tbl(
  caption: [Data uji.],
  columns: (0.5fr, 2fr, 1fr),
  header: ([No.], [Proyek], [Kategori]),
  [1], [Sift], [Web],
  [2], [Journey], [Web],
)

== Contoh gambar

#img(
  image("assets/logo.png", width: 30%),
  caption: [Logo institusi.],
)

= Kesimpulan dan Saran

== Kesimpulan

Komponen 0.4.0 tidak memaksakan struktur laporan.

== Saran

Gunakan istilah teknis yang lazim dibaca, bukan terjemahan yang dipaksakan.
