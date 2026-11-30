#set page(
  paper: "a4",
  margin: (x: 15mm, y: 15mm),
  columns: 2,
  header: context [
    #set text(size: 7pt, font: "Liberation Sans")
    #line(length: 100%, stroke: 0.4pt + black)
    #v(-0.6em)
    #grid(columns: (1fr, 1fr), align: (left, right), [ADPL · EXAM], [Analisis dan Desain Perangkat Lunak])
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

#let kv(a, b) = table(
  columns: (auto, 1fr),
  stroke: none,
  [*#a*], [#b],
)

#align(center)[
  #text(size: 17pt, weight: "bold")[Analisis dan Desain Perangkat Lunak]
  #linebreak()
  #text(size: 8.5pt)[BRD · FR/NFR · UML · SRS · Security]
]
#v(0.3em)

= Rantai requirement

Business goal → BRD → FR + NFR → use case → activity → sequence → SRS → test case.

Setiap panah adalah pemeriksaan: tujuan masih terlihat, requirement bisa diuji, diagram dan test case ikut berubah.

= BRD

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Background*], [Masalah dan alasan sistem dibutuhkan],
  [*Objectives*], [Hasil bisnis, bukan fitur],
  [*Scope*], [Termasuk dan tidak termasuk],
  [*Business req*], [Kemampuan bisnis tingkat tinggi],
  [*Constraints*], [Waktu, biaya, regulasi, teknologi],
  [*Stakeholders*], [Terdampak, menyetujui, memakai],
  [*Success metric*], [Cara mengukur keberhasilan],
)

#trap[Jangan menulis solusi di BRD. “Pakai React” bukan business requirement.]

= FR vs NFR

*FR:* perilaku dan kemampuan sistem. *NFR:* kualitas dan batas kerja.

Pola FR: “Sistem *harus* `<perilaku>` ketika `<kondisi>`, sehingga `<hasil>`.”

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Performance*], [p95 < 2 detik untuk 5.000 pengguna],
  [*Availability*], [99,9% per bulan],
  [*Security*], [Hanya pemilik order bisa melihat detail],
  [*Usability*], [90% pengguna menyelesaikan checkout],
  [*Reliability*], [Tidak ada order hilang saat failover],
  [*Maintainability*], [Perubahan pajak di satu modul],
  [*Portability*], [Browser modern, Android 10+],
)

#trap[NFR harus terukur. “Aman” dan “cepat” bukan NFR.]

= Use case

Use case = siapa bisa melakukan apa. Bukan alur internal, bukan if/else.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Actor*], [Manusia atau sistem lain],
  [*Boundary*], [Batas sistem],
  [*Use case*], [Tujuan bernilai bagi aktor],
  [*Include*], [Base selalu membutuhkan included; panah base → included],
  [*Extend*], [Hanya kondisi tertentu; panah extending → base],
  [*Generalization*], [Pewarisan aktor/use case],
)

#trap[Login bukan use case utama. Include bukan untuk langkah opsional.]

= Skenario use case

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Nama/tujuan*], [Hasil yang ingin dicapai],
  [*Aktor*], [Utama dan pendukung],
  [*Precondition*], [Kondisi sebelum mulai],
  [*Main flow*], [Langkah normal bernomor],
  [*Alternative*], [Variasi sah],
  [*Exception*], [Error yang menghentikan alur],
  [*Postcondition*], [Keadaan setelah selesai],
)

= Activity diagram

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Start/end*], [Lingkaran hitam; end dengan cincin],
  [*Action*], [Persegi panjang sudut membulat],
  [*Decision*], [Belah ketupat, satu input banyak output],
  [*Merge*], [Belah ketupat, banyak input satu output],
  [*Fork/join*], [Garis tebal untuk paralel],
  [*Swimlane*], [Kolom/baris per aktor],
)

Checklist: start/end ada; decision punya kondisi; fork hanya paralel; swimlane jelas; aksi di level proses bisnis.

#trap[Decision ≠ merge. Fork ≠ pilihan.]

= Sequence diagram

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Lifeline*], [Garis objek; vertikal = waktu],
  [*Activation*], [Kotak tipis saat objek aktif],
  [*Synchronous*], [Panah solid kepala penuh; menunggu],
  [*Asynchronous*], [Panah solid kepala terbuka; tidak menunggu],
  [*Return*], [Panah putus-putus],
  [*Frame*], [`alt`, `opt`, `loop`, `par`],
)

Urutan: aktor → UI → service → repository/gateway → return.

#trap[Jangan menggambar durasi sebagai panjang panah. Jangan lupa return.]

= SRS

*IEEE 830-1998:* lama, document-centric, waterfall. *ISO/IEC/IEEE 29148:2018:* lifecycle, stakeholder/system/software, `shall/should/may`.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*1. Introduction*], [Purpose, scope, audience, references, definitions],
  [*2. Overall*], [Perspective, functions, users, constraints, environment],
  [*3. Functional*], [Description, input, processing, output, priority, traceability],
  [*4. Non-functional*], [Performance, security, reliability, usability, maintainability],
  [*5. Interfaces*], [User, hardware, software, communication],
  [*6. Appendices*], [Data dictionary, index],
)

*Kata kunci:* `shall` = wajib; `should` = rekomendasi; `may` = opsional.

#trap[Tanpa traceability, perubahan requirement tidak bisa dilacak ke desain dan test.]

