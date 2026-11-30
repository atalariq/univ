#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 9.8pt, lang: "id")
#set par(leading: 0.7em, spacing: 0.55em, justify: true)
#set heading(numbering: none)
#set list(indent: 1em, body-indent: 0.35em, spacing: 0.25em)
#set table(inset: 2.2pt, stroke: 0.3pt + rgb("#c9d2dc"))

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
  #text(size: 22pt, weight: "bold", fill: blue)[MANPRO · INDUSTRY QUICKREF]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Manajemen Proyek]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[Charter · WBS · CPM/PERT · EVM · Risk · Closure]
]

#v(0.5em)

= Peta kendali

#block(fill: rgb("#f7f9fc"), stroke: 0.5pt + rgb("#c9d2dc"), inset: 10pt, radius: 2pt, width: 100%)[
  #text(size: 9.5pt)[*Initiate* → *Plan* → *Execute* → *Monitor/Control* → *Close*]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#555"))[
    Setiap fase punya artefak dan gerbang keputusan. Jangan melompat ke eksekusi tanpa charter, scope, dan baseline.
  ]
]

= 1. Charter checklist

#table(
  columns: (auto, 1fr),
  [*Tujuan*], [Hasil bisnis yang ingin dicapai],
  [*Scope*], [Termasuk dan tidak termasuk],
  [*Stakeholder*], [Sponsor, customer, tim kunci],
  [*Milestone*], [Tahapan besar dan tanggal],
  [*Anggaran*], [Batas biaya tingkat tinggi],
  [*Otoritas*], [Apa yang boleh diputuskan manajer proyek],
  [*Risiko awal*], [Risiko besar yang sudah terlihat],
)

#warn[Charter bukan rencana rinci. Ia izin memulai dan kesepakatan arah.]

= 2. WBS

*Aturan:*

- 100% rule: semua pekerjaan tercakup, tidak ada tambahan.
- Deliverable-oriented, bukan department.
- Mutually exclusive.
- Work package 8-80 jam.
- Setiap paket punya owner, output, durasi, biaya, dependency.

*WBS dictionary:* ID, nama, deskripsi, deliverable, acceptance criteria, owner, durasi, biaya.

#danger[WBS bukan daftar aktivitas. Aktivitas diturunkan dari work package.]

= 3. Estimasi

#table(
  columns: (auto, 1fr),
  [Analogous], [Proyek mirip; cepat, kasar],
  [Parametric], [Unit rate/rumus; butuh data],
  [Bottom-up], [Per work package; akurat, mahal],
  [Three-point], [O, M, P],
)

*PERT:* `E = (O + 4M + P)/6`; `SD = (P - O)/6`; `Variance = SD²`.

Contoh: O=4, M=6, P=14 → E=7; SD=1,67.

#warn[Estimasi bukan komitmen. Beri rentang, asumsi, dan data historis.]

= 4. CPM

*Forward:* `ES = max(EF pred)`, `EF = ES + dur`.
*Backward:* `LF = min(LS succ)`, `LS = LF - dur`.
*Slack:* `LS - ES` atau `LF - EF`.

*Critical path:* jalur terpanjang, slack 0.

#table(
  columns: (auto, 1fr),
  [Crashing], [Tambah resource; biaya naik],
  [Fast tracking], [Paralelkan; risiko rework],
)

#danger[Critical path bukan jalur terpendek. Slack negatif berarti terlambat.]

= 5. EVM

#table(
  columns: (auto, 1fr),
  [PV], [Planned value],
  [EV], [Earned value],
  [AC], [Actual cost],
  [BAC], [Budget at completion],
)

#table(
  columns: (auto, 1fr),
  [CV], [EV - AC; positif = hemat],
  [SV], [EV - PV; positif = cepat],
  [CPI], [EV / AC; >1 efisien],
  [SPI], [EV / PV; >1 cepat],
  [EAC], [BAC / CPI],
  [ETC], [EAC - AC],
  [VAC], [BAC - EAC],
  [TCPI], [(BAC-EV)/(BAC-AC)],
)

Contoh: BAC=100, PV=40, EV=30, AC=50 → CV=-20; SV=-10; CPI=0,60; SPI=0,75; EAC=166,7.

#danger[CPI/SPI tinggi tidak menjamin kualitas. Bisa jadi tes yang dipotong.]

= 6. Risiko

*Risk register:* ID, risiko, kategori, probability, impact, score, response, owner, trigger, contingency.

`EMV = probability × impact`.

*Negatif:* avoid, transfer, mitigate, accept.
*Positif:* exploit, share, enhance, accept.

#warn[Risk belum terjadi; issue sudah terjadi.]

= 7. Stakeholder dan tim

#table(
  columns: (auto, 1fr),
  [High power, high interest], [Manage closely],
  [High power, low interest], [Keep satisfied],
  [Low power, high interest], [Keep informed],
  [Low power, low interest], [Monitor],
)

*Salience:* power, legitimacy, urgency.

*Organisasi:* functional, projectized, matrix (weak/balanced/strong).

*Komunikasi:* `n(n-1)/2` channel.

= 8. Kualitas

*Cost of quality:*

- Prevention: training, standar, desain.
- Appraisal: testing, inspection.
- Internal failure: rework.
- External failure: keluhan, garansi, kehilangan bisnis.

#warn[Gold plating bukan kualitas. Itu fitur yang tidak diminta.]

= 9. Procurement dan closure

*Procurement:*

- Fixed-price: risiko vendor, scope harus jelas.
- Cost-reimbursable: risiko buyer.
- Time and material: risiko dibagi.

*Closure checklist:*

- Verifikasi acceptance criteria.
- BAST.
- Arsip dokumen.
- Lessons learned.
- Rilis resource.
- Tutup kontrak.
- Handover ke operasi.

#danger[Proyek selesai bukan saat coding selesai. Selesai saat deliverable diterima dan closure.]

= 10. Template

*Charter:*
> Tujuan · Scope · Stakeholder · Milestone · Budget · Authority · Risk.

*WBS dictionary:*
> ID · Nama · Deliverable · Acceptance criteria · Owner · Duration · Cost · Dependency.

*Risk register:*
> ID · Risk · Category · P · I · Score · Response · Owner · Trigger · Contingency.

*Status report:*
> Periode · Progress vs baseline · EVM · Risks · Issues · Decisions needed · Next.

= 11. Sanity check

- Apakah charter disetujui sponsor?
- Apakah WBS mencakup 100% scope?
- Apakah setiap work package punya owner?
- Apakah estimasi punya asumsi dan rentang?
- Apakah critical path dan slack dihitung?
- Apakah EVM diperbarui berkala?
- Apakah risiko punya response dan owner?
- Apakah perubahan melewati CCB?
- Apakah closure menghasilkan BAST dan lessons learned?

= 12. Sumber

- Slide ManPro: pengantar, manajer dan tim, kontrak/silabus.
- PMBOK Guide 7th edition.
- PMBOK Guide 6th edition untuk CPM, PERT, EVM klasik.
