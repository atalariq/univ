#import "@atalariq/lab-report:0.5.0": *

#let meta = (
  author: "…",
  id: "…",
  class: "…",
  course: "…",
  course-code: "…",
  lecturer: "…",
  meeting: "…",
  title: "…",
  year: 2026,
)

#let labels = (
  cover-title: "LAPORAN PERTEMUAN",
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
  appendix: "Lampiran",
)

#let fig = img.with(supplement: [Gambar])
#let tab = tbl.with(supplement: [Tabel])

#let appendix-content = appendix(title: [Lampiran])[
  == Lingkungan Pengembangan

  // TODO: jelaskan tool yang dipakai, alasannya, dan cara kerjanya.
]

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
  code-padding: 4pt,
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  appendix: appendix-content,
  appendix-position: "before",
  labels: labels,
)

#cover(
  title: meta.title,
  author: meta.author,
  id: meta.id,
  class: meta.class,
  course: meta.course,
  course-code: meta.course-code,
  lecturer: meta.lecturer,
  meeting: meta.meeting,
  logo: image("assets/logo.png", width: 6cm),
  institution: (
    "D-IV Teknologi Rekayasa Perangkat Lunak",
    "Departemen Teknik Elektro dan Informatika",
    "Sekolah Vokasi",
    "Universitas Gadjah Mada",
    "Yogyakarta",
  ),
  year: meta.year,
  labels: labels,
)

#toc(title: labels.toc)

= Pendahuluan

== Latar Belakang

// TODO: tulis latar belakang: masalah, konteks pertemuan sebelumnya, dan
// mengapa pekerjaan ini penting.

== Tujuan Praktikum

// TODO: tulis tujuan sebagai numbered list.
+ Tujuan pertama.
+ Tujuan kedua.

= Dasar Teori

== Konsep 1

// TODO: tulis penjelasan konsep sebagai prosa: mekanisme, konteks, dan akibat.

= Hasil dan Pembahasan

// Setiap bagian padat sebaiknya punya diagram, tabel, screenshot, atau kode.

== Tugas 1: Judul

// TODO: tulis apa yang dikerjakan, mengapa, bagaimana, hasil, dan pelajaran.

#codeblock(
  ```php
  <?php
  // TODO: kutip bagian kode yang relevan.
  ```,
  file: "file.php",
)

// TODO: tambahkan screenshot ke assets/ lalu aktifkan figure berikut.
// #fig(
//   image("assets/page-example.png", width: 80%),
//   caption: [TODO: jelaskan apa yang harus diperhatikan dari gambar.],
// )

#tab(
  caption: [TODO: data atau perbandingan.],
  columns: (0.5fr, 2fr, 1fr),
  header: ([No.], [Kolom], [Nilai]),
  [1], [Contoh], [Nilai],
)

= Kesimpulan dan Saran

== Kesimpulan

// TODO: tulis kesimpulan sebagai narasi yang terhubung ke tujuan.

== Saran

+ TODO: tulis saran yang masuk akal untuk pengembangan berikutnya.
