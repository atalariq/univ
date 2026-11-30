# Catatan Manajemen Proyek

Catatan ini menghubungkan prinsip PMBOK dengan alat kerja yang benar-benar dipakai: charter, WBS, estimasi, jadwal, biaya, risiko, stakeholder, kualitas, dan penutupan proyek. Fokusnya bukan menghafal 49 proses, tetapi tahu tool apa yang dipakai saat scope, jadwal, atau biaya mulai melenceng.

Dokumen pendamping:

- `quickref.typ`: checklist dan template kerja.
- `cheatsheet.typ`: ringkasan B&W untuk ujian.

## 1. Fondasi manajemen proyek

**Proyek** adalah usaha sementara untuk menghasilkan produk, layanan, atau hasil yang unik. **Manajemen proyek** adalah penerapan pengetahuan, keterampilan, tool, dan teknik pada aktivitas proyek untuk memenuhi kebutuhan.

Definisi standar:

- PMBOK: penerapan pengetahuan dan teknik untuk memenuhi tujuan proyek.
- PRINCE2: perencanaan, pemantauan, dan pengendalian seluruh aspek proyek.
- DIN 69901: kumpulan penugasan, teknik, dan perangkat selama eksekusi.

**Triple constraint:** scope, time, cost. Kualitas berada di tengah. Jika satu sisi berubah, sisi lain tertekan.

**Manfaat manajemen proyek:** efisiensi biaya/waktu/sumber daya, kontrol lebih baik, kualitas, risiko terkendali, koordinasi, dan tanggung jawab tim.

**Manajer proyek** bertanggung jawab atas pengelolaan harian. Skill penting: leadership, problem solving, menulis, presentasi, komunikasi, kerja sama, profesionalisme, administrasi, dan pengetahuan manajemen proyek.

## 2. Siklus dan dokumen

Kelompok proses:

1. **Initiating:** charter, identifikasi stakeholder awal.
2. **Planning:** scope, WBS, jadwal, biaya, risiko, kualitas, komunikasi.
3. **Executing:** menghasilkan deliverable, membangun tim, komunikasi.
4. **Monitoring and controlling:** EVM, perubahan, kualitas, risiko.
5. **Closing:** BAST, arsip, lessons learned, rilis resource.

**Project charter** menetapkan tujuan, scope tingkat tinggi, stakeholder kunci, milestone, anggaran, dan otoritas manajer proyek. Charter bukan rencana rinci; ia izin untuk memulai.

**Baseline** adalah scope, schedule, dan cost yang disetujui. Setelah baseline, perubahan harus melalui change control.

## 3. Scope dan WBS

**Scope management:** pastikan proyek mengerjakan yang perlu dan tidak mengerjakan yang tidak perlu.

Dokumen scope:

- Scope statement: tujuan, deliverable, acceptance criteria, exclusion.
- WBS: dekomposisi deliverable.
- WBS dictionary: detail tiap work package.
- Scope baseline: scope statement + WBS + dictionary.

**WBS yang baik:**

- **100% rule:** semua pekerjaan proyek ada di WBS, tidak lebih.
- Deliverable-oriented, bukan department-oriented.
- Mutually exclusive; tidak ada pekerjaan ganda.
- Work package biasanya 8–80 jam.
- Setiap work package punya owner, output, durasi, biaya, dan dependency.

**Scope creep:** perubahan kecil yang masuk terus-menerus tanpa change control. Gejalanya: “tambahan kecil” yang tidak pernah masuk baseline.

## 4. Estimasi

#table(
  columns: (auto, 1fr),
  [Metode], [Cara dan trade-off],
  [Analogous], [Berdasarkan proyek mirip; cepat, kurang akurat],
  [Parametric], [Rumus/unit rate; butuh data historis],
  [Bottom-up], [Estimasi per work package; akurat, mahal],
  [Three-point], [Optimistic, most likely, pessimistic],
)

**PERT:**

`E = (O + 4M + P) / 6`
`SD = (P - O) / 6`
`Variance = SD²`

Contoh: O=4, M=6, P=14 → E=7; SD=1,67. Rentang sekitar `E ± SD` memberi gambaran ketidakpastian.

**Estimasi bukan komitmen.** Sertakan asumsi, data historis, dan rentang. Padding yang disembunyikan merusak kepercayaan; risk reserve lebih jujur.

## 5. Jadwal dan CPM

**Critical Path Method:**

- Forward pass: `ES = max(EF predecessor)`, `EF = ES + duration`.
- Backward pass: `LF = min(LS successor)`, `LS = LF - duration`.
- Slack/float: `LS - ES` atau `LF - EF`.
- Critical path: jalur terpanjang dengan slack 0.

Contoh:

| Aktivitas | Durasi | Predecessor | ES/EF | LS/LF |
| --- | --- | --- | --- | --- |
| A | 3 | – | 0/3 | 0/3 |
| B | 4 | A | 3/7 | 3/7 |
| C | 2 | A | 3/5 | 5/7 |
| D | 5 | B, C | 7/12 | 7/12 |

Critical path A → B → D = 12. Slack C = 2.

**Crashing:** tambah resource untuk mempercepat, biaya naik. **Fast tracking:** paralelkan aktivitas, risiko rework naik.

## 6. Biaya dan EVM

**Cost baseline:** anggaran yang disetujui, tidak termasuk management reserve. **Project budget:** cost baseline + management reserve.

**Earned Value Management:**

| Istilah | Arti |
| --- | --- |
| PV | Planned value, anggaran pekerjaan terjadwal |
| EV | Earned value, anggaran pekerjaan selesai |
| AC | Actual cost |
| BAC | Budget at completion |

