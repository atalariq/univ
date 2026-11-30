#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 9.8pt, lang: "id")
#set par(leading: 0.7em, spacing: 0.55em, justify: true)
#set heading(numbering: none)
#set list(indent: 1em, body-indent: 0.35em, spacing: 0.25em)
#set table(inset: 2.2pt, stroke: 0.3pt + rgb("#c9d2dc"))

#let blue = rgb("#1f5f8b")
#let amber = rgb("#9a6200")
#let red = rgb("#9b1c1c")
#let green = rgb("#1f6b3a")

#let h(body) = block(above: 1.2em, below: 0.45em)[
  #text(size: 14pt, weight: "bold", fill: blue)[#body]
  #v(-0.25em)
  #line(length: 100%, stroke: 0.8pt + blue)
]

#let note(body) = block(
  fill: rgb("#eef5fb"),
  stroke: (left: 3pt + blue),
  inset: (x: 7pt, y: 5pt),
  radius: 1pt,
  width: 100%,
)[#body]

#let warn(body) = block(
  fill: rgb("#fff7e6"),
  stroke: (left: 3pt + amber),
  inset: (x: 7pt, y: 5pt),
  radius: 1pt,
  width: 100%,
)[#body]

#let danger(body) = block(
  fill: rgb("#fff1f0"),
  stroke: (left: 3pt + red),
  inset: (x: 7pt, y: 5pt),
  radius: 1pt,
  width: 100%,
)[#body]

#align(center)[
  #text(size: 22pt, weight: "bold", fill: blue)[ADPL · INDUSTRY QUICKREF]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Analisis dan Desain Perangkat Lunak]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[BRD · FR/NFR · UML · SRS · Security]
]

#v(0.5em)

= Peta alur

#block(
  fill: rgb("#f7f9fc"),
  stroke: 0.5pt + rgb("#c9d2dc"),
  inset: 10pt,
  radius: 2pt,
  width: 100%,
)[
  #text(size: 9.5pt)[
    *Business goal* → *BRD* → *FR + NFR* → *Use case* → *Activity* → *Sequence* → *SRS* → *Test case*
  ]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#555"))[
    Setiap panah adalah pemeriksaan: apakah tujuan masih terlihat, apakah requirement bisa diuji, apakah diagram dan test case ikut berubah?
  ]
]

= 1. BRD checklist

#table(
  columns: (auto, 1fr),
  [*Bagian*], [*Pertanyaan yang harus dijawab*],
  [Background], [Masalah apa yang terjadi sekarang, dan mengapa sistem dibutuhkan?],
  [Objectives], [Hasil bisnis apa yang ingin dicapai, bukan fitur apa yang dibuat?],
  [Scope], [Apa yang termasuk dan tidak termasuk?],
  [Business requirement], [Kemampuan bisnis tingkat tinggi apa yang harus ada?],
  [Constraints], [Batas waktu, biaya, regulasi, teknologi, dan organisasi?],
  [Stakeholders], [Siapa terdampak, siapa menyetujui, siapa memakai?],
  [Success metric], [Bagaimana keberhasilan diukur?],
)

#warn[
  *Jangan menulis solusi di BRD.* “Pakai React” bukan business requirement. Tulis tujuan bisnis dan constraint yang benar-benar mengikat.
]

= 2. FR dan NFR

#table(
  columns: (auto, 1fr),
  [*Functional requirement*], [Perilaku dan kemampuan sistem: “what the system does”],
  [*Non-functional requirement*], [Kualitas dan batas: “how well the system does it”],
)

*FR yang baik:*

- Diturunkan dari business requirement.
- Menggunakan kata kerja yang bisa diuji.
- Menyebut kondisi, input, dan output.
- Tidak mencampur keputusan desain internal.

*Pola:* “Sistem *harus* `<perilaku>` ketika `<kondisi>`, sehingga `<hasil>`.”

#table(
  columns: (auto, 1fr),
  [Performance], [p95 < 2 detik untuk 5.000 pengguna],
  [Availability], [99,9% per bulan],
  [Security], [Hanya pemilik order yang bisa melihat detail],
  [Usability], [90% pengguna menyelesaikan checkout tanpa bantuan],
  [Reliability], [Tidak ada order hilang saat failover],
  [Maintainability], [Perubahan aturan pajak di satu modul],
  [Portability], [Browser modern, Android 10+, PostgreSQL 15],
)

#danger[
  *NFR harus terukur.* “Aman”, “cepat”, “user-friendly” bukan NFR. Sebut angka, kondisi, dan cara verifikasi.
]

= 3. Use case

*Use case = siapa bisa melakukan apa.* Bukan alur internal, bukan if/else.

#table(
  columns: (auto, 1fr),
  [Actor], [Manusia atau sistem lain yang berinteraksi],
  [System boundary], [Batas sistem yang dibahas],
  [Use case], [Tujuan bernilai bagi aktor],
  [Association], [Garis aktor ke use case],
  [Include], [Base selalu membutuhkan included; panah base → included],
  [Extend], [Extending hanya pada kondisi tertentu; panah extending → base],
  [Generalization], [Pewarisan aktor/use case],
)

*Contoh:*

```text
Customer -> (Melihat detail order)
Customer -> (Membatalkan order)
(Membatalkan order) -. include .-> (Memeriksa status order)
(Membatalkan order) <-. extend .- (Mengajukan refund)
```

#warn[
  *Jebakan:* login bukan use case utama; include bukan untuk langkah opsional; jangan menggambar if/else di use case.
]

= 4. Skenario use case

