// Template cheatsheet ujian. Salin ke pxx-uas-cheatsheet/cheatsheet.typ.
// Default: A4 landscape, 3 kolom mengalir, maksimal 2 halaman, tanpa tabel.
#set page(paper: "a4", flipped: true, margin: 3.5mm)
#set text(font: "DejaVu Sans", size: 7.5pt, lang: "id", fill: luma(12))
#set par(leading: 1.8pt, spacing: 2.3pt, justify: false)
#set list(indent: 0pt, body-indent: 2.5pt, spacing: 1.5pt)
#set enum(indent: 0pt, body-indent: 2.5pt, spacing: 1.5pt)

#let topic(body) = block(above: 3.6pt, below: 2pt, sticky: true)[
  #text(size: 9.1pt, weight: "bold", body)
  #v(0.25pt)
  #line(length: 100%, stroke: 0.45pt + luma(80))
]
#let sub(body) = block(above: 2.6pt, below: 1.2pt, sticky: true, strong(body))

#columns(3, gutter: 2.8mm)[
  #topic[Judul topik]
  Paragraf pembuka yang menjelaskan definisi, masalah yang diselesaikan, dan
  mengapa topik ini penting. Tulis kalimat utuh, bukan hanya kata kunci.

  #sub[Istilah atau mekanisme]
  *Istilah kunci*: penjelasan yang cukup untuk orang yang belum membaca materi.
  Sebutkan cara kerja, syarat, dan akibatnya.

  - Poin daftar pertama yang menjelaskan satu gagasan.
  - Poin daftar kedua yang membedakan gagasan dari alternatifnya.
  - Poin daftar ketiga yang menyebut trade-off atau kapan dipakai.

  #topic[Topik berikutnya]
  Lanjutkan dengan topik lain. Biarkan kolom mengalir otomatis; jangan memaksa
  pagebreak kecuali pengguna meminta pembagian halaman tertentu.
]
