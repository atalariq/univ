# Catatan Rekayasa Kebutuhan Perangkat Lunak

Catatan ini menghubungkan proses menggali kebutuhan, menganalisis, menulis spesifikasi, memvalidasi, dan mengelola perubahan. Fokusnya bukan menghafal nama teknik, tetapi bisa memilih teknik yang tepat dan menjaga kebutuhan tetap bisa ditelusuri.

Dokumen pendamping:

- `quickref.typ`: checklist dan pola kerja untuk elicitation, validasi, SRS, dan requirement management.
- `cheatsheet.typ`: ringkasan B&W untuk persiapan ujian.

## 1. Fondasi requirements engineering

**Requirement** punya tiga makna yang saling melengkapi:

1. Kebutuhan pengguna untuk memecahkan masalah.
2. Kewajiban yang harus dipenuhi sistem.
3. Representasi tertulis dari keduanya.

**Stakeholder** adalah siapa pun yang berpengaruh langsung atau tidak langsung: pengguna, administrator, manajemen, auditor, entitas legal, penyerang, dan sistem tetangga.

Tujuan RE: mengetahui dan menyepakati kebutuhan, mendokumentasikannya sesuai standar, dan mengelolanya sepanjang siklus hidup.

**Empat aktivitas inti:**

- Elicitation.
- Documentation/specification.
- Validation and negotiation.
- Management, yang berjalan melintang sepanjang proses.

Aktivitas ini berlaku di tiga tingkat: stakeholder, system, dan software.

**Ponderous vs lightweight:**

- Ponderous: kebutuhan digali lengkap di awal, RE dianggap fase terbatas. Cocok untuk Waterfall/V-Model.
- Lightweight: kebutuhan digali saat dibutuhkan, RE dianggap proses berkelanjutan. Cocok untuk XP/Agile.

**Tiga jenis requirement:**

- Functional: perilaku dan fungsi sistem.
- Quality/non-functional: kualitas yang diinginkan.
- Constraint: batas yang tidak bisa dikendalikan tim.

**Komunikasi:** proses encode → transmit → decode bisa kehilangan makna. Solusinya glosarium, bahasa formal seperti UML, dan percakapan tatap muka. Requirements engineer berperan sebagai penerjemah antara pengguna dan developer.

**Biaya kesalahan:** sekitar 60% kesalahan proyek berasal dari requirements; biaya perbaikan naik sekitar 20 kali di coding dan 100 kali di acceptance testing. Ini alasan RE bukan formalitas.

## 2. Elicitation

Elicitation adalah seluruh aktivitas menemukan kebutuhan, dijalankan bersama pelanggan dan pengguna. Ini proses kompleks karena pelanggan jarang punya gambaran jelas dan kebutuhan antar-orang bisa bertentangan.

**Empat sindrom:**

- **Yes, But:** pengguna menyetujui di awal, lalu menolak hasilnya.
- **Undiscovered Ruins:** kebutuhan yang belum ditemukan dianggap tidak ada.
- **User and Developer:** pengguna dan developer punya bahasa serta prioritas berbeda.
- **The sins of your predecessors:** kebutuhan terpengaruh sistem lama yang buruk.

**Sumber kebutuhan:** stakeholder, dokumen regulasi, sistem warisan, sistem lain, data penggunaan, dan media sosial.

**Kelompok teknik:**

- Questioning: interview, questionnaire, brainstorming.
- Observational: observation, ethnography, apprenticeship.
- Creativity: workshops, prototyping, storyboarding.
- Document-based: analisis dokumen, sistem lama, regulasi.
- Supporting: mind map, voting, prioritization.

Survei 414 proyek industri menemukan workshop stakeholder, studi sistem yang ada, dan reuse spesifikasi sebagai teknik paling sering dipakai; teknik kreativitas jarang.

**Interview:**

