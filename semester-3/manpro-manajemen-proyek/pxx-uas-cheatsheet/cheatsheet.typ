#set page(paper: "a4", flipped: true, margin: 3.5mm)
#set text(font: "DejaVu Sans", size: 7.5pt, lang: "id", fill: luma(12))
#set par(leading: 1.8pt, spacing: 2.3pt, justify: false)
#set list(indent: 0pt, body-indent: 2.5pt, spacing: 1.5pt)
#set enum(indent: 0pt, body-indent: 2.5pt, spacing: 1.5pt)

#let topic(body) = block(above: 3.6pt, below: 2pt, sticky: true)[
  #text(size: 9.1pt, weight: "bold", body)
  #v(0.25pt)
  #line(length: 100%, stroke: 0.45pt + luma(80))
]
#let sub(body) = block(above: 2.6pt, below: 1.2pt, sticky: true, strong(body))
#let compare(..cells) = table(
  columns: (1fr, 2.55fr),
  inset: (x: 1.8pt, y: 1.6pt),
  stroke: (x: none, y: 0.3pt + luma(165)),
  fill: (_, y) => if y == 0 { luma(230) },
  ..cells,
)

// Sources: ManPro NOTES.md, p01–p03 notes, p13 Project Time Management slides, PMBOK/PAD context.
#columns(3, gutter: 2.8mm)[
  #topic[Fondasi Manajemen Proyek]
  *Proyek* adalah usaha sementara untuk menghasilkan produk, layanan, atau hasil yang unik; sementara berarti ada awal–akhir, unik berarti hasilnya belum pernah sama persis. *Operasi* adalah pekerjaan rutin dan berulang. *Manajemen proyek* adalah penerapan pengetahuan, keterampilan, tool, dan teknik pada aktivitas proyek untuk memenuhi kebutuhan. Definisi standar: *PMBOK* (menerapkan pengetahuan/teknik untuk tujuan proyek), *PRINCE2* (perencanaan, pemantauan, pengendalian seluruh aspek proyek), *DIN 69901* (kumpulan penugasan, teknik, perangkat selama eksekusi).

  *Triple constraint*: scope, time, cost, dengan kualitas di tengah. Ketiganya saling menekan: menambah scope tanpa menambah waktu/biaya akan menurunkan kualitas atau membuat salah satu sisi meleset. Manajemen proyek bermanfaat untuk efisiensi biaya/waktu/sumber daya, kontrol lebih baik, kualitas/produktivitas, risiko terkendali, koordinasi, dan tanggung jawab tim. *Manajer proyek* bertanggung jawab atas pengelolaan harian; skill penting: leadership, problem solving, menulis, presentasi, komunikasi, kerja sama, profesionalisme, administrasi, dan pengetahuan manajemen proyek. Tugasnya dari membatasi proyek, merencanakan, mengorganisasi, memantau, mengendalikan, sampai mengelola dokumentasi dan pelaporan.

  #sub[Life cycle, proses, dan dokumen]
  Kelompok proses: *Initiating* (charter, identifikasi stakeholder awal) → *Planning* (scope, WBS, jadwal, biaya, risiko, kualitas, komunikasi) → *Executing* (deliverable, membangun tim, komunikasi) → *Monitoring & Controlling* (EVM, perubahan, kualitas, risiko) → *Closing* (verifikasi penerimaan, BAST, arsip, lessons learned, rilis resource). *Project charter* menetapkan tujuan, scope tingkat tinggi, stakeholder kunci, milestone, anggaran, dan otoritas manajer proyek; charter adalah izin memulai, bukan rencana rinci. *Baseline* adalah scope + schedule + cost yang disetujui; setelah baseline, perubahan harus lewat change control.

  *Scope management* memastikan proyek mengerjakan yang perlu dan tidak mengerjakan yang tidak perlu. Dokumen scope: *scope statement* (tujuan, deliverable, acceptance criteria, exclusion/apa yang tidak dikerjakan), *WBS* (dekomposisi deliverable), *WBS dictionary* (detail tiap work package), dan *scope baseline* (scope statement + WBS + dictionary).

  #sub[WBS dan scope creep]
  *WBS* adalah dekomposisi deliverable menjadi work package, bukan daftar aktivitas. WBS yang baik: *100% rule* (semua pekerjaan proyek tercakup, tidak lebih), berorientasi deliverable (bukan departemen), mutually exclusive (tidak ada pekerjaan ganda), work package biasanya 8–80 jam, dan setiap work package punya owner, output, acceptance criteria, durasi, biaya, dependensi. *WBS dictionary* memuat ID, nama, deskripsi, deliverable, owner, durasi, biaya, dependency. Aktivitas diturunkan dari work package; WBS bukan jadwal. *Scope creep* adalah perubahan kecil yang masuk terus-menerus tanpa change control; gejalanya “tambahan kecil” yang tidak pernah masuk baseline sehingga biaya/jadwal bergeser diam-diam.

  #sub[Estimasi]
  *Analogous*: berdasarkan proyek mirip; cepat, kurang akurat, butuh proyek pembanding. *Parametric*: rumus/unit rate (mis. biaya per fitur); butuh data historis dan parameter yang valid. *Bottom-up*: estimasi per work package lalu dijumlahkan; akurat tetapi mahal dan butuh detail. *Three-point/PERT*: optimistic (O), most likely (M), pessimistic (P). Untuk durasi:
  `E = (O + 4M + P) / 6`, `SD = (P - O) / 6`, `Variance = SD²`.
  Contoh O=4, M=6, P=14 → E=(4+24+14)/6=7; SD=(14−4)/6≈1,67. Rentang E ± SD memberi gambaran ketidakpastian; makin lebar O–P, makin tinggi risiko durasi. Estimasi bukan komitmen: sertakan asumsi, data historis, rentang, dan reserve; padding tersembunyi merusak kepercayaan.

  #topic[Time Management · aktivitas dan jaringan]
  Enam proses *Project Time Management*: (1) *Activity Definition*—identifikasi aktivitas spesifik yang harus dikerjakan untuk menghasilkan deliverable; (2) *Activity Sequencing*—identifikasi dan dokumentasikan hubungan/dependency antar aktivitas; (3) *Activity Resource Estimating*—perkirakan jumlah dan jenis resource tiap aktivitas; (4) *Activity Duration Estimating*—perkirakan periode kerja tiap aktivitas; (5) *Schedule Development*—analisis urutan, resource, dan durasi untuk menyusun jadwal; (6) *Schedule Control*—kendalikan dan kelola perubahan jadwal. Proses 1–5 adalah perencanaan yang menghasilkan jadwal; proses 6 pengendalian.

  *Activity* (task) adalah elemen kerja di WBS yang punya durasi, biaya, dan kebutuhan resource. *Activity list* minimal memuat nama activity, ID, deskripsi singkat; *activity attributes* menambah predecessor, successor, logical relationship, lead/lag, kebutuhan resource, constraint, imposed date, dan asumsi. Activity definition memecah work package; input penting: charter (tanggal/anggaran), scope statement & WBS (apa yang dikerjakan).

  #sub[Dependency dan network diagram]
  Tiga jenis dependency: *mandatory/hard logic*—melekat pada sifat pekerjaan, tidak bisa ditawar (fondasi → dinding); *discretionary/soft logic*—ditentukan tim berdasarkan praktik terbaik, pakai hati-hati karena membatasi opsi penjadwalan (desain disetujui → coding); *external*—hubungan dengan aktivitas di luar proyek (kiriman vendor → instalasi). Ada juga *lead* (mulai lebih awal) dan *lag* (jeda).

  *AOA/ADM (Activity-on-Arrow)*: activity digambar sebagai panah, node/lingkaran adalah awal–akhir activity; hanya mendukung dependency finish-to-start; lebih jarang dipakai. *PDM (Precedence Diagramming Method)*: activity digambar sebagai kotak, panah menunjukkan hubungan; lebih populer dan dipakai software project management; mendukung empat dependency: *FS* (Finish-to-Start—B mulai setelah A selesai, paling umum/default), *SS* (Start-to-Start—B mulai setelah A mulai), *FF* (Finish-to-Finish—B selesai setelah A selesai), *SF* (Start-to-Finish—B selesai setelah A mulai, jarang). Burst = satu node diikuti dua activity atau lebih; merge = dua node atau lebih mendahului satu node. Network diagram memetakan logika urutan; critical path menunjukkan activity yang menentukan tanggal selesai.

  #sub[Resource, durasi, dan jadwal]
  *Effort* adalah jumlah hari/jam kerja yang dibutuhkan untuk menyelesaikan task; *duration* adalah waktu kerja aktual ditambah elapsed time/waktu tunggu. Resource estimating menanyakan seberapa sulit activity, pengalaman organisasi, dan ketersediaan resource. Duration estimating memakai orang yang mengerjakan, lalu direview expert; bisa memakai analogi, paramterik, bottom-up, atau three-point/PERT saat ketidakpastian tinggi. Contoh p13: O=8, M=10, P=24 → PERT=(8+40+24)/6=72/6=12 hari; nilai pessimistic yang jauh menarik estimasi ke kanan, jadi pakai 12 di network diagram.

  *Schedule development* mengubah network diagram menjadi jadwal dan *Gantt chart* (activity + tanggal mulai/selesai dalam kalender). Tools utama: Gantt chart, critical path analysis, critical chain scheduling, PERT analysis. Gantt menandai task kritis, task non-kritis, float/slack, dan milestone. *Critical chain* menambahkan buffer untuk ketidakpastian resource; berbeda dari critical path yang hanya berbasis dependency dan durasi.

  #sub[Schedule control]
  Reality check: review draft jadwal di charter; susun jadwal detail bersama tim; siapkan contingency—jangan merencanakan semua orang bekerja 100%; beri tahu top management lebih awal bila ada masalah. Tools: progress report/meeting yang jujur, schedule change control system, tracking Gantt, variance analysis (float/slack), performance management (earned value). Leadership yang kuat sering lebih menentukan daripada PERT chart yang bagus; software membantu menghitung critical path otomatis dan membandingkan rencana vs aktual.

  #topic[CPM dan jadwal]
  *Critical Path Method (CPM)* adalah teknik network diagram untuk memprediksi total durasi proyek. *Critical path* = jalur terpanjang di network diagram; jalur ini menentukan waktu tercepat proyek selesai. Activity di critical path punya slack/float paling kecil (biasanya 0); jika satu activity kritis terlambat, seluruh jadwal mundur kecuali ada tindakan korektif. Bisa ada lebih dari satu critical path bila dua jalur atau lebih sama panjang; critical path dapat berubah saat proyek berjalan, jadi perbarui data aktual secara rutin. Critical path hanya menghitung waktu, bukan berarti semua activity “penting” secara bisnis.

  *Forward pass* (kiri → kanan): `ES = max(EF predecessor)`; jika satu predecessor, ES = EF predecessor; `EF = ES + durasi`. *Backward pass* (kanan → kiri): `LF = min(LS successor)`; `LS = LF − durasi`. *Total float* = LF − EF = LS − ES: lama activity boleh tertunda dari early start tanpa menunda tanggal selesai proyek. *Free float* = ES activity berikutnya − EF: lama activity boleh tertunda tanpa menunda early start activity berikutnya. Float 0 → activity kritis. Format activity: atas ES–durasi–EF; bawah LS–float–LF.

  Contoh latihan Start → A (5) dan B (10) → C (7): forward: Start EF=0; A EF=5; B EF=10; C ES=max(5,10)=10, EF=17. Backward: C LF=17, LS=10; A LF=10, LS=5 → float 5; B LF=10, LS=0 → float 0. Critical path Start→B→C=17 hari; A boleh terlambat 5 hari.

  Contoh CPM tabel: A dur 3 (–), B dur 4 (A), C dur 2 (A), D dur 5 (B,C). ES/EF: A 0/3, B 3/7, C 3/5, D 7/12; LS/LF: A 0/3, B 3/7, C 5/7, D 7/12. Critical path A→B→D=12; slack C=5−3=2. Pada network p13 (A=1, B=2, C=3, D=4, E=5, F=4, G=6, H=6, I=2, J=3): path B–E–H–J = 16 hari (critical), A–D–H–J=14, C–G–I–J=14, B–F–J=9; jalur lebih pendek punya float terhadap 16.

  #sub[Mempercepat jadwal dan risiko]
  Tiga cara: *shortening durasi activity kritis* (tambah resource atau ubah scope activity di critical path); *crashing* (tambah resource/biaya untuk kompresi, pilih kompresi terbesar dengan tambahan biaya terkecil); *fast tracking* (kerjakan activity paralel/tumpang tindih, risiko rework naik). Memperpendek activity non-kritis tidak mempercepat proyek; fokus pada critical path. *Trade-off* crashing: biaya naik, koordinasi resource meningkat, kualitas bisa turun bila resource tidak kompeten; fast tracking: jadwal lebih cepat tetapi lebih rawan rework dan konflik integrasi. Jika tanggal selesai pasti mundur, negosiasikan dengan project sponsor, bukan menyembunyikan keterlambatan.

  #sub[Format network dan contoh AOA/PDM]
  AOA: node=lingkaran titik awal/akhir activity, activity=panah; hanya dependency finish-to-start; lebih jarang. PDM: activity=kotak, panah=hubungan; mendukung FS/SS/FF/SF; default software project management saat dua task dihubungkan adalah FS. Contoh FS: hubungi katering dulu baru tentukan menu. SS: proofreading mulai setelah penulisan mulai. FF: testing selesai setelah coding selesai. SF: shift lama selesai setelah shift baru mulai.

  #topic[Biaya dan EVM]
  *Cost baseline* adalah anggaran yang disetujui untuk pekerjaan proyek, tidak termasuk management reserve; *project budget* = cost baseline + management reserve. *Management reserve* disimpan manajemen untuk perubahan scope tak terduga; *contingency reserve* untuk risiko yang sudah diidentifikasi. *Earned Value Management (EVM)* membandingkan rencana, hasil, dan biaya aktual.

  Istilah: *PV* (Planned Value)—anggaran pekerjaan yang dijadwalkan; *EV* (Earned Value)—anggaran pekerjaan yang benar-benar selesai; *AC* (Actual Cost)—biaya aktual yang dikeluarkan; *BAC* (Budget at Completion)—total anggaran proyek. Rumus:
  - *CV* = EV − AC; positif = di bawah anggaran, negatif = over budget.
  - *SV* = EV − PV; positif = lebih cepat dari jadwal, negatif = terlambat.
  - *CPI* = EV / AC; di atas 1 = efisien biaya, di bawah 1 = boros.
  - *SPI* = EV / PV; di atas 1 = lebih cepat, di bawah 1 = lebih lambat.
  - *EAC* = BAC / CPI (jika kinerja berlanjut seperti saat ini); alternatif EAC = AC + (BAC − EV) jika kinerja masa depan sesuai rencana.
  - *ETC* = EAC − AC; *VAC* = BAC − EAC.
  - *TCPI* = (BAC − EV) / (BAC − AC): efisiensi biaya yang harus dicapai untuk menyelesaikan sisa pekerjaan sesuai BAC.

  Contoh: BAC=100, PV=40, EV=30, AC=50. CV=30−50=−20 (over budget); SV=30−40=−10 (behind schedule); CPI=30/50=0,60; SPI=30/40=0,75; EAC=100/0,60≈166,7; ETC=166,7−50=116,7; VAC=100−166,7=−66,7. Artinya proyek memperkirakan total biaya jauh melebihi anggaran dan perlu efisiensi besar. *Jebakan*: CPI/SPI tinggi tidak menjamin kualitas; proyek bisa “cepat dan murah” karena mengurangi tes atau memakai standar rendah. EVM mengukur biaya dan jadwal, bukan nilai bisnis atau kualitas secara langsung.

  #sub[Risk management]
  *Risk* adalah peristiwa yang belum terjadi; *issue* sudah terjadi. *Risk register* memuat ID, risiko, kategori, probability, impact, score, response, owner, trigger, contingency. *EMV* = probability × impact (nilai ekspektasi dampak). Respons risiko negatif: *avoid* (ubah rencana agar risiko hilang), *transfer* (pindahkan dampak ke pihak lain, mis. asuransi/kontrak), *mitigate* (kurangi probability atau impact), *accept* (terima dan siapkan contingency). Respons risiko positif: exploit, share, enhance, accept. *Risk appetite* berbeda antar organisasi; risiko tinggi belum tentu ditolak jika manfaatnya sepadan.

  Contoh PAD: risiko “vendor API terlambat” = probability 30% × impact 5 hari = EMV 1,5 hari; mitigasi: kontrak SLA + mock service; contingency: jadwalkan buffer. Risk register harus punya owner dan trigger, bukan hanya daftar.

  #topic[Stakeholder, tim, dan organisasi]
  *Stakeholder* adalah individu/kelompok/organisasi yang mungkin memengaruhi atau dipengaruhi keputusan, aktivitas, dan hasil proyek; harus diidentifikasi sebelum proyek dimulai. Gagal mengelola stakeholder menyebabkan keterlambatan keputusan, biaya approval, konflik, bahkan penghentian proyek. Empat proses: identifikasi (initiating), perencanaan pengelolaan (planning), pengelolaan keterlibatan (executing), pengendalian keterlibatan (monitoring-controlling). Contoh stakeholder: sponsor, manajer proyek, tim, staf pendukung, pelanggan, pengguna, vendor, auditor, support.

  *Power/interest grid*: high power–high interest = manage closely; high power–low interest = keep satisfied; low power–high interest = keep informed; low power–low interest = monitor. *Salience model*: power, legitimacy, urgency—which stakeholders have one, two, or all three determines priority. Analisis stakeholder mencakup peran, kepentingan, pengetahuan, harapan, pengaruh, dampak/dukungan, dan perkiraan reaksi.

  *Human resource management*: plan personnel management (identifikasi kualifikasi/jumlah personel, dokumentasikan peran/tanggung jawab), acquire personel, develop tim (kompetensi dan kerja sama), manage tim (pantau kinerja, umpan balik, selesaikan masalah). Tim proyek SI biasanya memuat project manager, system analyst, designer, programmer, tester, documenter, administrator. *Komunikasi*: jumlah channel = n(n−1)/2; semakin banyak orang semakin besar biaya koordinasi—jadi struktur komunikasi harus jelas.

  Struktur organisasi: *functional*—otoritas di manajer fungsi, proyek memakai resource lintas fungsi; *projectized*—otoritas penuh di manajer proyek, tim diambil khusus untuk proyek; *matrix*—otoritas dibagi antara manajer fungsi dan manajer proyek, bisa weak (manajer fungsi dominan), balanced (dibagi seimbang), atau strong (manajer proyek dominan). *PMO* mengoordinasikan fungsi manajemen proyek dalam organisasi: mengumpulkan data proyek, menyediakan standar/template, pelatihan, dan jalur karier manajer proyek.

  #sub[Kualitas dan procurement]
  *Quality planning*: menetapkan standar, metrik, checklist, acceptance criteria sebelum pekerjaan dimulai. *Quality assurance (QA)*: memastikan proses dikerjakan dengan cara yang benar—fokus proses. *Quality control (QC)*: memeriksa output/deliverable terhadap standar—fokus hasil. *Cost of quality*: prevention (training, standar, desain), appraisal (testing, inspection), internal failure (rework sebelum dikirim), external failure (keluhan, garansi, kehilangan bisnis). Prevention lebih murah daripada external failure. *Gold plating* adalah menambah fitur yang tidak diminta; itu pemborosan, bukan kualitas.

  *Procurement*: membeli barang/jasa dari pihak luar. *Fixed-price*: harga dan scope ditetapkan, risiko biaya ada di vendor—cocok bila scope jelas; *cost-reimbursable*: buyer membayar biaya aktual plus fee, risiko biaya di buyer—cocok bila scope belum jelas; *time and material*: tarif per waktu/material, risiko dibagi—cocok untuk pekerjaan eksploratif. Vendor fixed-price bukan berarti risiko hilang: kualitas, perubahan scope, dan integrasi tetap harus diawasi.

  #topic[Perubahan, metodologi, closure]
  #sub[Change control dan scope creep]
  Setelah baseline, setiap perubahan harus melalui *change control*: request → impact analysis (scope, schedule, cost, risk, kualitas) → keputusan CCB → update baseline/dokumen → komunikasi ke stakeholder → implementasi → verifikasi. *CCB* (Change Control Board) menilai, menyetujui/menolak, dan memprioritaskan perubahan. Perubahan tanpa CCB = *scope creep*; perubahan kecil yang berulang menumpuk menjadi biaya, jadwal mundur, dan konflik antar stakeholder. Catat keputusan dan alasan; perubahan yang ditolak tetap dikomunikasikan.

  #sub[Metodologi dan pemilihan]
  *Waterfall*: fase linier, dokumen lengkap di awal, cocok bila requirement stabil/regulasi kuat, tetapi perubahan mahal. *Agile*: iteratif dan inkremental, feedback cepat, cocok bila kebutuhan berubah/ketidakpastian tinggi. *Scrum*: Sprint, peran (PO/SM/Developers), artefak/event, cocok untuk produk dengan kebutuhan yang berkembang. *Kanban*: papan visual, WIP limit, fokus aliran dan bottleneck, cocok untuk maintenance/kerja datang tidak teratur. *Lean*: hilangkan waste, fokus nilai pelanggan dan aliran. Pilihan mengikuti ketidakpastian, regulasi, ukuran tim, kebutuhan stakeholder, dan risiko—bukan tren. PAD biasanya memakai Scrum/Agile: hubungkan backlog, Sprint, review, dan risiko ke dokumen proyek.

  #sub[Closure dan BAST]
  Proyek selesai saat deliverable diterima dan closure dilakukan, bukan saat coding selesai. *Closing*: verifikasi deliverable terhadap acceptance criteria, serah terima/BAST, arsip dokumen, lessons learned, rilis resource, tutup kontrak, serahkan ke operasi/maintenance. *BAST* = Berita Acara Serah Terima: bukti formal bahwa hasil diterima; lampirkan daftar deliverable, hasil uji, dan catatan sisa masalah. *Lessons learned* mencatat apa yang berhasil/gagal, keputusan penting, dan rekomendasi proyek berikutnya; jangan hanya ceremonial—gunakan sebagai input organisasi.

  #sub[Pola jawaban soal / PAD]
  1. Identifikasi tujuan, scope, stakeholder, dan triple constraint; sebut apa yang tidak dikerjakan.
  2. Untuk perencanaan, pilih tool: WBS untuk scope, activity list/network/CPM untuk jadwal, PERT/estimasi untuk durasi, EVM untuk biaya, risk register untuk risiko.
  3. Tulis formula dan substitusi angka; satuan konsisten; sebut asumsi dan hasil.
  4. Interpretasikan angka: CPI/SPI di bawah 1, EAC vs BAC, float 0, critical path, EMV; jangan berhenti di angka.
  5. Rekomendasikan tindakan: crashing/fast tracking, negosiasi sponsor, change control, mitigasi risiko, komunikasi stakeholder.
  6. Kaitkan dengan proyek PAD: siapa stakeholder, apa risiko utama, bagaimana jadwal/biaya dipantau, apa yang masuk baseline, bagaimana perubahan scope dikelola.

  #sub[Perhitungan cepat dan jebakan]
  *PERT*: `E=(O+4M+P)/6`, `SD=(P−O)/6`, `variance=SD²`. *CPM*: forward ES=max EF pred, EF=ES+durasi; backward LF=min LS succ, LS=LF−durasi; total float=LF−EF=LS−ES; free float=ES succ−EF; float 0 = kritis; critical path = jalur terpanjang. *EVM*: CV=EV−AC; SV=EV−PV; CPI=EV/AC; SPI=EV/PV; EAC=BAC/CPI; ETC=EAC−AC; VAC=BAC−EAC; TCPI=(BAC−EV)/(BAC−AC). *Komunikasi*: n(n−1)/2.

  Jebakan: WBS bukan jadwal—WBS=deliverable, jadwal=urutan aktivitas; work package bukan aktivitas; critical path = jalur terpanjang bukan terpendek; float negatif berarti jadwal sudah terlambat; CPI/SPI >1 bukan otomatis bagus karena kualitas bisa turun; EAC bukan “tambahan biaya” melainkan proyeksi total; risk belum terjadi vs issue sudah terjadi; fixed-price bukan berarti risiko hilang; proyek selesai saat diterima + closure, bukan saat kode selesai; estimasi bukan komitmen.


  #topic[CPM lengkap, kompresi, dan contoh PAD]
  #sub[Studi kasus CPM 11 aktivitas (p13)]
  Aktivitas dan predecessor: A(2,–), B(3,A), C(3,A), D(4,B), E(5,B), F(2,C), G(4,D/E), H(2,F), I(2,F), J(5,G/H), K(0,J/I—milestone akhir). Forward pass: A ES/EF 0/2; B 2/5; C 2/5; D 5/9; E 5/10; F 5/7; G ES=max(9,10)=10, EF=14; H 7/9; I 7/9; J ES=max(14,9)=14, EF=19; K ES=19, EF=19. Durasi proyek = EF terbesar = 19 hari. Backward pass dan float: K LF/LS 19/19; J 19/14 (float 0); G 14/10 (0); E 10/5 (0); B 5/2 (0); A 2/0 (0); D LF 10, LS 6 → float 1; C LF 7, LS 5 → float 5; F LF 12, LS 10 → float 5; H LF 14, LS 12 → float 5; I LF 19, LS 17 → float 10. Critical path = A→B→E→G→J→K = 2+3+5+4+5 = 19 hari (semua float 0). Jika E terlambat 1 hari, proyek mundur 1 hari; D/C/F/H/I punya float sehingga dapat menyerap keterlambatan terbatas.

  #sub[Kompresi dan kontrol jadwal]
  Untuk mempercepat proyek, hanya activity di critical path yang efektif diperpendek. Tiga cara: *shortening* (tambah resource/ubah scope activity kritis), *crashing* (tambah biaya/resource; pilih activity kritis dengan biaya tambahan per hari terkecil—cost slope = (crash cost − normal cost)/(normal duration − crash duration)—sampai target waktu; biaya naik dan risiko kualitas/koordinasi meningkat), *fast tracking* (kerja paralel/tumpang tindih; risiko rework dan konflik integrasi naik). Memperpendek activity non-kritis tidak mempercepat tanggal selesai. Critical path bisa berubah setelah kompresi atau saat data aktual masuk; bisa ada lebih dari satu jalur kritis. Schedule control memakai progress report jujur, schedule change control, tracking Gantt, variance analysis float, dan earned value; jika tanggal selesai pasti mundur, negosiasikan dengan sponsor.

  #sub[Scrum untuk proyek PAD]
  Jika PAD memakai Scrum: *Product Owner* mengelola Product Backlog dan prioritas nilai; *Scrum Master* memfasilitasi event dan menghilangkan hambatan; *Developers* membuat Increment yang memenuhi DoD. Event: *Sprint Planning* (tujuan Sprint dan backlog), *Daily Scrum* (progres dan hambatan), *Sprint Review* (demo hasil ke stakeholder), *Retrospective* (perbaikan proses). Artefak: Product Backlog, Sprint Backlog, Increment; komitmen: Product Goal, Sprint Goal, Definition of Done. Hubungkan ke ManPro: backlog = scope yang berubah terkendali; Sprint = timebox; Review = verifikasi stakeholder; DoD = acceptance/quality; burndown/velocity = progres yang perlu dilengkapi EVM untuk biaya; risiko dan dependensi masuk risk register/backlog.

  #sub[Glosarium dan aplikasi PAD]
  *Charter* = izin dan tujuan tingkat tinggi; *WBS* = dekomposisi deliverable; *work package* = unit kerja WBS (8–80 jam) dengan owner/output; *baseline* = scope+jadwal+biaya disetujui; *milestone* = titik pencapaian durasi nol; *stakeholder* = pihak yang memengaruhi/dipengaruhi; *PMO* = kantor koordinasi manajemen proyek; *CCB* = komite perubahan; *risk* = belum terjadi, *issue* = sudah terjadi; *BAST* = berita acara serah terima; *EVM* = pengukuran nilai hasil. Untuk PAD: tuliskan siapa sponsor/stakeholder, apa deliverable utama di WBS, aktivitas kritis dan float, baseline jadwal/biaya, risiko utama beserta respons, kriteria kualitas/DoD, mekanisme change control, dan bukti closure/BAST. Jawaban yang baik selalu menyebut angka/metrik lalu keputusan yang diambil darinya.


  #topic[Contoh aplikasi pada proyek PAD]
  Misalkan PAD membangun aplikasi web kampus dengan tim 5 orang dan durasi 4 bulan. *Charter* memuat: tujuan (aplikasi diterima pengguna), scope (fitur wajib, fitur ditunda), exclusion (integrasi pembayaran di luar rilis 1), sponsor/dosen pembimbing, milestone (prototipe, UAT, rilis, BAST), anggaran, dan otoritas PM. *WBS* disusun per deliverable: Manajemen Proyek (charter, rencana, monitoring, closure), Kebutuhan & Desain (analisis, use case, UI), Implementasi (modul autentikasi, modul data, modul laporan), Kualitas (test plan, UAT), Deployment & Dokumentasi. Work package tidak lebih dari 80 jam dan punya owner/output.

  *Jaringan dan jadwal*: activity “desain database” → “implementasi API” → “integrasi frontend” → “UAT”; “desain UI” dapat paralel dengan “implementasi API” (FS/SS). Activity kritis mis. charter 1 hari → desain 5 → API 10 → integrasi 4 → UAT 3 → BAST 0 = 23 hari; desain UI punya float 6 hari. Gunakan PERT bila durasi API belum yakin (O=5, M=10, P=21 → E=(5+40+21)/6=11 hari); perbarui critical path setelah estimasi berubah. Kompres dengan crashing bila tenggat dekat: tambah developer ke API bukan ke activity non-kritis; catat biaya tambahan per hari.

  *Biaya dan risiko*: baseline biaya 50 juta; pada minggu ke-5 PV=20 juta, EV=15 juta, AC=22 juta → SV=−5, CV=−7, SPI=0,75, CPI=0,68; proyeksi EAC=50/0,68≈73,5 juta → perlu efisiensi atau negosiasi scope. Risk register: “API pihak ketiga terlambat” (prob 30%, dampak 5 hari, EMV 1,5 hari) → mitigasi mock API + kontrak SLA, owner backend; “anggota sakit” (prob 20%, dampak 3 hari) → knowledge sharing/documentation, backup owner; “scope bertambah” → change control CCB, bukan langsung dikerjakan.

  *Stakeholder dan kualitas*: sponsor/dosen butuh milestone dan laporan; pengguna butuh demo dan UAT; tim butuh backlog pembagian tugas. Power/interest: sponsor high-high → manage closely; pengguna high-interest/low-power → keep informed; pihak kampus high-power/low-interest → keep satisfied. Quality: DoD mencakup kode review, test lulus, dokumentasi; QA memeriksa proses (checklist), QC menguji output (UAT). *Change control*: permintaan fitur baru dari pengguna → impact analysis (tambah 2 sprint? biaya?) → CCB setuju/tolak → update baseline dan backlog → komunikasikan. *Closure*: verifikasi acceptance criteria, BAST, arsip kode/dokumen, lessons learned, rilis resource, serahkan ke operasi.


  #sub[Alur dokumen PAD dari awal ke akhir]
  Urutan yang saling mengunci: charter (izin, tujuan, batas) → scope statement/WBS/dictionary (apa yang dikerjakan dan tidak) → activity list + dependency + estimasi resource/durasi (PERT) → network diagram + CPM (tanggal dan critical path) → Gantt/baseline jadwal (milestone) → cost baseline/anggaran (EVM) → risk register + rencana respons → rencana stakeholder/komunikasi → pelaksanaan (QA/QC, laporan progres, rapat) → change control/CCB (setiap perubahan baseline) → closure/BAST/lessons learned. Setiap perubahan scope harus menjawab: siapa yang meminta, apa alasannya, berapa dampak pada WBS/jadwal/biaya/risiko, siapa yang menyetujui, dan bagaimana baseline diperbarui. Dokumen yang tidak memperbarui baseline setelah perubahan akan membuat laporan EVM dan jadwal menyesatkan. Untuk ujian, gunakan urutan ini sebagai kerangka agar jawaban tidak hanya menyebut istilah, tetapi menunjukkan kapan alat dipakai dan data apa yang menjadi masukannya.


  #sub[Penguatan kualitas dan pengadaan]
  *Quality audit* memeriksa kepatuhan proses; *inspection* memeriksa deliverable; acceptance criteria harus terukur dan disepakati sebelum pekerjaan dimulai. Di pengadaan, *SOW* menjelaskan deliverable, acceptance criteria, jadwal, dan harga; evaluasi vendor memakai kriteria berbobot. Kontrak memuat mekanisme perubahan, SLA, dan pembayaran milestone; risiko vendor tetap dipantau meski kontrak fixed-price.
]
