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
  #text(size: 22pt, weight: "bold", fill: blue)[RKPL · INDUSTRY QUICKREF]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Rekayasa Kebutuhan Perangkat Lunak]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[Elicitation · Analysis · Validation · SRS · RM · Tools]
]

#v(0.5em)

= Peta proses

#block(fill: rgb("#f7f9fc"), stroke: 0.5pt + rgb("#c9d2dc"), inset: 10pt, radius: 2pt, width: 100%)[
  #text(size: 9.5pt)[
    *Stakeholder* → *Elicitation* → *Analysis* → *Specification* → *Validation* → *Baseline* → *Change management*
  ]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#555"))[
    Management berjalan melintang. Validasi bukan tahap sekali jalan; setiap perubahan harus melewati analisis dampak.
  ]
]

= 1. Jenis requirement

#table(
  columns: (auto, 1fr),
  [*Functional*], [Perilaku dan fungsi sistem: “apa yang dilakukan”],
  [*Quality/NFR*], [Kualitas: performance, security, usability, reliability],
  [*Constraint*], [Batas yang tidak bisa dikendalikan tim: regulasi, teknologi, anggaran],
)

#warn[
  *Requirement bukan desain.* “Sistem menyimpan data di Redis” adalah how. Tulis kebutuhan perilaku dan kualitasnya.
]

= 2. Elicitation

#table(
  columns: (auto, 1fr),
  [*Interview*], [Eksplorasi mendalam; tertutup untuk data, terbuka untuk alasan],
  [*Workshop*], [Banyak stakeholder, konflik, prioritas],
  [*Observation*], [Proses kerja nyata yang sulit dijelaskan],
  [*Prototype*], [Kebutuhan yang lebih mudah dinilai saat terlihat],
  [*Document analysis*], [Regulasi, sistem lama, dokumen warisan],
  [*Questionnaire*], [Banyak responden, pertanyaan terstruktur],
)

*Empat sindrom:*

- Yes, But: setuju di awal, menolak hasil.
- Undiscovered Ruins: kebutuhan yang belum ditemukan dianggap tidak ada.
- User and Developer: bahasa dan prioritas berbeda.
- Sins of predecessors: kebutuhan terpengaruh sistem lama yang buruk.

*Interview checklist:*

- Wawancarai orang yang tepat, bukan hanya yang mudah ditemui.
- Tanyakan masalah, bukan langsung solusi.
- Jangan wawancara satu per satu jika isu lintas peran.
- Konfirmasi ulang; ucapan pengguna bukan otomatis requirement final.

#note[
  *Brainstorming:* The Storm menghasilkan ide, The Calm menyaring. Scribe mencatat, moderator menjaga fokus.
]

= 3. Analysis

*Tiga pemeriksaan:*

1. *Necessity:* apakah requirement berkontribusi pada tujuan bisnis?
2. *Consistency/completeness:* apakah ada konflik atau layanan yang terlewat?
3. *Feasibility:* apakah realistis terhadap biaya, jadwal, dan teknologi?

*Analysis checklist:* premature design, gabungan requirement, gold plating, non-standar, tidak sesuai tujuan, ambigu, tidak realistis, tidak testable.

*Interaction matrix:* `1` konflik, `1000` overlap, `0` independen.

*Negosiasi:* discussion → prioritization → agreement. Konflik adalah perbedaan prioritas, bukan kegagalan.

*Model:* data (ER/class), functional (DFD/activity), behavioral (state chart).

= 4. VORD

1. Identifikasi viewpoint.
2. Kumpulkan service per viewpoint.
3. Analisis data dan control.
4. Temukan konflik antar-viewpoint.
5. Isi template VORD.

#table(
  columns: (auto, 1fr),
  [Viewpoint], [Siapa yang punya kepentingan],
  [Service], [Apa yang dibutuhkan viewpoint],
  [Data], [Data yang dibaca/ditulis],
  [Control], [Event/keadaan yang memicu],
  [Issue], [Konflik atau pertanyaan],
)

#warn[
  VORD membantu menemukan viewpoint yang terlewat; ia tidak menggantikan use case atau spesifikasi final.
]

= 5. Validation

#table(
  columns: (auto, 1fr),
  [*Validation*], [Build the right product; bandingkan dengan tujuan stakeholder],
  [*Verification*], [Build the product right; bandingkan dengan spesifikasi],
  [*Analysis*], [Have we got the right requirements? Bahan mentah],
  [*Validation stage*], [Have we got the requirements right? Draft final],
)

