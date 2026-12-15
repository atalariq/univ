#import "@atalariq/lab-report:5.0.0": *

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
  first-line-indent: 17pt,
  par-spacing: 0.65em,
  heading-numbering: "bab",
  heading-align: center,
  page-number: true,
  code-size: 9pt,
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
  institution: (
    "D-IV Teknologi Rekayasa Perangkat Lunak",
    "Departemen Teknik Elektro dan Informatika",
    "Sekolah Vokasi",
    "Universitas Gadjah Mada",
    "Yogyakarta",
  ),
  year: 2026,
  labels: labels,
)

#toc(title: labels.toc)

= Pendahuluan

== Latar Belakang

Halaman publik menampilkan daftar proyek. Pencarian, filter, dan sorting
membantu pembaca menemukan proyek yang relevan.

== Tujuan Praktikum

+ Menjelaskan query parameter dan pagination.
+ Menghubungkan filter dengan query builder Laravel.

= Dasar Teori

== Query parameter

Query parameter adalah pasangan kunci-nilai pada URL. Nilainya dipakai untuk
membatasi atau mengurutkan hasil.

#flow(
  dnode((0, 0), [Request], sub: [search + sort]),
  edge((0, 0), (1, 0), "-|>"),
  dnode((1, 0), [Query builder], sub: [filter]),
  edge((1, 0), (2, 0), "-|>"),
  dnode((2, 0), [Response], sub: [data + pagination]),
)

= Hasil dan Pembahasan

== Menerapkan filter

Filter dibaca dari request, lalu diteruskan ke query builder.

#codeblock(
  ```php
  $projects = Project::query()
      ->when($request->filled('search'), fn ($query) => $query
          ->search($request->string('search')->toString()))
      ->paginate(9);
  ```,
  file: "ProjectController.php",
  lang: "php",
  caption: [Filter pencarian pada query builder.],
)

= Penutup

Filter dan pagination menjaga respons tetap kecil dan relevan. Parameter yang
sama dapat dipakai oleh halaman publik dan API.
