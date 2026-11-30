#import "@preview/fletcher:0.6.0": diagram, node, edge

#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 7mm, y: 7mm),
  columns: 3,
)
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 9.2pt, lang: "id")
#set par(leading: 0.62em, spacing: 0.4em, justify: false)
#set heading(numbering: none)
#set list(indent: 0.75em, body-indent: 0.28em, spacing: 0.16em)
#set table(inset: 1.2pt, stroke: none)

#let h(body) = block(above: 0.65em, below: 0.2em)[
  #text(size: 10.8pt, weight: "bold")[#body]
  #v(-0.2em)
  #line(length: 100%, stroke: 0.65pt + black)
]

#let trap(body) = block(above: 0.18em, below: 0.18em)[
  #text(size: 7pt, weight: "bold")[TRAP] #body
]

#let fig(body, caption: none) = block(
  stroke: 0.35pt + black,
  inset: 3pt,
  width: 100%,
)[
  #body
  #if caption != none {
    v(-0.1em)
    text(size: 6.8pt, style: "italic")[#caption]
  }
]

#align(center)[
  #text(size: 12pt, weight: "bold")[MMPL · EXAM]
  #linebreak()
  #text(size: 7pt)[Metode dan Model Pengembangan Perangkat Lunak]
]
#v(0.2em)

= Protocol case study

1. *Constraint:* tim, tenggat/biaya, domain, jumlah tim/produk, scope yang ditawar.
2. *Pilih framework* yang mekanismenya menjawab constraint.
3. *Mekanisme:* sebut peran/event/artefak/fase.
4. *Alternatif:* mengapa pilihan lain kurang cocok.
5. *Risiko:* apa yang harus dijaga.

*Kalimat:* “Karena `<constraint>`, `<framework>` lebih sesuai. Mekanisme `<X>` menjawab `<Y>`. Alternatif `<Z>` kurang karena `<batas>`.”

= Peta kasus

#table(
  columns: (1fr, 1.35fr),
  [*Sinyal*], [*Pilihan + alasan*],
  [6 dev, komunikasi baik, minim aturan], [*Crystal*. Scrum: 3 peran + 5 event tetap.],
  [Tenggat 4 bulan, biaya tetap, 15 fitur/8 wajib], [*DSDM*. Crystal tidak menawar scope.],
  [30 dev, aturan kompleks, progres per fitur], [*FDD*. DSDM: progres per timebox.],
  [4 Scrum Team, integrasi gagal], [*Nexus*. FDD bukan scaling Scrum.],
  [100 dev, banyak produk, portfolio], [*SAFe*. Nexus: satu produk, tanpa portfolio.],
)

= Agile

*4 nilai:* individuals/interactions > process/tools; working software > documentation; customer collaboration > contract; responding to change > plan. Kanan tetap bernilai.

*12 prinsip:* kepuasan pelanggan; sambut perubahan; kirim sering; bisnis + dev harian; orang termotivasi; percakapan langsung; working software; ritme sustainable; kualitas teknis; simplicity; self-organizing; refleksi berkala.

*Iteratif* = perbaiki versi sama; *inkremental* = tambah bagian baru. Agile = keduanya.

#table(
  columns: (auto, 1fr),
  [Prototipe], [Pemahaman; belum tentu produksi],
  [MVP], [Hal terkecil yang memberi nilai],
  [Increment], [Hasil memenuhi DoD; belum tentu MVP],
)

*RAD:* business/data/process modeling → application generation → testing/turnover. Butuh CASE tools, developer kompeten, stakeholder paham bisnis, pengguna terlibat.

= Scrum

#table(
  columns: (auto, 1fr),
  [Peran], [PO: nilai + urutan backlog. Dev: rencana + DoD. SM: Scrum + efektivitas.],
  [Event], [Sprint, Planning, Daily, Review, Retro.],
  [Artefak], [Product Backlog, Sprint Backlog, Increment.],
  [Komitmen], [Product Goal, Sprint Goal, Definition of Done.],
  [Timebox], [Sprint ≤ 1 bulan; Planning ≤ 8 jam; Daily 15 mnt; Review ≤ 4 jam; Retro ≤ 3 jam.],
)