*Enam tahap review:* plan → distribute → prepare → meet → follow up → review ulang.

#table(
  columns: (auto, 1fr),
  [Need clarification], [Tulis ulang lebih jelas],
  [Missing information], [Tanya stakeholder],
  [Conflict], [Negosiasi],
  [Unrealistic], [Sepakati versi realistis],
)

#note[
  *Pre-review:* selesaikan typo dan missing info dulu agar waktu review tidak habis. Reviewer wajib mencakup domain expert dan end user.
]

= 6. SRS dan standar

*Dua tingkat:* user view (ConOps, Volere) dan developer view (SRS, 29148).

#table(
  columns: (auto, 1fr),
  [*IEEE 1362*], [ConOps: current system, justification, proposed system],
  [*IEEE 830*], [SRS lama: introduction, overall description, specific requirements],
  [*ISO/IEC/IEEE 29148*], [Stakeholder/system/software, shall/should/may, traceability],
  [*Volere*], [27 bagian: drivers, constraints, functional, NFR, project issues],
)

*Struktur SRS 29148:* introduction; overall description; functional; non-functional; external interfaces; appendices.

*Snow card:* ID, type, description, rationale, originator, fit criterion, conflicts, history, rating.

#warn[
  *Fit criterion* membuat requirement bisa diuji. “Respons cepat” bukan fit criterion; “p95 < 2 detik” adalah.
]

= 7. Requirements management

#table(
  columns: (auto, 1fr),
  [Attributes], [ID, nama, versi, sumber, stabilitas, risiko, prioritas],
  [Views], [Filter per peran; condensed view untuk agregat],
  [Prioritization], [Ranking, top-ten, Kano, Wiegers, AHP, QFD],
  [Traceability], [Pre-RS, antar-requirement, post-RS],
  [Versioning], [Versi, konfigurasi, baseline],
  [Change management], [CR, impact analysis, CCB],
  [Measurement], [Metrik produk dan proses],
)

*Traceability:*

- Pre-RS: asal requirement.
- Antar-requirement: derives/refines/replaces.
- Post-RS: desain, kode, tes.

*Versioning:* `v1.2` = versi 1, inkremen 2. Perubahan besar menaikkan versi dan mereset inkremen.

*Configuration:* satu set versi konsisten. *Baseline:* konfigurasi stabil yang dibagikan dan dipakai merencanakan rilis.

*Change request:* CR → impact analysis → cost-benefit → setuju/tolak → prioritaskan → rilis → implementasi/validasi.

#danger[
  *Tanpa traceability*, perubahan requirement meninggalkan desain dan test case yang basi. Matriks 2.000 requirement = 4 juta sel; gunakan graf/tool.
]

= 8. RE dan RM tools

#table(
  columns: (auto, 1fr),
  [RD tools], [Elicitation, prototyping, modeling; dampak lebih kecil],
  [RM tools], [Versi, atribut, tracing, status; dampak lebih besar],
)

*Tujuh langkah seleksi:* criteria → weight → demo → score → weighted total → pilot → decide.

*TCO:* lisensi + maintenance + instalasi + administrasi + dukungan + pelatihan.

#warn[
  Jangan membuat tool sendiri. Tool tidak menggantikan proses, pelatihan, disiplin, dan peer review.
]

= 9. Template

*Requirement line:*
> `REQ-01` Sistem *harus* `<perilaku>` ketika `<kondisi>` sehingga `<hasil>`.

*Snow card:*
> `ID` · Type · Description · Rationale · Originator · Fit criterion · Conflicts · History.

*Review finding:*
> `ID` · Problem type · Evidence · Action · Owner · Due.

*Change request:*
> `CR-ID` · Requirement · Reason · Impact · Cost/risk · Decision · Target release.

= 10. Sanity check

- Apakah setiap requirement punya sumber dan tujuan bisnis?
- Apakah requirement ambigu, gabungan, atau gold plating?
- Apakah NFR punya fit criterion?
- Apakah reviewer mencakup domain expert dan end user?
- Apakah masalah review punya owner dan due date?
- Apakah requirement bisa ditelusuri ke desain dan test?
- Apakah baseline dan change request tercatat?
- Apakah tool memperbaiki proses, bukan menutupi proses yang rusak?

= 11. Sumber

- Slide RKPL: introduction, elicitation 1/2, analysis/modeling, VORD, validation, SRS standards, requirement management, RE tools.
- Wiegers dan Beatty, *Software Requirements*, 3rd edition.
- ISO/IEC/IEEE 29148:2018.
- Volere requirements template.