- Tujuan: merekam informasi, menggali akurat, membuat narasumber merasa didengar.
- Jenis: tertutup dan terbuka.
- Pertanyaan berorientasi masalah lebih baik daripada pertanyaan solusi.
- Tahap: perencanaan, wawancara, konsolidasi, tindak lanjut.
- Kesalahan: tidak mewawancarai orang yang tepat, bertanya terlalu langsung, wawancara satu per satu, menganggap ucapan pengguna otomatis benar.

**Brainstorming:** dua fase, *The Storm* untuk menghasilkan ide sebanyak mungkin, *The Calm* untuk menyaring. Ada moderator dan scribe.

**Analisis sistem lama:** fokus pada apa yang dipakai, tidak dipakai, hilang, dan bagaimana sistem sebenarnya digunakan.

**Proses RE:** input berupa informasi sistem lama, kebutuhan stakeholder, standar, regulasi, dan domain; output berupa agreed requirements, system specification, dan system models. Tidak ada satu proses ideal karena maturity, budaya, dan domain berbeda.

## 3. Requirements analysis

Analysis menjawab **what**, bukan **how**. “Sistem mengizinkan pengguna menarik tunai” adalah what; “atribut disimpan di hash table” adalah how.

Tiga pemeriksaan:

- **Necessity:** apakah requirement berkontribusi pada tujuan bisnis?
- **Consistency and completeness:** apakah ada kontradiksi atau layanan yang terlewat?
- **Feasibility:** apakah requirement masuk akal terhadap anggaran, jadwal, dan teknologi?

**Analysis checklist** menandai:

- Premature design.
- Gabungan beberapa requirement.
- Gold plating, fitur yang tidak perlu.
- Perangkat non-standar.
- Tidak sesuai tujuan bisnis.
- Ambigu.
- Tidak realistis.
- Tidak bisa diuji.

**Interaction matrix:** bandingkan requirement berpasangan. Nilai `1` untuk konflik, `1000` untuk tumpang tindih, `0` untuk independen.

**Negosiasi:** konflik adalah perbedaan prioritas, bukan kegagalan. Tahapnya discussion, prioritization, agreement. Pertemuan negosiasi: information, discussion, resolution.

**Model:** tiga perspektif:

- Data: ER diagram, class diagram.
- Functional: data flow diagram, activity diagram.
- Behavioral: state chart.

Functional requirement menjelaskan perilaku; non-functional memuat constraint dan quality. Contoh blood pressure monitor: mengukur tekanan adalah fungsi, selesai 10 detik adalah performance, peluang gagal di bawah 0,01 pada 500 pembacaan pertama adalah reliability.

## 4. VORD

Viewpoint-Oriented Requirements Definition memulai dari viewpoint, bukan dari daftar fitur.

Langkah:

1. Identifikasi viewpoint: siapa yang punya kepentingan?
2. Kumpulkan service dari tiap viewpoint.
3. Analisis data dan control.
4. Temukan konflik antar-viewpoint.
5. Susun template VORD.

Kolom penting: viewpoint, service, data, control, masalah/konflik, keputusan.

VORD berguna ketika banyak stakeholder dan kepentingan bertabrakan. Ia tidak menggantikan use case; VORD membantu menemukan sudut pandang yang mungkin terlewat.

## 5. Requirement validation

**Validation:** build the right product. Membandingkan spesifikasi dengan tujuan stakeholder/bisnis.
**Verification:** build the product right. Memeriksa desain/implementasi terhadap spesifikasi.

**Analysis vs validation:**

- Analysis: “have we got the right requirements?” pada bahan mentah.
- Validation: “have we got the requirements right?” pada draft final.

Yang dicek: completeness, consistency, standar, konflik, kesalahan teknis, dan ambiguitas.

Input: draft SRS, pengetahuan organisasi/bisnis/tim, standar. Output: problem list dan agreed actions.

**Enam tahap review:**

1. Plan: pilih reviewer, waktu, tempat.
2. Distribute: kirim dokumen.
3. Prepare: reviewer membaca dan mencatat masalah.
4. Meet: diskusi dan sepakati aksi.
5. Follow up: jalankan aksi.
6. Review: perbarui dokumen dan review ulang jika perlu.

**Empat tipe masalah dan aksi:**

