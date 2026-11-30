#import "@preview/simple-cheatsheet:0.1.0": cheatsheet, container

#show: cheatsheet.with(
  info: (
    title: "MMPL · INDUSTRY",
    authors: ("Atalariq Barra Hadinugraha",),
  ),
  headers: (align: center, numbering: false),
  layout: (
    font-size: 8.2pt,
    margin: (x: 9pt, y: 16pt),
    columns: (count: 3, gutter: 6pt),
  ),
)

#set par(leading: 0.62em, spacing: 0.4em, justify: false)
#set list(indent: 0.85em, body-indent: 0.3em, spacing: 0.25em)
#set table(inset: 1.6pt, stroke: 0.25pt + rgb("#b9c3d0"))
#set text(font: ("Liberation Sans", "DejaVu Sans"))

#let warn(body) = block(
  fill: rgb("#fff8e6"),
  stroke: (left: 2pt + rgb("#a66a00")),
  inset: (x: 4pt, y: 3pt),
  radius: 1pt,
  width: 100%,
)[*[!]* #body]

#let check(body) = text(fill: rgb("#1f5c2e"))[✓] + " " + body

= Pilih cara kerja
#table(
  columns: (1.05fr, 1.35fr),
  [*Masalah*], [*Mulai dari*],
  [Butuh tujuan per periode + inspeksi], [Scrum],
  [Perubahan kecil merusak kode], [XP],
  [Pekerjaan menumpuk di satu tahap], [Kanban],
  [Tanggal/biaya tetap, scope ditawar], [DSDM],
  [Tim kecil, minim aturan, risiko rendah], [Crystal],
  [Domain kompleks, progres per fitur], [FDD],
  [Beberapa Scrum Team satu produk], [Nexus],
  [Banyak tim/produk + portfolio], [SAFe],
)

*Urutan diagnosis:*
1. Apa yang mahal sekarang: waktu rilis, kualitas, atau koordinasi?
2. Di mana pekerjaan menumpuk?
3. Apa yang boleh ditawar: scope, tanggal, biaya, atau kualitas?
4. Berapa tim dan produk yang saling bergantung?
5. Apa yang sudah berjalan, dan apa yang jangan diubah dulu?

= Jalankan Sprint
*Sebelum Sprint:*
- Product Backlog terurut, item teratas cukup jelas.
- Sprint Goal satu kalimat, bernilai, bisa diperiksa.
- Kapasitas tim realistis; libur/on-call dihitung.
- Dependensi eksternal sudah diangkat.

*Sprint Goal template:*
> “`<pengguna>` bisa `<hasil>` tanpa `<risiko utama>`.”

*Definition of Done checklist:*
#check[Tes yang relevan lolos]
#check[Kode di mainline dan build hijau]
#check[Tidak ada bug blocker]
#check[Dokumentasi/operasi diperbarui]
#check[Acceptance criteria terpenuhi]
#check[Bisa dirilis tanpa langkah manual rahasia]

*Selama Sprint:*
- Daily: hambatan + perubahan rencana, bukan laporan status.
- Refinement: pecah item besar, tambah acceptance criteria, cek dependensi.
- Scope baru: negosiasi dengan PO; lindungi Sprint Goal + kualitas.
- Jangan bekukan total atau menerima semua permintaan.

*Selesai Sprint:*
- Demo hasil yang memenuhi DoD, bukan slide.
- Review: keputusan produk berikutnya.
- Retro: maksimal 2 tindakan dengan pemilik dan tenggat.

= Backlog dan estimasi
*User story template:*
> “Sebagai `<peran>`, saya ingin `<kemampuan>`, supaya `<tujuan>`.”

*INVEST checklist:*
- Independent, negotiable, valuable, estimable, small, testable.
- Kalau terlalu besar: pecah per alur, bukan per layer teknis.
- Acceptance criteria: Given/When/Then atau daftar perilaku yang bisa diuji.

*Estimasi:*
- Story point = ukuran relatif, bukan jam.
- Planning Poker: vote individual -> bahas asumsi -> vote ulang.
- Affinity: kelompokkan banyak item, lalu beri ukuran.
- Velocity = rata-rata SP selesai per Sprint; hanya untuk tim yang sama.

*Forecast:*
- `Sprint tersisa ≈ sisa backlog / velocity rata-rata`.
- Beri rentang, bukan satu angka.
- Perbarui setelah ada data Sprint baru.

#warn[Velocity dipakai untuk menekan tim -> orang membesarkan poin atau memecah item tanpa nilai. Pakai untuk forecast, bukan peringkat.]

= Perbaiki aliran
*Definition of Workflow:*
- Unit kerja dan jenis item.
- Titik mulai dan selesai.
- Status dan kebijakan perpindahan.
- Batas WIP.
- SLE: “85% item selesai <= `<n>` hari sejak mulai.”

