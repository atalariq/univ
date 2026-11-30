#set page(
  paper: "a4",
  margin: (x: 15mm, y: 15mm),
  columns: 2,
  header: context [
    #set text(size: 7pt, font: "Liberation Sans")
    #line(length: 100%, stroke: 0.4pt + black)
    #v(-0.6em)
    #grid(columns: (1fr, 1fr), align: (left, right), [RKPL · EXAM], [Rekayasa Kebutuhan Perangkat Lunak])
    #v(-0.2em)
    #line(length: 100%, stroke: 0.4pt + black)
  ],
  footer: context [
    #set text(size: 7pt, font: "Liberation Sans")
    #align(center)[#counter(page).display() / #counter(page).final().first()]
  ],
)
#set text(font: ("Libertinus Serif", "DejaVu Serif"), size: 10pt, lang: "id")
#set par(leading: 0.68em, spacing: 0.5em, justify: true)
#set heading(numbering: none)
#set list(indent: 0.8em, body-indent: 0.3em, spacing: 0.2em)
#set table(inset: 1.5pt, stroke: none)

#let h(body) = block(above: 0.9em, below: 0.3em)[
  #text(size: 11.5pt, weight: "bold")[#body]
  #v(-0.2em)
  #line(length: 100%, stroke: 0.5pt + black)
]

#let trap(body) = block(above: 0.25em, below: 0.25em)[
  #text(size: 7.2pt, weight: "bold")[TRAP] #body
]

#align(center)[
  #text(size: 17pt, weight: "bold")[Rekayasa Kebutuhan Perangkat Lunak]
  #linebreak()
  #text(size: 8.5pt)[Elicitation · Analysis · Validation · SRS · RM · Tools]
]
#v(0.3em)

= Fondasi

*Tiga makna requirement:* kebutuhan pengguna, kewajiban sistem, representasi tertulis.

*Empat aktivitas:* elicitation, documentation/specification, validation/negotiation, management (melintang).

*Tiga tingkat:* stakeholder, system, software.

*Ponderous:* lengkap di awal, fase terbatas (Waterfall). *Lightweight:* saat dibutuhkan, berkelanjutan (XP).

*Tiga jenis:* functional, quality/NFR, constraint.

#trap[Sekitar 60% kesalahan proyek berasal dari requirements; biaya perbaikan naik 20x di coding, 100x di acceptance.]

= Elicitation

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Interview*], [Mendalam; tertutup untuk data, terbuka untuk alasan],
  [*Workshop*], [Banyak stakeholder, konflik, prioritas],
  [*Observation*], [Proses nyata yang sulit dijelaskan],
  [*Prototype*], [Kebutuhan dinilai saat terlihat],
  [*Documents*], [Regulasi, sistem lama, dokumen warisan],
  [*Questionnaire*], [Banyak responden, terstruktur],
)

*Empat sindrom:* Yes But; Undiscovered Ruins; User and Developer; Sins of predecessors.

*Interview:* orang tepat; pertanyaan masalah, bukan solusi; jangan satu per satu jika lintas peran; konfirmasi ulang.

*Brainstorming:* The Storm menghasilkan, The Calm menyaring; moderator + scribe.

#trap[Ucapan pengguna bukan otomatis requirement final. Wants ≠ needs.]

= Analysis

*Tiga pemeriksaan:* necessity; consistency/completeness; feasibility.

*Checklist:* premature design, gabungan requirement, gold plating, non-standar, tidak sesuai tujuan, ambigu, tidak realistis, tidak testable.

*Interaction matrix:* `1` konflik; `1000` overlap; `0` independen.

*Negosiasi:* discussion → prioritization → agreement. Konflik = perbedaan prioritas.

*Model:* data (ER/class), functional (DFD/activity), behavioral (state chart).

#trap[Analysis menjawab what; bukan how. “Pakai Redis” adalah desain.]

= VORD

1. Viewpoint.
2. Service per viewpoint.
3. Data dan control.
4. Konflik antar-viewpoint.
5. Template.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Viewpoint*], [Siapa berkepentingan],
  [*Service*], [Apa yang dibutuhkan],
  [*Data*], [Dibaca/ditulis],
  [*Control*], [Event/keadaan pemicu],
  [*Issue*], [Konflik/pertanyaan],
)

#trap[VORD menemukan viewpoint yang terlewat; bukan pengganti use case atau SRS.]

= Validation

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Validation*], [Build the right product; bandingkan tujuan stakeholder],
  [*Verification*], [Build the product right; bandingkan spesifikasi],
  [*Analysis*], [Have we got the right requirements? Bahan mentah],
  [*Validation*], [Have we got the requirements right? Draft final],
)

*Enam tahap:* plan → distribute → prepare → meet → follow up → review ulang.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Clarification*], [Tulis ulang],
  [*Missing info*], [Tanya stakeholder],
  [*Conflict*], [Negosiasi],
  [*Unrealistic*], [Versi realistis],
)

*Reviewer:* domain expert + end user. *Checklist:* jelas, tidak redundan, lengkap, tidak ambigu, konsisten, terorganisasi, standar, traceable.