| Masalah | Aksi |
| --- | --- |
| Need clarification | Tulis ulang lebih jelas |
| Missing information | Tanya stakeholder |
| Conflict | Negosiasi |
| Unrealistic | Sepakati versi realistis |

**Pre-review check:** selesaikan masalah mudah dulu (typo, missing info) agar waktu review tidak habis. Reviewer wajib mencakup domain expert dan end user.

**Reviewer checklist:** mudah dipahami, tidak redundan, lengkap, tidak ambigu, konsisten, terorganisasi, sesuai standar, dan traceable.

**Teknik validasi:** prototyping, model analisis, inspection, requirement testing.
**Teknik verifikasi:** traceable specs, testing, code inspection, code analysis.

## 6. Dokumen requirement dan standar

Dokumen requirement menyatakan **apa** dan **seberapa baik**, bukan **bagaimana** membangun.

Empat jenis isi:

- System context: proses bisnis, stakeholder, alasan.
- Organizational: constraint, standar, biaya, risiko.
- Functional: apa yang harus dilakukan.
- Non-functional: seberapa baik.

Dua tingkat abstraksi:

- **User view:** masalah dan pengalaman pengguna. Contoh: IEEE 1362 ConOps, Volere.
- **Developer view:** perilaku dan kualitas yang harus dibangun. Contoh: IEEE 830 SRS, Volere.

**Evolusi standar:** Volere 1995 → IEEE 830/1233/1362 1998 → ISO/IEC/IEEE 29148 2011 → revisi 2018 → Volere 4th ed. 2024. SRS 29148 membangun outline IEEE 830.

**Volere:** 27 bagian dalam 5 kelompok:

- Project drivers: purpose, stakeholder, users.
- Project constraints: mandated constraints, naming, facts/assumptions.
- Functional: scope, functional/data requirements.
- Non-functional: look and feel, usability, performance, operational, maintain, port, security, cultural, legal.
- Project issues: open issues, off-the-shelf, new problems, tasks, cutover, risks, costs, documentation, waiting room, ideas.

**Snow card:** satu requirement berisi ID, type, use case, description, rationale, originator, fit criterion, conflicts, history, customer rating.

**Fit criterion:** membuat requirement terukur dan bisa diuji. Contoh: “waktu pengembalian disimpan sampai menit terdekat.”

**IEEE 1362 ConOps:** current system, justification, proposed system.
**IEEE 830 SRS:** introduction, overall description, specific requirements, appendices.
**ISO/IEC/IEEE 29148:2018:** stakeholder, system, software requirements; `shall/should/may`; traceability.

## 7. Requirements management

RM menjaga requirement dan informasinya tetap tersedia, terstruktur, dan mudah diakses sepanjang siklus hidup.

**Tujuh pilar:**

1. **Attributes:** ID, nama, deskripsi, versi, penulis, sumber, stabilitas, risiko, prioritas.
2. **Views:** filter per peran/tugas; condensed view untuk agregat.
3. **Prioritization:** ranking, top-ten, klasifikasi, Kano; analitis: Wiegers matrix, AHP, QFD, cost-value.
4. **Traceability:** pre-RS (asal), antar-requirement (derives/refines/replaces), post-RS (desain, kode, tes).
5. **Versioning:** versi, konfigurasi, baseline.
6. **Change management:** CCB, change request, analisis dampak.
7. **Measurement:** metrik produk dan proses.

**Traceability:** tanpa traceability, analisis dampak lambat dan perubahan bisa meninggalkan test case yang basi. Matriks 2.000 requirement = 4 juta sel, tidak praktis; gunakan graf atau tool.

**Versioning:** v1.2 = versi 1, inkremen 2. Perubahan besar menaikkan versi dan mereset inkremen. **Configuration** = satu versi per requirement, konsisten, bisa diidentifikasi. **Baseline** = konfigurasi stabil yang dibagikan dan dipakai merencanakan rilis.

**Change request:** CR → analisis dampak → evaluasi biaya-manfaat → setuju/tolak → prioritaskan → tugaskan ke rilis → implementasi dan validasi. Jenis: korektif, adaptif, eksepsional.