= Security

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Aset*], [Data pribadi, order, kredensial, riwayat transaksi],
  [*Aktor*], [Customer, merchant, admin, sistem eksternal],
  [*Izin*], [RBAC + ownership check],
  [*Ancaman*], [IDOR, privilege escalation, status manipulation],
  [*Kontrol*], [HTTPS, masking, audit log, validasi transisi],
)

Contoh IDOR: login A, akses `GET /orders/1002` milik B. Harapan: 403/404, data tidak tampil, log tercatat.

#trap[Menyembunyikan tombol bukan otorisasi. Cek kepemilikan di server.]

= Pola jawaban ujian

1. Sebut objek dan tujuan.
2. Tulis kondisi dan aktor.
3. Pilih diagram yang tepat: use case untuk siapa/apa, activity untuk alur, sequence untuk objek/pesan.
4. Tulis requirement dengan `shall`.
5. Sebut satu kegagalan dan kontrolnya.
6. Hubungkan ke test case.

= Micro-example

*BR:* mempercepat pendaftaran pasien.
*FR:* sistem membuat nomor antrean otomatis setelah data pasien valid.
*NFR:* p95 pendaftaran < 2 detik untuk 500 pengguna bersamaan.
*Use case:* Pasien → (Mendaftar); (Mendaftar) include (Memvalidasi data).
*Security:* pasien hanya bisa melihat janji temu miliknya.

= Trap ledger

#trap[BRD bukan spesifikasi teknis; jangan menulis framework di tujuan bisnis.]
#trap[FR bukan NFR. “Membuat order” adalah FR; “p95 < 2 detik” adalah NFR.]
#trap[Use case bukan activity diagram. Use case tidak punya if/else.]
#trap[Include wajib; extend kondisional. Arah panahnya berbeda.]
#trap[Aktor bisa sistem eksternal, bukan hanya manusia.]
#trap[Decision memecah; merge menyatukan. Fork paralel; join menyatukan paralel.]
#trap[Sequence diagram: vertikal = urutan waktu, bukan durasi.]
#trap[Lifeline bukan activation. Activation adalah periode objek aktif.]
#trap[IEEE 830 lama; 29148 mencakup lifecycle dan stakeholder/system/software.]
#trap[`shall` wajib, `should` rekomendasi, `may` opsional.]
#trap[IDOR dicegah dengan ownership check di server, bukan menyembunyikan tombol.]
#trap[Tanpa traceability, perubahan requirement tidak bisa dilacak.]

= Checklist SRS

- Purpose dan scope jelas; out-of-scope disebut.
- Audience dan cara memakai dokumen disebut.
- Definisi dan singkatan konsisten.
- Setiap FR punya input, processing, output, priority.
- Setiap NFR punya angka dan cara verifikasi.
- Tidak ada requirement yang bertentangan.
- Tidak ada “TBD” tanpa pemilik dan tenggat.
- Traceability ke business goal dan test case ada.
- External interface disebut.
- Dokumen bisa direview QA tanpa bertanya maksud.

= Contoh jawaban 10 menit

*Pertanyaan:* klinik ingin sistem pendaftaran. Tentukan BR, dua FR, satu NFR, use case, dan satu risiko keamanan.

*Jawaban:* BR: mengurangi waktu pendaftaran dan duplikasi data pasien. FR-01: sistem membuat nomor antrean setelah data pasien valid. FR-02: sistem mengirim pengingat jadwal. NFR: p95 pendaftaran < 2 detik untuk 500 pengguna bersamaan. Use case: Pasien → (Mendaftar); (Mendaftar) include (Memvalidasi data). Risiko: IDOR pada detail janji temu; kontrol: ownership check + audit log.

= Istilah

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*BRD*], [Business Requirement Document],
  [*FR*], [Functional requirement],
  [*NFR*], [Non-functional requirement],
  [*SRS*], [Software Requirements Specification],
  [*Actor*], [Pengguna/sistem yang berinteraksi],
  [*Include*], [Perilaku wajib yang dipanggil],
  [*Extend*], [Perilaku kondisional],
  [*IDOR*], [Akses objek langsung tanpa cek kepemilikan],
)

= Notasi UML ringkas

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*Use case*], [Elips; aktor di luar boundary],
  [*Association*], [Garis aktor-use case],
  [*Include*], [Garis putus-putus, panah base → included],
  [*Extend*], [Garis putus-putus, panah extending → base],
  [*Generalization*], [Garis solid, panah segitiga kosong],
  [*Start/end*], [Lingkaran hitam; end dengan cincin],
  [*Decision/merge*], [Belah ketupat],
  [*Fork/join*], [Garis tebal],
  [*Lifeline*], [Garis putus-putus vertikal],
  [*Sync message*], [Panah solid kepala penuh],
  [*Async message*], [Panah solid kepala terbuka],
  [*Return*], [Panah putus-putus],
)

= Latihan cepat

1. *BRD vs FR?* BRD = tujuan bisnis; FR = perilaku sistem.
2. *FR vs NFR?* FR = apa yang dilakukan; NFR = seberapa baik.
3. *Use case include?* Perilaku wajib yang selalu dipanggil.
4. *Use case extend?* Perilaku opsional/kondisional.
5. *Decision vs merge?* Memecah vs menyatukan alur.
6. *Fork vs join?* Memulai paralel vs menyatukan paralel.
7. *Sequence vertikal?* Urutan waktu, bukan durasi.
8. *SRS standar sekarang?* ISO/IEC/IEEE 29148:2018.
9. *Shall/should/may?* Wajib/rekomendasi/opsional.
10. *Cegah IDOR?* Ownership check di server + audit log.
