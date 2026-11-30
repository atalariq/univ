#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 10pt, lang: "id")
#set par(leading: 0.72em, spacing: 0.55em, justify: true)
#set heading(numbering: none)
#set list(indent: 1em, body-indent: 0.35em, spacing: 0.25em)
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
  #text(size: 21pt, weight: "bold", fill: blue)[Proyek Aplikasi Dasar 1]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Retrospektif Perjalanan Proyek]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[Citra Productions · Requirement · Arsitektur · Delivery]
]

#v(0.4em)

#note[
  Dokumen ini disusun dari log proyek yang tersedia. Bagian yang belum tercatat ditandai sebagai celah, bukan diisi dengan cerita yang tidak ada bukti.
]

= 1. Ringkasan proyek

Proyek: sistem katalog dan pemesanan untuk kebutuhan internal Citra Productions.

Lingkup kerja: pengumpulan kebutuhan, pemodelan awal, dokumen arsitektur, dan implementasi aplikasi. Kode dan dokumen teknis tinggal di repo `citra-productions`; folder PAD menyimpan catatan perjalanan.

#table(
  columns: (auto, 1fr),
  [*Masalah*], [Katalog dan pemesanan masih ditangani manual / tersebar],
  [*Tujuan*], [Katalog terpusat, alur pesanan jelas, data tidak duplikat],
  [*Stakeholder*], [Tim internal Citra Productions, admin katalog, pelanggan],
  [*Batas*], [Bukan marketplace publik; integrasi eksternal terbatas],
)

= 2. Yang sudah dikerjakan

*Pekan awal:*

- Requirement gathering dan pemodelan awal.
- Use case diagram.
- Draf DFD dan ERD.
- Contoh DFD sebagai pembanding.
- Tautan ke repo kode dan spesifikasi OpenAPI.

*Penataan dokumen:*

- DFD, ERD, dan OpenAPI dipindahkan ke repo proyek `citra-productions`.
- Folder PAD diubah menjadi catatan perjalanan per pekan.
- Bahan bacaan seperti SWEBOK dan catatan requirement tetap di `00-materials/`.

#note[
  Keputusan penting: pisahkan “tempat kerja” (repo proyek) dari “tempat bercerita” (repo kuliah). Ini mengurangi duplikasi versi dokumen.
]

= 3. Keputusan arsitektur dan dokumen

#table(
  columns: (auto, 1fr),
  [*Sumber kebenaran*], [Repo proyek `citra-productions`],
  [*Dokumen*], [DFD, ERD, OpenAPI],
  [*Catatan*], [LOG.md per pekan di repo kuliah],
  [*Alasan*], [Dokumen teknis dipakai saat membangun; catatan dipakai saat menulis laporan],
)

*Konsekuensi:*

- Tidak ada dua versi dokumen yang saling bertentangan.
- Repo kuliah tetap ringan.
- Pembaca laporan harus mengikuti tautan ke repo proyek untuk detail teknis.

#warn[
  Risiko: jika repo proyek private atau tautan berubah, laporan kehilangan bukti. Simpan ringkasan keputusan dan tautan yang stabil.
]

= 4. Masalah dan pembelajaran

#table(
  columns: (auto, 1fr),
  [*Requirement belum stabil*], [ERD tertahan karena aturan stok/pesanan belum jelas],
  [*Dokumen tersebar*], [DFD/ERD/OpenAPI sempat menumpang di repo kuliah],
  [*Lingkup berubah*], [Arah proyek masih longgar di awal],
  [*Log tidak lengkap*], [Tidak semua pekan punya catatan],
)

*Pelajaran:*

- Requirement yang rapi mempercepat pemodelan.
- Actor dan alur utama harus ditulis sebelum DFD/ERD.
- Aturan bisnis stok dan pesanan harus disepakati sebelum skema data.
- Memisahkan kerja dan cerita mengurangi beban kognitif.
- Log mingguan lebih mudah ditulis daripada laporan besar di akhir.

= 5. Celah yang perlu dilengkapi

- Log pekan setelah Oktober.
- Keputusan arsitektur final dan alasannya.
- Bukti pengujian dan acceptance.
- Metrik keberhasilan proyek.
- Lessons learned dari seluruh tim.
- Tautan permanen ke repo dan commit.

#danger[
  Jangan menulis “proyek selesai” tanpa bukti acceptance. Status proyek harus mengikuti artefak, bukan perasaan.
]

= 6. Rekomendasi untuk laporan akhir

1. Mulai dari masalah dan tujuan bisnis.
2. Jelaskan requirement dan aktor.
3. Tunjukkan arsitektur dan keputusan penting.
4. Tunjukkan bukti implementasi dan pengujian.
5. Jelaskan masalah yang muncul dan cara mengatasinya.
6. Tutup dengan lessons learned dan langkah berikutnya.

= 7. Struktur video penjelasan

- 0:00 masalah dan konteks.
- 1:00 requirement dan aktor.
- 2:30 arsitektur dan alur data.
- 4:00 demo alur utama.
- 5:30 keputusan, masalah, dan lessons learned.
- 7:00 batasan dan rencana berikutnya.

= 8. Sumber

- `p01-awal-proyek/LOG.md`.
- `p02-penataan-dokumen/LOG.md`.
- `README.md` PAD1.
- Repo proyek `citra-productions` (kode dan dokumen teknis).