Rumus:

- `CV = EV - AC`; positif = di bawah anggaran.
- `SV = EV - PV`; positif = lebih cepat.
- `CPI = EV / AC`; >1 = efisien.
- `SPI = EV / PV`; >1 = cepat.
- `EAC = BAC / CPI` jika kinerja berlanjut.
- `ETC = EAC - AC`.
- `VAC = BAC - EAC`.
- `TCPI = (BAC - EV) / (BAC - AC)` untuk mengejar BAC.

Contoh: BAC=100, PV=40, EV=30, AC=50. CV=-20; SV=-10; CPI=0,60; SPI=0,75; EAC=166,7; ETC=116,7; VAC=-66,7.

**Jebakan:** CPI/SPI tinggi tidak menjamin kualitas. Proyek bisa “cepat dan murah” karena mengurangi tes.

## 7. Risiko

**Risk** belum terjadi; **issue** sudah terjadi.

Risk register: ID, risiko, kategori, probability, impact, score, response, owner, trigger, contingency.

**EMV = probability × impact.**

Respons negatif:

- Avoid: ubah rencana agar risiko hilang.
- Transfer: pindahkan dampak, misalnya asuransi.
- Mitigate: kurangi probability/impact.
- Accept: terima dan siapkan contingency.

Respons positif: exploit, share, enhance, accept.

**Risk appetite** berbeda antar organisasi. Risiko tinggi belum tentu ditolak jika manfaatnya sepadan.

## 8. Stakeholder dan tim

**Stakeholder:** pihak yang memengaruhi atau dipengaruhi proyek. Bisa sponsor, manajer, tim, customer, user, vendor, auditor, dan support.

**Power/interest grid:**

- High power, high interest: manage closely.
- High power, low interest: keep satisfied.
- Low power, high interest: keep informed.
- Low power, low interest: monitor.

**Salience model:** power, legitimacy, urgency.

**Struktur organisasi:**

- Functional: otoritas di manajer fungsi.
- Projectized: otoritas penuh di manajer proyek.
- Matrix: dibagi; weak/balanced/strong.

**Komunikasi:** jumlah channel `n(n-1)/2`. Semakin banyak orang, semakin besar biaya koordinasi.

## 9. Kualitas

**Quality planning:** standar, metrik, checklist, acceptance criteria.
**Quality assurance:** proses dikerjakan dengan cara yang benar.
**Quality control:** output diperiksa.

**Cost of quality:**

- Prevention: training, standar, desain.
- Appraisal: testing, inspection.
- Internal failure: rework sebelum dikirim.
- External failure: keluhan, garansi, kehilangan bisnis.

Prevention lebih murah daripada external failure.

**Gold plating:** menambah fitur yang tidak diminta. Ini pemborosan, bukan kualitas.

## 10. Procurement dan closure

**Procurement:** membeli barang/jasa dari pihak luar.

- Fixed-price: risiko biaya di vendor, tetapi scope harus jelas.
- Cost-reimbursable: risiko biaya di buyer.
- Time and material: risiko dibagi.

**Closure:**

- Verifikasi deliverable dan acceptance criteria.
- BAST.
- Arsip dokumen.
- Lessons learned.
- Rilis resource.
- Tutup kontrak.
- Serahkan ke operasi/maintenance.

**Proyek selesai** saat deliverable diterima dan closure dilakukan, bukan saat coding selesai.

## 11. Metodologi

- Waterfall: linear, dokumen lengkap di awal.
- Agile: iteratif, feedback cepat.
- Scrum: sprint, peran, artefak.
- Kanban: aliran kerja, WIP limit.
- Lean: hilangkan waste, fokus nilai pelanggan.

Pilihan metodologi mengikuti ketidakpastian, regulasi, ukuran tim, dan kebutuhan stakeholder, bukan tren.

## 12. Latihan

1. Apa beda proyek dan operasi?
2. Sebutkan isi project charter.
3. Apa 100% rule pada WBS?
4. Kapan memakai analogous vs bottom-up?
5. Hitung PERT E dan SD untuk O=2, M=5, P=8.
6. Apa critical path?
7. Hitung CV, SV, CPI, SPI dari PV=40, EV=30, AC=50.
8. Apa beda risk dan issue?
9. Sebutkan respons risiko negatif.
10. Apa beda fixed-price dan cost-reimbursable?
11. Apa yang harus ada di closure?
12. Mengapa scope creep berbahaya?

### Kunci jawaban

1. Proyek sementara dan unik; operasi rutin dan berulang.
2. Tujuan, scope, stakeholder, milestone, anggaran, otoritas.
3. Semua pekerjaan tercakup, tidak ada tambahan di luar WBS.
4. Analogous untuk cepat/kasar; bottom-up untuk akurat/detail.
5. E=5; SD=1.
6. Jalur terpanjang dengan slack 0.
7. CV=-20; SV=-10; CPI=0,60; SPI=0,75.
8. Risiko belum terjadi; issue sudah.
9. Avoid, transfer, mitigate, accept.
10. Fixed-price risiko vendor; cost-reimbursable risiko buyer.
11. Verifikasi, BAST, arsip, lessons learned, rilis resource, tutup kontrak.
12. Perubahan tanpa kontrol menggeser baseline, biaya, dan jadwal.

## 13. Sumber

- Slide ManPro: pengantar, manajer dan tim, kontrak/silabus.
- PMBOK Guide 7th edition, PMI.
- PMBOK Guide 6th edition untuk proses, CPM, PERT, dan EVM klasik.
- Wiegers dan Beatty, *Software Requirements*, untuk keterkaitan requirement dan scope.