#fig(
  diagram(
    node((0,0), [Backlog], shape: rect, inset: 2pt),
    node((1,0), [Sprint], shape: rect, inset: 2pt),
    node((2,0), [Review], shape: rect, inset: 2pt),
    node((3,0), [Retro], shape: rect, inset: 2pt),
    edge("->"),
  ),
  caption: [Alur Scrum; Retro menghasilkan input untuk backlog berikutnya.],
)

*Alur:* PO urutkan backlog → Planning (why/what/how) → Daily → item memenuhi DoD → Increment → Review → Retro.

*Edge case:*
- Permintaan baru: negosiasi scope; jaga Sprint Goal + kualitas.
- Sprint Goal mati: hanya PO batalkan.
- Item belum DoD: kembali ke Product Backlog.
- Rilis boleh sebelum Review; Review bukan gerbang rilis.
- Sprint pertama tidak butuh Sprint Zero.
- Refinement = aktivitas berkelanjutan.

*DoD vs acceptance criteria:* DoD = standar Increment; acceptance criteria = perilaku satu item.

*Story:* “Sebagai `<peran>`, saya ingin `<kemampuan>`, supaya `<tujuan>`.” INVEST: independent, negotiable, valuable, estimable, small, testable.

= Estimasi

#table(
  columns: (auto, 1fr),
  [Story point], [Ukuran relatif; jangan konversi jam universal],
  [Planning Poker], [Vote → bahas selisih → vote ulang],
  [Velocity], [Rata-rata SP selesai per Sprint; hanya tim sama],
  [Burn-down], [Sisa; bisa naik jika scope naik],
  [Burn-up], [Done vs total scope],
)

*Contoh:* Done 10+5+22+8 = *45 SP*. Item 99% = 0. 136 SP / 12 Sprint ≈ *11,3*. Total 60, Done 20, scope +10 → sisa 50; burn-up: 20 done, total 70.

= XP

Nilai: communication, simplicity, feedback, courage, respect.

#table(
  columns: (auto, 1fr),
  [Test-first], [Red → green → refactor],
  [Pairing], [Review saat keputusan dibuat],
  [CI], [Gabung kecil + verifikasi otomatis],
  [Refactor], [Struktur membaik, perilaku tetap],
  [Small release], [Feedback cepat],
  [Whole team], [Bisnis + teknis bersama],
  [Shared ownership], [Kurangi silo],
  [Sustainable pace], [Jangan lembur],
)

#fig(
  diagram(
    node((0,0), [Red], shape: circle, inset: 1pt),
    node((1,0), [Green], shape: circle, inset: 1pt),
    node((2,0), [Refactor], shape: circle, inset: 1pt),
    edge("->"),
    edge((2,0), (0,0), "->", bend: 0.25),
  ),
  caption: [Loop TDD: tes gagal, kode minimum, rapikan.],
)

CI merah: pulihkan segera; revert jika tidak jelas. Build otomatis di branch lama ≠ CI penuh.

= Kanban

3 praktik: visualisasikan alur; kelola item aktif; perbaiki alur.

#table(
  columns: (auto, 1fr),
  [WIP], [Item mulai, belum selesai],
  [Throughput], [Item selesai per waktu],
  [Work item age], [Sejak mulai sampai sekarang],
  [Cycle time], [Mulai sampai selesai],
)

`WIP = throughput × cycle time` (rata-rata). 6 WIP, 2/hari → rata-rata 3 hari.

*Board:* `Ready → In Progress → Review → Done` + batas WIP. Review penuh: bantu selesaikan, jangan tambah WIP. Expedite eksplisit.

