#set page(
  paper: "a4",
  margin: (x: 15mm, y: 15mm),
  columns: 2,
  header: context [
    #set text(size: 7pt, font: "Liberation Sans")
    #line(length: 100%, stroke: 0.4pt + black)
    #v(-0.6em)
    #grid(columns: (1fr, 1fr), align: (left, right), [MANPRO · EXAM], [Manajemen Proyek])
    #v(-0.2em)
    #line(length: 100%, stroke: 0.4pt + black)
  ],
  footer: context [
    #set text(size: 7pt, font: "Liberation Sans")
    #align(center)[#counter(page).display() / #counter(page).final().first()]
  ],
)
#set text(font: ("Libertinus Serif", "DejaVu Serif"), size: 10.5pt, lang: "id")
#set par(leading: 0.7em, spacing: 0.52em, justify: true)
#set heading(numbering: none)
#set list(indent: 0.8em, body-indent: 0.3em, spacing: 0.2em)
#set table(inset: 1.5pt, stroke: none)

#let h(body) = block(above: 0.9em, below: 0.3em)[
  #text(size: 12pt, weight: "bold")[#body]
  #v(-0.2em)
  #line(length: 100%, stroke: 0.5pt + black)
]

#let trap(body) = block(above: 0.25em, below: 0.25em)[
  #text(size: 7.2pt, weight: "bold")[TRAP] #body
]

#align(center)[
  #text(size: 18pt, weight: "bold")[Manajemen Proyek]
  #linebreak()
  #text(size: 8.5pt)[PMBOK · WBS · CPM/PERT · EVM · Risk · Closure]
]
#v(0.3em)

= Fondasi

*Proyek:* usaha sementara untuk menghasilkan produk, layanan, atau hasil unik. *Manajemen proyek:* penerapan pengetahuan, skill, tool, dan teknik untuk memenuhi kebutuhan proyek.

*Triple constraint:* scope, time, cost; quality di tengah. Perubahan satu sisi menekan sisi lain.

*Project charter:* dokumen pembuka; tujuan, scope, stakeholder, milestone, anggaran, otoritas manajer.

*Baseline:* scope + schedule + cost yang disetujui. Perubahan setelah baseline harus lewat change control.

#trap[Proyek bukan operasi rutin. Jika tidak ada batas waktu dan hasil unik, itu operasi.]

= WBS

*WBS:* dekomposisi deliverable menjadi work package.

*Aturan:*

- 100% rule: semua pekerjaan proyek ada di WBS, tidak lebih.
- Deliverable-oriented, bukan department-oriented.
- Mutually exclusive; tidak ada pekerjaan ganda.
- Work package biasanya 8-80 jam.
- Setiap work package punya owner, output, dan acceptance criteria.

*WBS dictionary:* ID, nama, deskripsi, deliverable, owner, durasi, biaya, dependency.

#trap[WBS bukan daftar aktivitas. Aktivitas diturunkan dari work package.]

= Estimasi

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Analogous*], [Berdasarkan proyek mirip; cepat, kurang akurat],
  [*Bottom-up*], [Estimasi per work package; akurat, mahal],
  [*Three-point*], [Optimistic, most likely, pessimistic],
  [*Parametric*], [Rumus/unit rate; misalnya biaya per fitur],
)

*PERT:*

`E = (O + 4M + P) / 6`
`SD = (P - O) / 6`
`Variance = SD²`

Contoh: O=4, M=6, P=14 → E=7; SD=1,67.

#trap[Estimasi bukan komitmen. Beri rentang dan asumsi.]

= CPM

*Forward pass:* `ES = max(EF predecessor)`, `EF = ES + duration`.
*Backward pass:* `LF = min(LS successor)`, `LS = LF - duration`.
*Slack/float:* `LS - ES` atau `LF - EF`.

*Critical path:* jalur terpanjang, slack 0, menentukan durasi proyek. Bisa lebih dari satu.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Crashing*], [Tambah resource; biaya naik],
  [*Fast tracking*], [Paralelkan aktivitas; risiko rework naik],
)

#trap[Critical path bukan jalur terpendek. Jalur dengan slack 0.]

= EVM

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*PV*], [Planned value: anggaran pekerjaan terjadwal],
  [*EV*], [Earned value: anggaran pekerjaan selesai],
  [*AC*], [Actual cost: biaya aktual],
  [*BAC*], [Budget at completion],
)

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*CV*], [`EV - AC`; positif = di bawah anggaran],
  [*SV*], [`EV - PV`; positif = lebih cepat],
  [*CPI*], [`EV / AC`; >1 = efisien],
  [*SPI*], [`EV / PV`; >1 = cepat],
  [*EAC*], [`BAC / CPI`; jika kinerja berlanjut],
  [*ETC*], [`EAC - AC`],
  [*VAC*], [`BAC - EAC`],
  [*TCPI*], [`(BAC - EV) / (BAC - AC)`],
)

#trap[SPI/CV berbasis jadwal dan biaya, bukan kualitas. Proyek bisa “cepat” tetapi cacat.]

= Risiko

*Risk register:* ID, risiko, kategori, probability, impact, score, response, owner, trigger, contingency.

*EMV:* `probability × impact`.

*Respons negatif:* avoid, transfer, mitigate, accept.
*Respons positif:* exploit, share, enhance, accept.