*Papan minimal:*
`Ready -> In Progress -> Review -> Done` + batas WIP per kolom.

*Metrik:*
#table(
  columns: (auto, 1fr),
  [WIP], [Item mulai, belum selesai],
  [Throughput], [Item selesai per waktu],
  [Work item age], [Sejak mulai sampai sekarang],
  [Cycle time], [Mulai sampai selesai],
)

*Little's Law:* `WIP = throughput × cycle time`.
- 6 WIP, 2/hari -> rata-rata 3 hari.
- WIP naik tanpa throughput naik -> cycle time membengkak.

*Diagnosis:*
- Review menumpuk -> tambah reviewer, kecilkan batch, atau ubah kebijakan.
- Item tua -> cari blocker, jangan tambah WIP.
- Insiden -> kebijakan expedite eksplisit, satu slot, terlihat di papan.
- Semua urgent -> tidak ada prioritas; buat kelas layanan.

= Kualitas teknis
*XP checklist:*
- Test-first untuk perilaku baru; tes regresi untuk bug.
- Pairing pada perubahan berisiko atau kode asing.
- CI: gabung kecil, build otomatis, tes, hasil terlihat.
- Refactor setelah ada jaring tes.
- Rilis kecil dan sering.
- Shared ownership + coding standard.
- Sustainable pace; lembur bukan strategi.

*CI merah:*
1. Hentikan penggabungan baru.
2. Perbaiki jika penyebab jelas.
3. Revert jika tidak jelas; lanjutkan investigasi.
4. Tambah tes yang menangkap kegagalan itu.
5. Catat penyebab di retro.

*Review kode:*
- Periksa perilaku, batas modul, error handling, tes.
- Batasi ukuran PR; PR besar menurunkan kualitas review.
- Jangan memakai review untuk menutupi tidak adanya tes.

= Permintaan mendadak
*Alur:*
1. Catat permintaan di backlog, jangan langsung kerjakan.
2. Nilai dampak ke Sprint Goal.
3. Pilih: tukar scope, tunda, atau batalkan Sprint (hanya PO).
4. Jika insiden: aktifkan expedite; catat siapa yang terganggu.
5. Setelah selesai: kembali ke WIP normal, evaluasi penyebab.

*Pertanyaan:* apakah ini mengubah tujuan Sprint, atau hanya menambah pekerjaan? Jika hanya menambah, negosiasikan scope.

= Scaling
*Nexus jika:*
- 3-9 Scrum Team, satu produk, satu backlog.
- Dependensi antar tim nyata.
- Butuh satu Integrated Increment tiap Sprint.

*SAFe jika:*
- Banyak tim/produk dan unit bisnis.
- Perlu PI Planning, prioritas lintas tim, anggaran/portfolio.
- Ada dukungan manajemen dan perubahan struktur.

#warn[Menambah tim tanpa mengurangi dependensi biasanya memperlambat. Perbaiki arsitektur dan batas kerja dulu.]

= Audit cara kerja
*Setiap Sprint:*
- Sprint Goal tercapai? Jika tidak, apa yang salah: tujuan, kapasitas, atau dependensi?
- Item yang tidak Done, mengapa?
- Review menghasilkan keputusan produk?
- Retro menghasilkan tindakan dengan pemilik?

*Setiap bulan:*
- Cycle time dan work item age naik/turun?
- Defect escape dan incident rate?
- WIP melebihi batas berapa kali?
- Berapa banyak pekerjaan masuk tanpa prioritas?

*Setiap kuartal:*
- Apakah framework masih cocok dengan masalah?
- Apakah ada proses yang hanya menjadi ritual?
- Apakah tim bisa menjelaskan trade-off ke stakeholder?

= Template
*Sprint Goal:*
> “`<hasil pengguna>` pada `<tanggal/peristiwa>`, tanpa `<risiko>`.”

*Retro action:*
> `Action:` `<perubahan konkret>` · `Owner:` `<nama>` · `Due:` `<tanggal>` · `Signal:` `<metrik>`

*Decision record proses:*
> `Konteks:` `<masalah>` · `Keputusan:` `<perubahan>` · `Alternatif:` `<...>` · `Konsekuensi:` `<...>` · `Review:` `<tanggal>`

*Escalation note:*
> `Dampak:` `<Sprint Goal/stakeholder>` · `Pilihan:` `<A/B/C>` · `Rekomendasi:` `<...>` · `Keputusan:` `<PO>`

= Sanity check
- Apakah setiap event punya keputusan atau artefak yang berubah?
- Apakah “Done” berarti bisa dirilis?
- Apakah backlog diurutkan oleh nilai, bukan siapa yang paling berisik?
- Apakah tim bisa menyebut WIP limit dan alasannya?
- Apakah permintaan baru selalu masuk lewat backlog?
- Apakah retro terakhir menghasilkan perubahan yang terlihat?
- Apakah scaling menambah koordinasi tanpa mengurangi dependensi?