#trap[Pre-review menyelesaikan typo/missing info dulu agar waktu review tidak habis.]

= SRS dan standar

*User view:* ConOps, Volere. *Developer view:* SRS, 29148.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*IEEE 1362*], [ConOps: current, justification, proposed],
  [*IEEE 830*], [SRS lama: intro, overall, specific],
  [*ISO/IEC/IEEE 29148*], [Stakeholder/system/software; shall/should/may; traceability],
  [*Volere*], [27 bagian: drivers, constraints, functional, NFR, issues],
)

*SRS 29148:* introduction; overall; functional; non-functional; interfaces; appendices.

*Snow card:* ID, type, description, rationale, originator, fit criterion, conflicts, history, rating.

#trap[“Respons cepat” bukan fit criterion. “p95 < 2 detik” adalah.]

= Requirements management

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Attributes*], [ID, nama, versi, sumber, stabilitas, risiko, prioritas],
  [*Views*], [Filter per peran; condensed view],
  [*Prioritization*], [Ranking, top-ten, Kano, Wiegers, AHP, QFD],
  [*Traceability*], [Pre-RS, antar-requirement, post-RS],
  [*Versioning*], [Versi, konfigurasi, baseline],
  [*Change*], [CR, impact analysis, CCB],
  [*Measurement*], [Metrik produk dan proses],
)

*Traceability:* pre-RS (asal), antar-requirement (derives/refines/replaces), post-RS (desain/kode/tes).

*Versioning:* `v1.2` = versi 1, inkremen 2; perubahan besar menaikkan versi dan mereset inkremen. *Configuration* = set versi konsisten. *Baseline* = konfigurasi stabil untuk rilis.

*CR:* CR → impact → cost-benefit → setuju/tolak → prioritas → rilis → implementasi/validasi.

#trap[2.000 requirement = 4 juta sel matriks. Gunakan graf/tool, bukan spreadsheet raksasa.]

= Tools

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*RD tools*], [Elicitation, prototyping, modeling],
  [*RM tools*], [Versi, atribut, tracing, status],
)

*Seleksi:* criteria → weight → demo → score → weighted total → pilot → decide.

*TCO:* lisensi + maintenance + instalasi + administrasi + dukungan + pelatihan.

#trap[Tool tidak menggantikan proses, pelatihan, disiplin, dan peer review.]

= Pola jawaban

1. Sebut jenis requirement.
2. Sebut stakeholder dan sumber.
3. Pilih teknik elicitation dengan alasan.
4. Sebut pemeriksaan analysis.
5. Tulis requirement dengan `shall` dan fit criterion.
6. Sebut cara validasi dan traceability.

= Latihan cepat

1. *Validation vs verification?* Right product vs product right.
2. *Analysis vs validation?* Bahan mentah vs draft final.
3. *Empat sindrom?* Yes But, Undiscovered Ruins, User/Developer, Sins.
4. *Matrix values?* 1 conflict, 1000 overlap, 0 independent.
5. *Enam review?* Plan, distribute, prepare, meet, follow up, review.
6. *Traceability types?* Pre-RS, antar, post-RS.
7. *Versioning?* v1.2 = versi 1, inkremen 2.
8. *Tool selection?* Criteria, weight, demo, score, total, pilot, decide.

= Teknik per situasi

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Banyak stakeholder, konflik*], [Workshop, negosiasi],
  [*Proses kerja sulit dijelaskan*], [Observation, apprenticeship],
  [*Kebutuhan sulit dibayangkan*], [Prototype, storyboard],
  [*Banyak responden*], [Questionnaire],
  [*Regulasi/warisan*], [Document analysis],
  [*Pemahaman mendalam*], [Interview terbuka],
)

= Checklist SRS

- Purpose dan scope jelas.
- Stakeholder dan user characteristics disebut.
- Functional requirement punya input, processing, output.
- NFR punya fit criterion.
- Tidak ada requirement yang bertentangan.
- Tidak ada “TBD” tanpa owner/tenggat.
- External interface disebut.
- Traceability ke tujuan dan test ada.
- Istilah dan singkatan konsisten.
- QA bisa membuat test case tanpa bertanya maksud.

= Model answer

*Pertanyaan:* sistem pinjaman buku. Tentukan stakeholder, dua requirement, satu NFR, dan cara validasi.

*Jawaban:* stakeholder: pustakawan, anggota, admin, auditor. FR-01: sistem mencatat waktu pengembalian sampai menit terdekat. FR-02: sistem menghitung denda berdasarkan keterlambatan. NFR: pencarian katalog p95 < 1 detik untuk 10.000 judul. Validasi: review dengan pustakawan dan anggota, cek fit criterion, lalu trace ke test case.

= Istilah

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Elicitation*], [Menggali kebutuhan],
  [*Validation*], [Build right product],
  [*Verification*], [Build product right],
  [*VORD*], [Viewpoint-oriented requirements definition],
  [*Fit criterion*], [Ukuran yang membuat requirement bisa diuji],
  [*Baseline*], [Konfigurasi stabil untuk rilis],
  [*CCB*], [Change control board],
  [*Traceability*], [Jejak requirement ke asal/desain/tes],
)