#trap[Risk bukan issue. Risiko belum terjadi; issue sudah terjadi.]

= Stakeholder dan tim

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Power/interest*], [Manage closely, keep satisfied, keep informed, monitor],
  [*Salience*], [Power, legitimacy, urgency],
  [*Functional*], [Manajer fungsional memegang otoritas],
  [*Projectized*], [Manajer proyek memegang otoritas penuh],
  [*Matrix*], [Otoritas dibagi; weak/balanced/strong],
)

*Communication channels:* `n(n - 1) / 2`.

#trap[Stakeholder bukan hanya customer. Sponsor, auditor, vendor, dan tim support juga.]

= Kualitas dan closure

*Cost of quality:* prevention + appraisal + internal failure + external failure. Prevention lebih murah daripada external failure.

*Closing:* verifikasi deliverable, BAST, arsip dokumen, lessons learned, rilis resource, tutup kontrak.

#trap[Proyek selesai bukan saat kode selesai. Selesai saat deliverable diterima dan closure dilakukan.]

= Pola jawaban

1. Sebut tujuan, scope, dan constraint.
2. Pilih tool: WBS untuk scope, CPM/PERT untuk jadwal, EVM untuk kontrol.
3. Tulis formula dan substitusi.
4. Sebut asumsi dan risiko.
5. Sebut keputusan dan metrik.

= Latihan cepat

1. *WBS 100% rule?* Semua pekerjaan tercakup, tidak ada tambahan di luar.
2. *Work package?* Unit terkecil WBS, biasanya 8-80 jam.
3. *PERT E?* `(O + 4M + P) / 6`.
4. *Critical path?* Jalur terpanjang, slack 0.
5. *CPI > 1?* Di bawah anggaran.
6. *SPI < 1?* Lebih lambat dari jadwal.
7. *EAC?* `BAC / CPI` jika kinerja berlanjut.
8. *Risk vs issue?* Belum terjadi vs sudah terjadi.
9. *Respons risiko negatif?* Avoid, transfer, mitigate, accept.
10. *Closure?* BAST, arsip, lessons learned.

= Contoh CPM

#table(
  columns: (auto, auto, auto, auto, auto),
  stroke: none,
  [*Act*], [*Dur*], [*Pred*], [*ES/EF*], [*LS/LF*],
  [A], [3], [-], [0/3], [0/3],
  [B], [4], [A], [3/7], [3/7],
  [C], [2], [A], [3/5], [5/7],
  [D], [5], [B,C], [7/12], [7/12],
)

Critical path: A → B → D = 12. Slack C = `5 - 3 = 2`.

= Contoh EVM

BAC = 100; PV = 40; EV = 30; AC = 50.

- `CV = 30 - 50 = -20` (over budget).
- `SV = 30 - 40 = -10` (behind schedule).
- `CPI = 30/50 = 0,60`; `SPI = 30/40 = 0,75`.
- `EAC = 100/0,60 = 166,7`; `ETC = 116,7`; `VAC = -66,7`.

= Change control

`Request` → `impact analysis` → `CCB decision` → `update baseline` → `communicate` → `implement` → `verify`.

#trap[Perubahan setelah baseline tanpa CCB = scope creep.]

= Kualitas dan procurement

*Cost of quality:* prevention, appraisal, internal failure, external failure. Prevention lebih murah daripada external failure.

*Procurement:* fixed-price (risiko vendor), cost-reimbursable (risiko buyer), time and material (risiko dibagi).

#trap[Vendor fixed-price bukan berarti risiko hilang; kualitas dan scope tetap harus diawasi.]

= Siklus dan organisasi

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Initiating*], [Charter, stakeholder awal],
  [*Planning*], [Scope, WBS, jadwal, biaya, risiko],
  [*Executing*], [Deliverable, tim, komunikasi],
  [*Monitoring*], [EVM, perubahan, kualitas],
  [*Closing*], [BAST, arsip, lessons learned],
)

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Functional*], [Otoritas di manajer fungsi],
  [*Projectized*], [Otoritas penuh di manajer proyek],
  [*Matrix*], [Dibagi; weak/balanced/strong],
)

*Komunikasi:* `n(n-1)/2` channel untuk n orang.

*Power/interest:* high power-high interest = manage closely; high power-low interest = keep satisfied; low power-high interest = keep informed; low-low = monitor.

= Glosarium

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Charter*], [Dokumen pembuka proyek],
  [*WBS*], [Dekomposisi deliverable],
  [*Baseline*], [Scope + schedule + cost disetujui],
  [*CPM*], [Critical Path Method],
  [*PERT*], [Estimasi tiga titik],
  [*EVM*], [Earned Value Management],
  [*CCB*], [Change control board],
  [*BAST*], [Berita Acara Serah Terima],
)

= Trap ujian

#trap[WBS bukan jadwal. WBS = deliverable; jadwal = urutan aktivitas.]
#trap[Critical path = jalur terpanjang, bukan terpendek.]
#trap[Slack negatif berarti jadwal sudah terlambat.]
#trap[CPI/SPI > 1 bukan otomatis bagus; kualitas bisa turun.]
#trap[EAC bukan tambahan biaya; itu proyeksi total.]
#trap[Risk belum terjadi; issue sudah terjadi.]
#trap[Scope creep = perubahan tanpa CCB.]
#trap[Proyek selesai saat deliverable diterima dan closure, bukan saat coding selesai.]