#table(
  columns: (auto, 1fr),
  [Crystal], [Ukuran + criticality; 7 properti Clear],
  [DSDM], [Waktu/biaya/kualitas tetap; MoSCoW; timebox 2-4 minggu],
  [FDD], [Model → feature list → plan → design → build; 2 terakhir berulang],
  [Nexus], [3-9 tim; satu backlog; satu Integrated Increment],
  [SAFe], [ART; PI Planning; portfolio; PI 8-12 minggu],
)

*MoSCoW:* Must wajib; Should penting; Could korban; Won’t di luar scope.

*FDD:* Develop Overall Model → Build Features List → Plan by Feature → Design by Feature → Build by Feature.

*Nexus:* NIT = PO + SM + anggota; Cross-Team Refinement, Nexus Planning/Daily/Review/Retro.

*SAFe:* Alignment, Transparency, Respect, Relentless Improvement; Essential, Large Solution, Portfolio, Full.

= Bank jawaban

*Kasus 1:* Crystal Clear; 7 properti; Scrum terlalu banyak ritual.
*Kasus 2:* DSDM; timebox + MoSCoW + MUS; Crystal tidak menawar scope.
*Kasus 3:* FDD; model domain + feature + owner + inspection; DSDM tidak memodelkan domain.
*Kasus 4:* Nexus; NIT + satu DoD + Nexus backlog + review gabungan.
*Kasus 5:* SAFe; ART + PI Planning + LPM; Nexus satu produk.

= Trap

#trap[Review = hasil produk; Retro = cara kerja.]
#trap[Velocity antar tim tidak sebanding.]
#trap[Item 99% belum Done.]
#trap[Review bukan syarat rilis.]
#trap[Semua fitur Must = tidak ada prioritas.]
#trap[Nexus = satu produk; SAFe = banyak produk/portfolio.]
#trap[Scrum Guide tidak mewajibkan story point/burndown/Sprint Zero.]
#trap[Kanban bukan papan tanpa WIP.]

= Rumus

- Velocity = total SP selesai / jumlah Sprint.
- Forecast = sisa backlog / velocity; beri rentang.
- Burn-down = total scope - selesai.
- `WIP = throughput × cycle time`.
- `3^5 = 243`.
- Sprint 1 bulan: Planning ≤ 8 jam, Review ≤ 4 jam, Retro ≤ 3 jam.
- DSDM Must ≤ 60% effort.
- Nexus 3-9 tim; SAFe PI 8-12 minggu.

= Matriks framework

#table(
  columns: (auto, 1fr, 1fr),
  [*Framework*], [*Mekanisme*], [*Batas*],
  [Crystal], [7 properti; proses menyesuaikan risiko], [Tidak menawar scope],
  [DSDM], [Timebox; MoSCoW; MUS], [Progres per timebox],
  [FDD], [Model domain; fitur; class owner], [Butuh domain expert],
  [Nexus], [NIT; satu DoD; Integrated Increment], [3-9 tim; satu produk],
  [SAFe], [ART; PI Planning; LPM], [Berat; butuh manajemen],
)

= Jawaban kasus lebih lengkap

*Kasus 1:* Crystal Clear (2-7 dev, satu ruangan). Mekanisme: frequent delivery, osmotic communication, easy access to expert users, reflective improvement. Scrum kurang karena 3 peran + 5 event tetap.

*Kasus 2:* DSDM. Timebox menjaga tanggal; MoSCoW memisahkan 8 Must dari 7 lain; MUS mendefinisikan rilis pertama; Foundations menyepakati prioritas. Crystal tidak punya mekanisme menawar scope.

*Kasus 3:* FDD. Develop Overall Model memetakan aturan; feature list/plan menetapkan owner; design/build + inspection menjaga kualitas; persentase fitur memberi progres. DSDM terlalu kasar dan tidak memodelkan domain.

*Kasus 4:* Nexus. NIT memastikan Integrated Increment; satu DoD; Nexus Sprint Backlog menandai dependensi; Cross-Team Refinement; Nexus Review menguji hasil gabungan. FDD bukan scaling Scrum.