#table(
  columns: (auto, 1fr),
  [Nama/tujuan], [Apa yang ingin dicapai aktor],
  [Aktor], [Utama dan pendukung],
  [Precondition], [Kondisi sebelum dimulai],
  [Main flow], [Langkah normal, bernomor],
  [Alternative flow], [Variasi sah, misalnya pembayaran gagal lalu coba metode lain],
  [Exception flow], [Error yang menghentikan alur],
  [Postcondition], [Keadaan setelah selesai],
  [Business rule], [Aturan yang membatasi, misalnya batas waktu refund],
)

= 5. Activity diagram

#table(
  columns: (auto, 1fr),
  [Start/end], [Lingkaran hitam; end dengan cincin],
  [Action], [Persegi panjang sudut membulat],
  [Decision], [Belah ketupat, satu input banyak output],
  [Merge], [Belah ketupat, banyak input satu output],
  [Fork/join], [Garis tebal untuk alur paralel],
  [Swimlane], [Kolom/baris per aktor atau unit],
)

*Checklist:*

- Setiap alur punya start dan end.
- Decision punya kondisi yang jelas di setiap cabang.
- Fork hanya untuk paralel, bukan pilihan.
- Swimlane menunjukkan siapa bertanggung jawab.
- Aksi ditulis di level proses bisnis, bukan SQL.

= 6. Sequence diagram

#table(
  columns: (auto, 1fr),
  [Lifeline], [Garis objek; sumbu vertikal = waktu],
  [Activation], [Kotak tipis saat objek aktif],
  [Synchronous], [Panah solid kepala penuh; menunggu],
  [Asynchronous], [Panah solid kepala terbuka; tidak menunggu],
  [Return], [Panah putus-putus],
  [Frame], [`alt`, `opt`, `loop`, `par`],
)

*Urutan yang benar:* aktor → UI → service → repository/gateway → return.

#warn[
  *Jebakan:* jangan menggambar durasi sebagai panjang panah; urutan vertikal yang penting. Jangan lupa return message.
]

= 7. SRS

*Standar:* IEEE 830-1998 (lama, document-centric) vs ISO/IEC/IEEE 29148:2018 (lifecycle, stakeholder/system/software, `shall/should/may`).

#table(
  columns: (auto, 1fr),
  [1. Introduction], [Purpose, scope, audience, references, definitions, overview],
  [2. Overall description], [Perspective, functions, users, constraints, environment],
  [3. Functional requirements], [Description, inputs, processing, outputs, priority, traceability],
  [4. Non-functional], [Performance, security, reliability, usability, maintainability, portability],
  [5. External interfaces], [User, hardware, software, communication],
  [6. Appendices], [Data dictionary, index, supporting info],
)

*Kata kunci:* `shall` = wajib, `should` = rekomendasi, `may` = opsional.

#note[
  *Traceability:* business goal → FR → use case → desain → test case. Jika satu FR berubah, semua turunannya harus diperiksa.
]

= 8. Security review

#table(
  columns: (auto, 1fr),
  [Aset], [Data pribadi, order, kredensial, riwayat transaksi],
  [Aktor], [Customer, merchant, admin, sistem eksternal],
  [Izin], [RBAC + ownership check],
  [Ancaman], [IDOR, privilege escalation, status manipulation],
  [Kontrol], [HTTPS, masking, audit log, validasi transisi status],
)

*IDOR test:*

> Login sebagai A, akses `GET /orders/1002` milik B. Harapan: 403/404, data tidak tampil, percobaan tercatat.

#danger[
  *Jangan hanya menyembunyikan tombol.* Otorisasi tetap harus dicek di server.
]

= 9. Template

*FR line:*
> `FR-01` Sistem *harus* `<perilaku>` ketika `<kondisi>` sehingga `<hasil>`.

*Use case scenario:*
> `UC-01` `<nama>` · Aktor: `<...>` · Precondition: `<...>` · Main flow: `<1..n>` · Alternative: `<...>` · Postcondition: `<...>`

*SRS requirement:*
> `ID` · Description · Inputs · Processing · Outputs · Priority · Traceability · Acceptance criteria.

*Security test:*
> `TC-SEC-01` · Tujuan · Prasyarat · Langkah · Hasil yang diharapkan · Hasil gagal.

= 10. AI-assisted requirement

- AI cocok untuk draft BRD, variasi use case, activity/sequence, dan test case.
- AI tidak menggantikan validasi stakeholder.
- Jangan memasukkan data pelanggan atau rahasia ke prompt.
- Periksa ambiguity, requirement palsu, dan traceability.
- Dokumentasikan prompt dan koreksi jika dipakai dalam tugas.

#note[
  *Alur:* AI draft → analis koreksi → stakeholder validasi → QA test case → traceability update.
]

= 11. Sanity check

- Apakah setiap FR bisa ditelusuri ke business requirement?
- Apakah setiap NFR punya angka dan cara verifikasi?
- Apakah use case hanya menunjukkan tujuan pengguna?
- Apakah activity diagram punya start, end, dan swimlane yang jelas?
- Apakah sequence diagram punya return dan urutan yang benar?
- Apakah SRS memakai `shall/should/may` secara konsisten?
- Apakah security test mencakup akses lintas pengguna?
- Apakah perubahan requirement memperbarui diagram dan test case?

= 12. Sumber

- Deck ADPL: introduction, functional requirement/use case, activity diagram, sequence diagram, contoh use case.
- Deck SRS: IEEE 830 dan ISO/IEC/IEEE 29148:2018.
- Artefak BRD, FR, dan security Q&A pada folder ADPL.
- Wiegers dan Beatty, *Software Requirements*, 3rd edition.
