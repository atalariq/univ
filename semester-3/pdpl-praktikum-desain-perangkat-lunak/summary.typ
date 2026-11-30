#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 10pt, lang: "id")
#set par(leading: 0.72em, spacing: 0.55em, justify: true)
#set heading(numbering: none)
#set list(indent: 1em, body-indent: 0.35em, spacing: 0.25em)
#set table(inset: 2.2pt, stroke: 0.3pt + rgb("#d0d7de"))

#let blue = rgb("#1f5f8b")
#let amber = rgb("#9a6200")
#let red = rgb("#9b1c1c")

#let h(body) = block(above: 1.2em, below: 0.45em)[
  #text(size: 14pt, weight: "bold", fill: blue)[#body]
  #v(-0.25em)
  #line(length: 100%, stroke: 0.8pt + blue)
]
#let note(body) = block(fill: rgb("#eef5fb"), stroke: (left: 3pt + blue), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]
#let warn(body) = block(fill: rgb("#fff7e6"), stroke: (left: 3pt + amber), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]
#let danger(body) = block(fill: rgb("#fff1f0"), stroke: (left: 3pt + red), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]

#align(center)[
  #text(size: 21pt, weight: "bold", fill: blue)[Praktikum Desain Perangkat Lunak]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Rangkuman Konsep Satu Semester]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[Empathy · Persona · UI/UX · Design System · AI-assisted Design · Usability Testing]
]

#v(0.4em)

= Peta proses desain

#block(fill: rgb("#f7f9fc"), stroke: 0.5pt + rgb("#d0d7de"), inset: 10pt, radius: 2pt, width: 100%)[
  #text(size: 9.5pt)[*Riset* → *Persona* → *BRD* → *Information Architecture* → *Wireframe* → *UI* → *Prototype* → *Usability Test* → *Iterasi*]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#555"))[
    Desain bukan membuat layar cantik. Desain adalah mengurangi ketidakpastian tentang pengguna dan membuat keputusan yang bisa diuji.
  ]
]

= 1. Empathy dan persona

*Empathy* berarti memahami konteks, tujuan, frustrasi, dan bahasa pengguna sebelum memilih solusi. Empathy bukan simpati; ini bahan mentah untuk keputusan desain.

*Persona* adalah representasi pengguna berdasarkan pola riset, bukan karakter fiktif. Isi yang berguna:

- Tujuan dan tugas utama.
- Konteks pemakaian.
- Frustrasi dan workaround.
- Kutipan atau bukti dari riset.
- Kriteria sukses.

#warn[
  Persona tanpa data hanya stereotip. Tandai asumsi dan kutip sumbernya.
]

= 2. Fundamental UI/UX

#table(
  columns: (auto, 1fr),
  [*UX*], [Alur, informasi, keputusan, dan pengalaman menyelesaikan tugas],
  [*UI*], [Layout, tipografi, warna, komponen, dan state visual],
  [*Usability*], [Seberapa mudah pengguna mencapai tujuan],
  [*Accessibility*], [Bisa dipakai semua orang, termasuk pengguna assistive technology],
)

*Prinsip yang sering dipakai:*

- Hierarchy: satu fokus utama per layar.
- Consistency: pola yang sama untuk aksi yang sama.
- Feedback: sistem menunjukkan hasil aksi.
- Error prevention: cegah kesalahan sebelum terjadi.
- Recognition over recall: jangan memaksa pengguna menghafal.
- Progressive disclosure: tampilkan detail saat dibutuhkan.

#warn[
  Jangan menilai UI hanya dari screenshot. Periksa state kosong, loading, error, dan keyboard focus.
]

= 3. Atomic design dan design system

*Atomic design* adalah model mental, bukan proses linear:

1. *Atoms:* tombol, input, label, ikon.
2. *Molecules:* search form, card header.
3. *Organisms:* header, product grid.
4. *Templates:* susunan halaman tanpa konten final.
5. *Pages:* template dengan konten nyata.

*Design system* mencakup token, komponen, pattern, dokumentasi, dan governance.

#table(
  columns: (auto, 1fr),
  [Token], [Nilai desain bernama, misalnya `color-text-danger`],
  [Component], [Potongan UI dengan state dan aksesibilitas],
  [Pattern], [Susunan komponen untuk satu tugas],
  [Documentation], [Kapan dipakai dan kapan tidak],
  [Governance], [Kontribusi, review, versi, deprecation],
)

#warn[
  Design system bukan folder komponen. Tanpa token, dokumentasi, dan governance, ia hanya library yang cepat kedaluwarsa.
]

= 4. AI-assisted design

AI bisa mempercepat eksplorasi, drafting copy, variasi layout, dan pembuatan aset. Batasnya:

- AI menghasilkan variasi, bukan kebenaran pengguna.
- Prompt harus memuat konteks, batasan, dan kriteria sukses.
- Hasil AI wajib dikurasi, dikoreksi, dan diuji.
- Jangan memasukkan data pribadi atau rahasia ke prompt.
- Dokumentasikan penggunaan AI jika diminta.

#note[
  Pola kerja: *draft AI → kurasi manusia → uji dengan pengguna → dokumentasikan keputusan*. Rasio kontrol manusia meningkat seiring risiko.
]

= 5. Usability testing

*Tujuan:* menguji apakah pengguna bisa menyelesaikan tugas, bukan apakah mereka menyukai tampilan.

*Metrik umum:*

#table(
  columns: (auto, 1fr),
  [Task success], [Persentase tugas selesai],
  [Direct success], [Selesai tanpa salah langkah],
  [Indirect success], [Selesai setelah mencoba beberapa jalur],
  [Misclick rate], [Klik pada elemen yang salah],
  [Time on task], [Waktu menyelesaikan tugas],
  [Error rate], [Jumlah kesalahan per tugas],
  [SUS], [Skor persepsi usability, bukan diagnosis],
)

*Alur tes:*

1. Tentukan tujuan dan tugas.
2. Rekrut peserta yang relevan.
3. Siapkan skenario, start screen, dan goal screen.
4. Moderasi tanpa mengarahkan.
5. Catat keberhasilan, kesalahan, waktu, dan kutipan.
6. Analisis pola, bukan satu kejadian.
7. Prioritaskan perbaikan berdasarkan dampak.

#danger[
  Jangan menyimpulkan dari 5 peserta bahwa “semua pengguna” akan begini. Temuan kualitatif menunjukkan masalah, bukan prevalensi.
]

= 6. Checklist proyek akhir

- Masalah pengguna dan bukti riset jelas.
- Persona punya sumber, bukan karangan.
- Information architecture bisa dijelaskan.
- Wireframe mencakup state kosong, loading, error.
- Design system punya token dan komponen konsisten.
- Prototype bisa diuji tanpa intervensi moderator.
- Metrik usability didefinisikan sebelum tes.
- Temuan punya prioritas dan rekomendasi.
- Perbaikan desain bisa ditelusuri ke temuan.
- Dokumentasi menyebut batasan dan penggunaan AI.

= 7. Jebakan

#danger[Menilai desain dari estetika saja.]
#danger[Membuat persona tanpa wawancara atau data.]
#danger[Menguji teman sendiri lalu menyimpulkan pasar.]
#danger[Menambah fitur untuk menutupi alur yang membingungkan.]
#danger[Design system tanpa governance.]
#danger[Memakai AI untuk mengisi riset yang belum dilakukan.]

= 8. Sumber

- Slide persona/empathy, fundamental UI/UX, atomic design/design system, practical agentic design, usability testing.
- GOV.UK Design System.
- WCAG 2.2.
- Brad Frost, *Atomic Design*.
- Maze usability testing documentation.