*Kasus 5:* SAFe. ART + PI Planning menyelaraskan tujuan/dependensi; LPM menghubungkan strategi/anggaran; level portfolio. Nexus satu produk, tanpa portfolio.

= Agile vs traditional

#table(
  columns: (auto, 1fr, 1fr),
  [*Aspek*], [*Traditional*], [*Agile*],
  [Fokus], [Proses/rencana], [Orang/nilai],
  [Scope], [Semua dulu], [Paling penting dulu],
  [Perubahan], [Kaku], [Fleksibel],
  [Kolaborasi], [Individual], [Lintas fungsi],
  [Manajemen], [Kontrol], [Fasilitasi],
  [Pelanggan], [Awal/akhir], [Sepanjang proyek],
)

= Kanban example

#table(
  columns: (auto, 1fr),
  [Tiket A], [Mulai Senin, selesai Rabu = cycle time 2 hari],
  [Tiket B], [Mulai Selasa, belum selesai Kamis = age 2 hari],
  [Throughput], [12 tiket / 5 hari kerja = 2,4/hari],
  [Review], [Penuh = bantu review, bukan tambah WIP],
)

= Scrum vs XP vs Kanban

#table(
  columns: (auto, 1fr),
  [Scrum], [Tujuan per Sprint; peran/event/artefak],
  [XP], [Feedback teknis; TDD, pairing, CI, refactor],
  [Kanban], [Aliran kerja; WIP, pull, flow metrics],
)

*Gabungan:* Sprint Goal untuk fokus, TDD/CI untuk kualitas, WIP limit untuk alur.

= Pertanyaan refleksi

- Apa masalah nyata yang diselesaikan framework ini?
- Apa yang terjadi jika ritual dijalankan tanpa tujuan?
- Metrik apa yang bisa disalahgunakan?
- Kapan kamu menolak menambah proses atau tim?
- Apa bukti bahwa pilihan ini membantu?

= Mini decision tree

#table(
  columns: (auto, 1fr),
  [Kecil, minim aturan], [Crystal],
  [Tanggal/biaya tetap], [DSDM],
  [Domain kompleks, fitur], [FDD],
  [Beberapa Scrum Team], [Nexus],
  [Banyak produk/portfolio], [SAFe],
)

= Glosarium

#table(
  columns: (auto, 1fr),
  [Increment], [Hasil memenuhi DoD],
  [Velocity], [Rata-rata SP selesai/Sprint],
  [WIP], [Item mulai, belum selesai],
  [Cycle time], [Mulai sampai selesai],
  [MUS], [Minimum Usable SubseT],
  [NIT], [Nexus Integration Team],
  [ART], [Agile Release Train],
  [LPM], [Lean Portfolio Management],
)

= Template jawaban

1. *Constraint:* sebut angka/keadaan kasus.
2. *Pilihan:* satu framework, bukan daftar.
3. *Mekanisme:* peran/event/artefak/fase yang relevan.
4. *Alternatif:* satu batas spesifik.
5. *Risiko:* satu hal yang dijaga.

*Contoh:* “Karena 30 developer dan aturan kompleks, FDD lebih sesuai. Model domain dan feature list menjawab kompleksitas; DSDM kurang karena progres per timebox.”

= Kesalahan umum

- Memilih framework karena populer.
- Menjelaskan definisi tanpa mekanisme.
- Membandingkan alternatif dengan alasan umum.
- Lupa risiko/asumsi.
- Menyarankan scaling sebelum dependensi diperbaiki.
- Menyamakan banyak proses dengan kendali.

= Ringkasan satu menit

- Scrum: tujuan + inspeksi.
- XP: feedback teknis.
- Kanban: aliran.
- Crystal: risiko + ukuran tim.
- DSDM: tanggal tetap, scope ditawar.
- FDD: fitur + model domain.
- Nexus: integrasi satu produk.
- SAFe: koordinasi banyak tim/produk.