**CCB:** mengklasifikasi, mengestimasi, menimbang, menerima/menolak. Perubahan terlalu jarang berarti stakeholder tidak peduli; terlalu sering berarti elicitation/negosiasi lemah.

## 8. RE dan RM tools

**RD tools:** elicitation, prototyping, modeling. Kurang matang, dampak lebih kecil.
**RM tools:** versi, atribut, tracing, status. Lebih matang, dampak lebih besar.

Manfaat RM tool: versi/perubahan, atribut, analisis dampak, deteksi requirement hilang/berlebih, status, kontrol akses, komunikasi, reuse, issue tracking, subset per rilis.

Fitur umum: manage, capture, trace, output, integrate, access help.

**Integrasi:** apakah tool bisa bertukar data dengan tool desain, kode, dan test? Bagaimana memastikan semua test tertaut?

**Tujuh langkah seleksi:**

1. Daftar kebutuhan sebagai kriteria.
2. Beri bobot.
3. Demo/trial.
4. Nilai semua tool dengan cara sama.
5. Jumlahkan skor berbobot.
6. Pilot di proyek nyata.
7. Putuskan berdasarkan skor, biaya, dukungan, dan pendapat pengguna.

**Biaya itu gunung es:** lisensi hanya puncak; hitung maintenance, instalasi, administrasi, dukungan, pelatihan.

**Peringatan:** jangan membuat tool sendiri; tool tidak menutupi proses, pelatihan, disiplin, atau pengalaman. Tidak ada tool yang bisa memberi tahu requirement hilang atau salah tanpa berpikir dan peer review.

## 9. Latihan

1. Sebutkan tiga makna requirement.
2. Apa empat aktivitas inti RE?
3. Apa beda validation dan verification?
4. Apa beda analysis dan validation?
5. Sebutkan empat sindrom elicitation.
6. Kapan memakai interview tertutup dan terbuka?
7. Apa tiga pemeriksaan analysis?
8. Apa nilai interaction matrix untuk konflik, overlap, dan independen?
9. Sebutkan enam tahap review.
10. Sebutkan empat tipe masalah review dan aksinya.
11. Apa tiga jenis traceability?
12. Apa beda versioning, configuration, dan baseline?
13. Sebutkan tujuh pilar RM.
14. Sebutkan tujuh langkah seleksi tool.
15. Mengapa tool tidak bisa menggantikan proses?

### Kunci jawaban

1. Kebutuhan pengguna, kewajiban sistem, representasi tertulis.
2. Elicitation, documentation/specification, validation/negotiation, management.
3. Validation = build right product; verification = build product right.
4. Analysis pada bahan mentah; validation pada draft final.
5. Yes But, Undiscovered Ruins, User and Developer, sins of predecessors.
6. Tertutup untuk data terstruktur; terbuka untuk eksplorasi dan alasan.
7. Necessity, consistency/completeness, feasibility.
8. Konflik = 1; overlap = 1000; independen = 0.
9. Plan, distribute, prepare, meet, follow up, review.
10. Clarification → rewrite; missing → ask; conflict → negotiate; unrealistic → realistic version.
11. Pre-RS, antar-requirement, post-RS.
12. Versioning = nomor versi; configuration = satu set versi konsisten; baseline = konfigurasi stabil yang dibagikan.
13. Attributes, views, prioritization, traceability, versioning, change management, measurement.
14. Criteria, weight, demo, score, weighted total, pilot, decide.
15. Tool tidak bisa menggantikan proses, pelatihan, disiplin, pengalaman, dan peer review.

## 10. Sumber

- Slide dan catatan RKPL: introduction, elicitation 1/2, analysis/modeling, VORD, validation, SRS standards, requirement management, RE tools.
- Wiegers dan Beatty, *Software Requirements*, 3rd edition.
- ISO/IEC/IEEE 29148:2018.
- Volere requirements template, Robertson dan Robertson.
- IEEE 830-1998 dan IEEE 1362.
