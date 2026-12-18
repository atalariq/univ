// Cheatsheet UAS Kapita Selekta — 7 sesi pasca-UTS (23 Okt - 4 Des 2026).
// Sumber: 4 PDF slide + 7 transkrip YouTube. Disusun dari awal, bukan dari cheatsheet teman.
#set page(paper: "a4", flipped: true, margin: 3.2mm)
#set text(font: "DejaVu Sans", size: 7.2pt, lang: "id", fill: luma(14))
#set par(leading: 1.65pt, spacing: 2.1pt, justify: false)
#set list(indent: 0pt, body-indent: 2.2pt, spacing: 1.3pt)
#set enum(indent: 0pt, body-indent: 2.2pt, spacing: 1.3pt)

#let topic(body) = block(above: 3.2pt, below: 1.8pt, sticky: true)[
  #text(size: 8.8pt, weight: "bold", body)
  #v(0.2pt)
  #line(length: 100%, stroke: 0.45pt + luma(80))
]
#let sub(body) = block(above: 2.3pt, below: 1pt, sticky: true, strong(body))

#columns(3, gutter: 2.8mm)[
  #topic[1 · Karier Startup — Nada Haroen (23 Okt)]
  *Inti:* startup = kecepatan, multitasking, iterasi; korporasi = compliance, proses panjang. Ritme "maraton dengan kecepatan sprint". Penopang: *iterative release* (rilis cepat, ambil feedback, perbaiki) + target jangka pendek.

  #sub[Uji kecocokan] 5 pertanyaan: mau jadi apa, motivasi, apa yang membuat fulfilled, hidup yang diinginkan, risiko yang bersedia ditanggung. Tukar: belajar banyak & cepat, kontribusi cepat, kerja cerdas dan lebih banyak vs kepastian, keamanan kerja, waktu pribadi.

  #sub[Tim EPD] Product (PM, Product Ops, Product Strategy), Engineering (BE, FE, QA, DevOps), Data (analyst, scientist, BI), Design & Research (user researcher, product designer, research ops). Struktur bisa berbeda antarperusahaan.

  #sub[Cara masuk] 4 anekdot: belajar mandiri lewat kursus daring lalu pindah karier; rekomendasi teman kuliah; magang jadi pegawai tetap setelah aktif membagikan portofolio di komunitas; networking di acara & seminar. Aksi: aktif bagikan perjalanan belajar, magang untuk eksplorasi (bukan sekadar SKS), networking, bersikap baik. Portofolio yang benar-benar dipakai orang > sekadar tugas kuliah. Pengalaman di perusahaan yang gagal/bangkrut bernilai bila bisa menceritakan pelajarannya.

  #sub[Tampil di era AI] Jadilah manusiawi; tunjukkan proses berpikir; tunjukkan AI membantu bukan mengemudi; mampu prompt & hasilkan karya dengan token seminimal mungkin; *be genuine*. Desain/tulisan AI cenderung seragam sehingga sentuhan manusia dicari; contoh lokal (warung burjo Jogja vs Jakarta) membuat jawaban AI generik.

  #sub[Bertahan & berkembang] *Survival:* mode belajar (berani bilang tidak tahu dan bertanya), miliki kesalahan dan jujur, self-organized (tidak ada yang mengawasi 100% waktu). *Thrival:* team player, rilis cepat untuk feedback, selalu penasaran + target jangka pendek. Remote menuntut kemampuan mendefinisikan jenjang sendiri; pengalaman kerja non-remote lebih dulu membantu.

  #topic[2 · Cloud — Lasita Azzahra (AWS) & Adrian Dwi Nata (Azure) (30 Okt)]
  *Tiga peran:* build it, operate it, secure it. Cloud = sumber daya komputasi lewat internet sesuai kebutuhan tanpa infrastruktur fisik; on-premise = beli server, siapkan jaringan, listrik, pendingin, maintenance sendiri.

  #sub[Komponen & arsitektur] Compute, storage, network, database, load balancer, region/AZ. Contoh web AWS: user → ALB → 2 EC2 di AZ berbeda → RDS; VPC & subnet atur jaringan, security group atur lalu lintas yang boleh. Dua server/AZ agar tidak bergantung satu server; arsitektur & konfigurasi harus benar.

  #sub[Troubleshooting nyata] (1) EC2 tak bisa diakses lewat SSM karena IAM role kurang izin → tambah custom permission, bukan buka port 22. (2) Dua akun gagal lewat Transit Gateway → cek route, route table, attachment, association. Masalah belum tentu server/jaringan; bisa IAM atau routing. Aktivitas cloud engineer: provision & configure, monitor & respond, troubleshoot, maintain & secure. Skill: networking, server, scripting, IaC, dokumentasi & koordinasi.

  #sub[Keamanan] *Shared responsibility* antara provider & customer. Aspek: IAM + network security (subnet publik vs privat, security group vs network ACL, batasi SSH/RDP, tidak semua server boleh diakses internet — banyak lewat intranet). Enkripsi *at rest* (disimpan) vs *in transit* (dikirim), kunci dengan KMS. Audit & deteksi: CloudTrail (catat aktivitas API, siapa mengubah apa kapan), GuardDuty (aktivitas mencurigakan), Security Hub (konsolidasi temuan). Contoh bahaya: inbound SSH port 22 sumber `0.0.0.0/0` → terekspos scanning & brute force; perbaiki dengan membatasi IP/port atau VPN, bastion host, SSM Session Manager.

  #sub[Model layanan] On-premise: customer urus networking sampai data. *IaaS*: vendor urus networking–virtualisasi; customer OS, middleware, runtime, app, data (EC2, Azure VM). *PaaS*: vendor urus sampai runtime; customer app & data (database terkelola MySQL/SQL Server). *SaaS*: vendor urus semua; customer tinggal pakai (Zoom, Teams, Microsoft 365).

  #sub[6 manfaat cloud] *Cost* (bayar sesuai pakai; resource dimatikan berhenti ditagih kecuali storage yang sudah dipesan), *speed* (deploy hitungan jam), *global scale* (alihkan workload ke region lain saat gangguan, misalnya ke Singapura/East Asia, tanpa dua server identik), *productivity* (tim IT bebas dari pekerjaan operasional untuk hal strategis), *performance* (scale up/down spesifikasi & scale out menambah server), *reliability* (DR + SLA; bisa sampai 99,999%).

  #sub[Ancaman & zero trust] Alasan penting: lindungi data sensitif (KTP/SIM), business continuity, compliance (ISO, UU PDP), hindari kerugian finansial. Ancaman: ransomware (contoh bank besar), malware, spam/phishing, password cracking, DDoS, MITM, zero-day, impersonation dari dalam. Risiko: data breach, salah konfigurasi tim IT, insider threat, isu compliance. *Zero trust* = nol kepercayaan, verifikasi terus termasuk internal; amankan identity (MFA/OTP, passwordless, conditional access, user/session risk; kasus akun global admin dicuri), device (inventory, endpoint management, antivirus, firewall), data (klasifikasi, enkripsi, DLP, edukasi staf), apps, infrastructure. Roadmap Microsoft: identity & access → device & apps → productivity & collaboration → data.

  #sub[Karier & portofolio] Peran: cloud architect / solution architect (desain), cloud engineer (implementasi & kelola), consultant, product manager; sertifikasi fundamental → associate → expert (security mulai SC-900); belajar Microsoft Learn, ExamTopics, Coursera, Udemy, YouTube topikal; magang & networking. Sertifikasi dinilai dari relevansi dengan deskripsi pekerjaan; gaji dipengaruhi pengalaman, sertifikasi, skala perusahaan. Q&A: masalah tersering = permission, lalu networking/routing (akun network terpusat, pisah production vs non-production), lalu keluhan data lambat. Portofolio: mini project di free tier, hati-hati billing, dokumentasikan masalah & solusinya.

  #topic[3 · Fire and Forget — Gustavo & Revandra (Mindo Solutions) (6 Nov)]
  *Masalah:* sinkron = 1 user mudah, 1.000 user serentak antre. Server = 4 "tangan": PDF 30 dtk, 500 email 45 dtk, panggil mitra 20 dtk, baca scan 25 dtk; 4 tangan × 40 pengunjung × 30 dtk → terakhir tunggu ±5 menit. Tambah server: mahal (free tier habis), lambat tetap lambat (30 dtk di server mana pun), DB/penyedia email/mitra punya batas.

  #sub[Solusi async] Jawab cepat dulu ("diterima" di bawah 1 dtk), kerja berat di background. Main thread hanya terima order & tulis to-do; worker mengambil dan mengerjakan tanpa blokir. Analogi: angkringan (satu orang semua) vs restoran (pelayan catat, koki masak). Ke background: kerja lambat (PDF, scan, banyak email, panggil mitra), momen sibuk (akhir bulan, impor/ekspor), bertimer (reminder, sync malam, bersihkan log).

  #sub[4 bagian] Sender (tidak ingat apa pun) → queue Redis/SQS (simpan sampai selesai) → worker Celery (kerja) → DB logbook (status & hasil). "Fire and forget" hanya untuk pemesan; sistem wajib ingat: sudah jalan? gagal? dua kali?

  #sub[Antrean: pilih] Redis (tercepat di memori; crash tergantung setting; default visibility ±1 jam; kita kelola; lokal). SQS (cepat, aman/replikasi; visibility default 30 dtk, bisa s.d. 12 jam; Amazon kelola; produksi). Tabel DB (paling lambat; aman; mekanisme belum selesai harus bikin sendiri; kecil). Pola: Redis lokal, SQS produksi; perilaku beda jadi uji di sistem nyata.

  #sub[Semantik kirim] *At most once*: bilang selesai saat diterima; bisa hilang, tak dobel; statistik/cache. *At least once* (dipakai): bilang selesai setelah tugas selesai; tak hilang, bisa dobel saat crash; uang/dokumen + idempotent. *Exactly once* = impian; nyatanya at-least-once + job aman diulang.

  #sub[Ack & antrean] Bilang "selesai" paling akhir. Visibility timeout harus > tugas tersulit; kalau lebih pendek, antrean mengira worker mati dan memberikannya ke worker lain saat yang pertama masih jalan. Dua server (redundansi/load balancing) juga bisa mengambil job sama → lock baris DB. Prefetch 1 (satu job per worker; cegah ekspor 20 menit menahan job cepat). Poison job = batasi percobaan. Dead letter queue = sisihkan setelah batas, alert, perbaiki bug, jalankan ulang.

  #sub[Retry] Layak diulang: internet hiccup, HTTP 429 (tunggu sesuai permintaan), mitra down (beberapa kali). Jangan: input salah, bug kode (gagal sama terus). Backoff eksponensial default Celery: 1, 2, 4, 8, 16, 32 dtk; tambah *jitter* acak 0..batas agar 1.000 job tidak kembali serentak dan menjatuhkan mitra lagi. *Idempotensi:* "kirim payout ke Alice" (bahaya) vs "pastikan payout #8812 ada" (aman). Cara: ID unik (DB tolak duplikat), cek & lock baris dulu, kirim request ID ke mitra.

  #sub[Tenggat bersarang] visibility timeout (antrean berikan ke orang lain) > hard limit (worker dihentikan paksa, tanpa cleanup) > soft limit (peringatan, job bisa simpan status) > runtime normal. Soft sebelum hard agar job bisa menulis "gagal". Restart worker yang memakai memori terlalu besar.

  #sub[Observabilitas/logbook] Satu baris per job, dicari ID dari antrean; retry memperbarui baris sama. Simpan: ID & nama, status/progres (menunggu, jalan 0–99%, retry count, sukses 100%, gagal), input, hasil & error, waktu mulai/selesai, siapa yang mulai, group ID. JSON seragam: status `success|partial_success|failure`, data, errors [{code, message, details}], metadata {duration_seconds, retry_count}. "480 dari 500 email" boleh partial. Pesan user sederhana ("tugas gagal"); detail teknis internal.

  #sub[Batch/grup] Lacak grup: 310 selesai, 30 gagal, 68% jalan; akhir: sukses/partial/gagal; batal hentikan yang menunggu; 50–200 job/grup. *Counting bug:* dua job baca 41 lalu sama-sama simpan 42 → satu hilang, grup macet 99%. Perbaikan: `UPDATE ... SET done = done + 1`.

  #sub[Praktik & contoh] Wrapper 6 langkah: cek user/input → cari/buat baris → tandai running → jalankan → kemas hasil → simpan & kabari. Retry jangan sentuh grup; gagal final tutup baris + hitung gagal; sukses tambah aman. Setting: acks_late, prefetch 1, JSON only, soft lalu hard limit, 3 retry (jeda membesar & acak, maks 10 mnt), restart worker besar, scheduled job expire. Lesson: forced stop lewat cleanup → failure hook baca DB & tutup baris; retry pakai ID sama; satu notifikasi per grup; "running" > hard limit = mati. Contoh Mindo (Yogyakarta, 2011; akuntansi + KOL marketing, klien WPP): Python/Django, PostgreSQL, Docker, Celery, AWS SQS + DLQ; kontrak 30–40 hlm ±30 dtk, e-sign ±20 dtk, demo kirim 1 kontrak 9,6 dtk tanpa blok UI; 1.000 influencer × 5 kontrak = 5.000 job, satu notifikasi grup. Modular via strategy pattern agar provider pembayaran bisa ditukar; AWS dipilih karena SLA 99%, DR, redundansi; perubahan pajak influencer (Maret) → modul pajak terpisah + ahli validasi.

  #topic[4 · Satelit LEO — Yoga Dwi Satrio Panuntun (SNT/PSN) (13 Nov)]
  *3 segmen:* ground (penghubung satelit–bumi–jaringan terestrial/IIX: gateway, TT&C, NOC/SCC), space (satelit = payload [kamera / transponder pemancar-pengolah sinyal] + bus), user (terminal/VSAT; antena di gedung ATM). Satelit = repeater di langit; tanpa IIX hanya jaringan tertutup (dipakai militer). Teknologi tertutup karena di beberapa negara kategori pertahanan; publikasi kebanyakan jurnal.

  #sub[Orbit & latensi] *GEO* ±35.000 km; 3 satelit cukup cover bumi kecuali kutub; latensi s.d. 500 ms; video call 500–600 ms + fiber 630–670 ms; bergerak 1–2 km di titiknya. *MEO* ribuan km (di bawah GEO); GPS; butuh puluhan–ratusan satelit; ±100 ms. *LEO* 500–2.000 km (VLEO ratusan); butuh ribuan (Starlink ±7.000); 20–50 ms; 7,2 km/s, 15× keliling bumi/hari; antena tracking, routing dinamis, otomasi berat. Batas kecepatan cahaya menentukan latensi.

  #sub[Kenapa satelit] Daerah 3T yang tak mungkin digelar kabel. PSN ±31.000 titik VSAT (mayoritas sekolah, lalu kesehatan, pemerintahan); broadband satelit tumbuh >50% (2025); 14 pesanan satelit GEO baru (2026). BRIN: satelit penginderaan jauh riset, tidak menjual foto; komersial (AIS) menjual foto.

  #sub[Tren] HTS = banyak spot beam/sel kecil (bukan satu berkas luas); payload programmable (ubah frekuensi & arah beam dari bumi, mirip SDN sampai hardware); ISL/tautan laser antarsatelit LEO (jadi router di ruang hampa); D2D (ponsel langsung ke satelit); multi-orbit (GEO+LEO saling backup); roket reusable/propulsi listrik (mendarat otonom butuh kode).

  #sub[Ground & alur sinyal] Gateway: antena 4,5–13 m, ruang server, PoP fiber–satelit; IP hub atur user & routing; ada VLAN, QoS, firewall. TT&C: telemetry/tracking/command, pantau kesehatan & ubah konfigurasi (tanpa maintenance fisik setelah diluncurkan). NOC/SCC: layanan, perangkat, lingkungan/HVAC (perangkat 24 jam harus dingin). Modem modulasi/demodulasi; front-end RF: BUC, HPA, antena. Uplink bumi→satelit; downlink satelit→bumi. Video call: HP → VSAT → satelit → gateway → internet → lawan → kembali.

  #sub[Operasi & skill] Routing, VLAN, QoS, firewall; NMS (SNMP, Grafana, Zabbix) + otomasi alert; pantau RF, modem, antena tracking, suhu, cuaca/rain fade. Kasus: RF hilang di monitoring tapi layanan jalan → pindah port. Skill: RF & propagasi, Linux & jaringan (wajib), Python; sertifikasi HCIA/MTCNA/CCNA, pelatihan ASI; portofolio proyek satelit → peluang PSN; magang ±3/semester; Nusantara 3 diluncurkan Falcon 9 dari Cape Canaveral; 11 site Batam–Jayapura; pelatihan ke Prancis/Tiongkok.

  #topic[5 · HIS — Awalia Harfiani (Nexmedis) (20 Nov)]
  *HIS bukan CRUD:* model digital organisasi RS; 3 karakter: 24 jam, regulasi ketat, keselamatan pasien. Jawaban umum satu semester (registrasi, jadwal, RME, resep, bayar, laporan = login+CRUD) tidak cukup.

  #sub[Skala & SATUSEHAT] 3.284 RS (2025): 2.770 umum (84%), 514 khusus (16%); PMK 24/2022 terbit Agustus 2022; wajib RME 31 Des 2023; 63% RS ber-RME sudah kirim data ke SATUSEHAT (1.862 dari 2.956, Maret 2024). SATUSEHAT (Juli 2022) = platform Kemenkes, format HL7 FHIR, tukar riwayat antar faskes agar pasien tak isi ulang data.

  #sub[Satu pasien satu perjalanan] Pak Budi IGD 22.00 → admisi cek BPJS → triase → order lab/rontgen → rawat inap 3 hari (visite, obat, pindah kamar) → resume → kasir → casemix kode klaim BPJS → SATUSEHAT. ±10 peran, 8 unit, 4+ sistem eksternal (VClaim, E-Klaim, SATUSEHAT, LIS, PACS/RIS).

  #sub[8 peran, data berbeda] Admisi (identitas, penjamin, SEP); perawat (asesmen, vital, asuhan); DPJP (diagnosis, order, resume); farmasi (resep, interaksi, stok); lab/radiologi (order, hasil, bridging); kasir (tagihan per penjamin); casemix (koding ICD, berkas klaim); manajemen (laporan, kinerja, pendapatan). Satu perubahan layar bisa ganggu layar lain.

  #sub[7 sumber kompleksitas] state & siklus hidup; billing & penjaminan; regulasi & standar; integrasi; akses & privasi; keselamatan pasien; operasional & perubahan — ketujuhnya saling terkait.

  #sub[Kasus Batal Pulang] 4 pertanyaan: tagihan sudah dibayar? obat sudah diserahkan? order lab/radiologi selesai? data sudah terkirim ke BPJS/SATUSEHAT? Darinya ada 8 skenario (status tagihan × status eksekusi order). Pelajaran: modelkan state machine eksplisit, bukan `is_pulang = true`.

  #sub[Billing] Sumber: tindakan, visite, obat/BHP, kamar/hari, lab/radiologi, administrasi. Pembayar: umum (per item), BPJS (INA-CBG per paket diagnosis), asuransi (plafon + persetujuan), perusahaan (kontrak, tagihan kolektif). Bayi rawat gabung menyatu ke tagihan ibu; naik kelas BPJS = pasien bayar selisih di luar paket, memengaruhi klaim.

  #sub[Regulasi → kode] PMK 24/2022 → audit trail, kerahasiaan, retensi. SATUSEHAT/HL7 FHIR R4 → pemetaan resource FHIR tiap kunjungan. BPJS VClaim/Antrean/E-Klaim → SEP, rujukan, antrean daring, bridging dengan aturan berubah. ICD-10/ICD-9-CM → koding diagnosis/tindakan, master data & pemetaan katalog RS.

  #sub[Integrasi] Dalam: LIS, PACS/RIS, ERP/akuntansi. Luar: BPJS, SATUSEHAT, Mobile JKN. Protokol berbeda: HL7 FHIR, DICOM, REST API. Sandbox/kredensial produksi sering belum ada → uji pakai mock. Mitra pasti pernah down; pendaftaran tak boleh berhenti. BPJS error diperbaiki pusat (Jakarta); RS bisa pakai prosedur konvensional/feeder.

  #sub[Akses & privasi] Berbasis fungsi, bukan menu. Contoh form asesmen: DPJP lihat/isi/ubah/tanda tangan; perawat & bidan hanya lihat; kasir tidak. Satu akses unit ≠ boleh isi semua form unit. Audit trail: siapa, kapan, apa. IGD darurat: akses darurat dengan alasan, tercatat, ditinjau kemudian. Alergi bentrok antar unit → super admin/tim IT RS atur siapa boleh mengisi + audit jelas.

  #sub[Keselamatan pasien] Identitas tertukar → minimal 2 penanda (nama + tgl lahir) di tiap layar. Alergi tak terlihat → banner di kepala halaman + muncul saat meresepkan. Salah dosis → satuan dari daftar baku, bukan ketik bebas. Order tak dikerjakan → lacak status (terkirim, diterima, dikerjakan, selesai). Kasus UDD (unit dose dispensing): ditunda sampai alur resep, farmasi, kasir siap — menunda lebih aman daripada rilis berisiko.

  #sub[Operasional] 24 jam tanpa maintenance ideal; pergantian shift butuh data jelas; literasi digital beragam; jaringan daerah terbatas; 169 permintaan/6 bulan (contoh), bergelombang; deploy tengah malam; tidak ada toleransi downtime layanan.

  #sub[4 skill & AI] Domain modeling (state/transisi eksplisit, tanya "jika begini lalu bagaimana?"), requirement engineering (journey → BRD → PRD → acceptance → UAT), integrasi tahan gangguan (idempotency, retry, queue, mock; mitra pasti gagal), pengujian menyeluruh (test case dari acceptance + e2e). AI bantu tulis kode dari PRD, susun test case, rapikan dokumen; manusia paham alur klinis/BPJS, putuskan trade-off keselamatan, ngobrol dengan dokter/perawat/kasir. Squad = 1 BE + 1 FE + agentic AI. Siklus 7 tahap: masukan → discovery (journey matrix, SME) → BRD → PRD (alur, user story, acceptance) → dev + AI → test/UAT → release → feedback. Q&A: AI dipakai di pengembangan (bukan sistem user), tiap langkah wajib divalidasi, code review, cek keamanan berkala DevOps; prompt bagus (AI cenderung beri solusi A–M padahal diminta A–E); nomor HP bisa jadi penanda unik di daerah tanpa KTP; uji serius & berani bilang "belum". Tiga takeaway: satu tombol bisa 8 skenario; paham domain = keunggulan kompetitif; ketepatan > kecepatan.

  #topic[6 · HPC — Miftahul (FKKMK UGM) (27 Nov)]
  *Definisi:* big compute (Microsoft); seni/ilmu kelompok sistem canggih untuk simulasi & analisis data di luar sistem komersial (NVIDIA); gabungan sumber daya jadi satu superkomputer/klaster (Ubuntu); komputasi kompleks cepat di banyak server paralel (Red Hat). Sederhana: banyak komputer bekerja seperti satu komputer raksasa.

  #sub[Manfaat & kapan] Kecepatan & efisiensi (bulan/tahun → jam/menit). Penemuan ilmiah (iklim, astrofisika, molekul obat), desain/optimasi produk (aerodinamika, ketahanan material tanpa prototipe), data besar & training AI, kesehatan (genom, citra medis). Kapan: data ratusan GB–TB (mis. spasial), PC berminggu-minggu (AI, rendering ribuan frame), hasil cepat bertenggat (forensik log, keamanan siber).

  #sub[Istilah] Node = satu komputer/server; cluster = banyak node di LAN; core/accelerator = CPU/GPU; parallel computing = pecah masalah jadi ribuan tugas serentak; job scheduler = atur antrean banyak user (Slurm, PBS, Torque/Open PBS). Serial: masalah dipecah langkah berurutan, satu prosesor. Paralel: dipecah ratusan/ribuan tugas, dibagi ke semua prosesor, hasil digabung.

  #sub[Arsitektur & batas] PC: input → proses → output + monitor/disk. HPC: login node (SSH/CLI/kontainer) + switch + compute node (CPU/GPU) + storage node; NFS mount storage/compute ke login node, user cukup di login node. Minimal HPC: >1 node (minimal 2), NFS, job scheduler (Slurm), jaringan latensi rendah. Bukan HPC: 1 PC mahal (128 GB RAM = workstation), 20 PC lab di LAN tanpa parallel interconnect/orchestration/shared storage; 1 server banyak VM = simulasi.

  #sub[Fasilitas] UGM DTI: GPU Tesla V100, RAM 256 GB, 20 core, 5 TB; CPU 12 core 3,6 GHz, 128 GB; AI Center DGX (V100, 28 CPU, 512 GB), Intel Core X 64 core, 12 GPU, RAM s.d. 256 GB. FMIPA: Big Bang Solis (GTX 1080 Ti 16GB, GTX 2080 32GB, GTX 1070 16GB, RTX 2070 16GB), Big Bang Luna (A100, NVLink gen 3, NVSwitch gen 2, dual AMD EPYC 7742). FKKMK Biru Baruna: 76 core, 352 GB; 1 login, 1 master, 2 worker, 10 compute (Xeon 4c/8t 2,8 GHz, 64 GB, 10 TB), 1 storage (16c/32t, 192 GB, 160 TB); CLI. DTEDI pakai Docker. BRIN: Mahameru (64 core, 92 node, 256 GB/node, GPU A100 80 GB 8 node, 18 PB); AKF ASEAN-Korea (AMD EPYC 32 core, 9.472 core/76 server, RAM 1,5 TB/node, 64 GPU NVIDIA, 4 PB, 4,28 petaflops). AKF fokus komputasi (data ditarik setelah selesai); Mahameru 18 PB untuk data riset BRIN. 1 PB = 1.000 TB = 1 juta GB.

  #sub[Akses & belajar] Mahameru gratis via proposal BRIN (elsabrin.go.id) untuk tugas akhir/AI/LLM dengan dosen; AKF untuk mahasiswa/dosen/peneliti Indonesia dengan supervisor. Mulai: Linux + CLI/SSH, VM (VirtualBox/KVM/Docker) 1 login + 2 compute + 1 storage, Slurm, kontainer, manfaatkan HPC UGM/BRIN, workshop, magang. Q&A: Biru mayoritas riset kesehatan/biomedis (lesi kanker, TBC dahak), psikologi; software dipasang sesuai request; antarunit UGM tak terhubung; akses hanya jaringan UGM; TRPL/PRPL boleh; minimal 2 node; Docker di DTEDI, CLI di Biru.

  #topic[7 · Who Pays for the Free Internet? — Hilmi Al Fatih (SmartNews) (4 Des)]
  *Biaya:* Google ±USD 750 juta/hari ≈ Rp 14 triliun/hari (kurs 18.400) ≈ USD 8.700/detik; Wikipedia ±Rp 9 miliar/hari; Meta ±Rp 6 triliun/hari (±700× Wikipedia). Internet tidak gratis, hanya tidak dibayar pengguna. Iklan = 73% pendapatan Google, 97,6% Meta. YouTube ads 2025 USD 40,4 miliar; ads + langganan >USD 60 miliar ≈ Rp 2 triliun/hari. YouTube bayar kreator USD 100 miliar+ (2022–2025) ≈ USD 25 miliar/tahun ≈ Rp 1,3 triliun/hari: long-form kreator 55% (YouTube 45%), Shorts 45% dari pooled fund.

  #sub[4 pemain & loop] Pengiklan (TEDI, merek skincare fiktif, Rp 10 juta/hari), kreator (penerbit: punya audiens, jual akses), platform YouTube, penonton (watch time = perhatian). Kreator upload → penonton nonton gratis → pengiklan bayar YouTube → YouTube bagi ke kreator.

  #sub[Direct deal vs YouTube] Direct: flat fee, iklan sama ke semua penonton, data kasar (views, ringkasan audiens, kode promo). YouTube: lelang per tayangan, penonton diprediksi peduli lintas kanal, data per iklan (view/klik/pembelian), kreator dapat bagian (55%). YouTube menang di matching.

  #sub[Peta industri] DSP = agen pembeli (The Trade Desk, Amazon DSP, DV360); ad exchange = rumah lelang; SSP = agen penjual (Magnite, PubMatic, Google Ad Manager); publisher = pemilik perhatian. YouTube = walled garden Google: Google Ads/DV360 beli, auction YouTube jual, semua kotak Google; pengiklan hanya lewat tools Google; DSP luar tak bisa beli YouTube. Di open web tiap kolom bisa perusahaan berbeda.

  #sub[Perjalanan 100 ms] Retrieval (targeting, sisa budget, frequency cap, safety; jutaan → ribuan) → ranking (ML prediksi pCTR & pCVR; ribuan → puluhan) → auction (bid × chance; puluhan → 1) → serve. Lalu belajar dari view/click/purchase → retrain model + update pacing. Kunci: ranking pakai bid × chance, bukan bid saja.

  #sub[Nilai per view] `nilai = harga × pCTR × pCVR`; contoh Rp 50.000 × 2% × 5% = Rp 50. Konversi: CPA = harga × pCTR × pCVR; CPC = harga × pCTR; CPM = harga ÷ 1.000; eCPM = nilai per view × 1.000. Contoh Buna (22, skincare): TEDI Rp 50, Game Rp 10, Bank Rp 30 → TEDI menang. Gibran (35, gim): TEDI Rp 2,5, Game Rp 40, Bank Rp 30 → Game menang.

  #sub[2 cara bid] (1) Tanpa batas budget: "pembelian bernilai Rp 50.000" → bid = Rp 50.000 × chance. (2) Dengan budget Rp 10 juta/hari: "dapatkan pembelian sebanyak mungkin" → bid = knob × chance; YouTube menyetel knob sepanjang hari. (1) = (2) dengan knob tetap di nilai sebenarnya.

  #sub[Kasus 1: lelang harga kedua] Harga pertama (bayar bid sendiri): bid nilai → 0; 80% → +14; 60% → 0; 120% → −23; terbaik +18. Untung bergantung tebakan pesaing; n penawar uniform → b* = (n−1)/n × v; 5 pesaing ≈ 5/6 v. Harga kedua (bayar bid pesaing tertinggi): bid nilai → +20 = terbaik; 80% → +16; 60% → 0; 120% → +13. Math: `max Σ xi(vi − ci)`; tanpa budget menang bila vi ≥ ci; harga kedua b* = v (jujur). Contoh: menang atas bank Rp 30/view → bayar `Rp 30 / (2% × 5%) = Rp 30.000` per pembelian (lebih rendah dari bid Rp 50.000); harga nyata per view puluhan rupiah. Catatan: banyak slot per halaman → GSP tak lagi sepenuhnya jujur; OpenRTB pindah first-price 2017–2019 (header bidding); advertiser pakai auto-bidding dari target CPA.

  #sub[Kasus 2: pacing budget] `max Σ xi pi` subject `Σ xi ci ≤ B`; Lagrange `L = Σ xi pi − λ(Σ xi ci − B)` → menang bila `pi/λ ≥ ci` → `bid = (1/λ) × pi`. Knob Rp 50.000 → menang 32% user, belanja Rp 10 juta, 289 pembelian, rata-rata Rp 34.586. Tanpa pacing: habis pukul 09.00 atau sisa di tengah malam; knob tinggi ikut beli yang mahal, knob stabil hanya beli yang murah — satu knob (1/λ) paling efisien. Dua loop: luar antarhari (budget → CPA; CPA mahal → TEDI turunkan budget/keluar, murah → tambah budget) dan dalam sepanjang hari (ukur spend vs plan, geser knob). Setpoint = kurva belanja ideal; error; controller; actuator knob; ukur actual spend = tracking (termostat/autopilot).

  #sub[PID] P = Kp·e (gap sekarang), I = Ki·∫e (akumulasi masa lalu, perbaiki sisa error), D = Kd·de/dt (tren, rem overshoot); `e = plan − actual`. Grafik: biru tanpa pacing; oranye P saja (tertinggal, sisa ±Rp 0,4 juta); hijau PID ≈ Rp 10,0 juta. Batas PID: windup/catch-up panic (iklan berhenti/budget naik → I menumpuk → knob maks), sulit tuning (Rp 10 juta vs Rp 1 miliar; hari biasa vs Harbolnas 12.12), hanya lihat belakang (lonjakan malam terlambat), data terlambat/berisik (D perkuat noise). Outage 08.00–12.00: catch-up knob Rp 150rb → 252 pembelian; re-plan knob Rp 57rb → 265 pembelian (sama-sama Rp 10 juta). Perbaikan: batasi knob & I, forecast/MPC (hari ke-20 sisa Rp 300rb/10 hari = Rp 30rb/hari), auto-tune, bersihkan sinyal.

  #sub[Wrap & karier] Platform butuh prediksi pCTR/pCVR (statistik/ML), jutaan request ±100 ms di ribuan mesin (CS/distributed systems), system thinking (kontrol/systems). Karier: aerospace (control, math optimization, systems thinking) → data platform LINE → Ads SmartNews; fundamental bertahan: Lagrange (1788) → knob = 1/λ, PID (1922) → pacing; AI/tools cepat berubah (ChatGPT Nov 2022). 3 takeaway: internet gratis dibayar pengiklan (73% Google, 97,6% Meta) lalu dibagi ke kreator; platform menang lewat matching (nilai view = price × chance); bidding = math, budget = control. Soal akhir: suku PID yang memperbaiki sisa error = I (Integral). Q&A: Premium proporsinya kecil; filter iklan otomatis di skala besar, manusia untuk kasus kecil; kreator bisa pilih kategori iklan.

  #topic[Peta jawaban UAS]
  *Ide pokok 7 sesi:* (1) startup = kecepatan & bukti karya + manusiawi di era AI; (2) cloud = build/operate/secure, shared responsibility, zero trust; (3) background jobs = jawab cepat, sistem yang ingat (queue, retry, idempotent, logbook); (4) satelit = repeater di langit + ground segment; orbit menentukan latensi & otomasi; (5) HIS = model digital RS, state & keselamatan pasien > kecepatan; (6) HPC = banyak node diorkestrasi untuk komputasi paralel; (7) free internet = pengiklan bayar via lelang (bid × chance) + pacing (PID).

  *Siklus/proses yang bisa ditanya:* antrean job (sender → queue → worker → DB); paket satelit (HP → VSAT → satelit → gateway → internet); 100 ms iklan (retrieval → ranking → auction → serve → learn); loop PID pacing; siklus rilis HIS 7 tahap; build–operate–secure cloud.

  *Manfaat + contoh:* cloud (free tier, SLA, multi-AZ); background jobs (5.000 slip gaji serentak; 5.000 kontrak influencer); satelit (daerah 3T, 31.000 VSAT sekolah); HPC (kanker/TBC, iklim, AI); HIS (IGD, klaim BPJS).

  *Tren IT:* satelit LEO/D2D untuk daerah terpencil; AI generatif menggeser kerja engineer (HIS, startup); ekonomi iklan & perhatian; cloud & otomasi.

  *Soft skill:* mode belajar, own mistake, self-organized, team player, curious (Sesi 1); troubleshooting sistematis, dokumentasi, komunikasi (Sesi 2); desain modular & berpikir kegagalan (Sesi 3); paham pengguna, berani menunda fitur berisiko (Sesi 5).
]
