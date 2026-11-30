# Catatan Analisis dan Desain Perangkat Lunak

Catatan ini menghubungkan kebutuhan bisnis sampai dokumen spesifikasi yang bisa dipakai developer, QA, dan stakeholder. Fokusnya bukan menggambar diagram sebanyak mungkin, tetapi menjaga rantai keputusan: mengapa sistem dibangun, perilaku apa yang harus ada, siapa yang memakainya, bagaimana alurnya, dan bagaimana perilaku itu diuji.

Dokumen pendamping:

- `quickref.typ`: checklist dan pola kerja untuk analisis dan desain.
- `cheatsheet.typ`: ringkasan B&W untuk persiapan ujian.

## 1. Rantai requirement sampai desain

Urutan yang sehat:

```text
Business goal
  -> BRD: masalah, tujuan, scope, constraint
  -> FR: perilaku dan kemampuan sistem
  -> NFR: kualitas yang harus dipenuhi
  -> Use case: siapa melakukan apa
  -> Activity diagram: alur kerja dan keputusan
  -> Sequence diagram: objek dan pesan
  -> SRS: spesifikasi yang bisa diverifikasi
```

Setiap panah bisa kehilangan informasi. Kebutuhan sederhana yang diterjemahkan lewat banyak orang bisa berubah menjadi gambar yang berbeda. Karena itu, requirement harus ditulis, direview, dan diuji keterlacakannya.

**Pertanyaan penguji rantai:** jika tujuan bisnis berubah, requirement mana yang ikut berubah? Jika satu requirement berubah, diagram dan test case mana yang harus diperbarui?

## 2. BRD: mengapa proyek ini ada

**Business Requirement Document** menjelaskan masalah bisnis dan hasil yang diinginkan, bukan detail teknis. BRD yang baik menjawab:

- **Latar belakang:** masalah apa yang terjadi sekarang?
- **Tujuan:** hasil bisnis apa yang ingin dicapai?
- **Scope:** apa yang termasuk dan tidak termasuk?
- **Business requirement:** kemampuan bisnis tingkat tinggi yang dibutuhkan.
- **Constraint:** batas anggaran, waktu, regulasi, teknologi, atau organisasi.
- **Stakeholder:** siapa yang terkena dampak dan siapa yang menyetujui?
- **Success metric:** bagaimana keberhasilan diukur?

Contoh klinik: masalahnya pendaftaran manual, jadwal bentrok, rekam medis tersebar, dan penagihan lambat. Tujuannya bukan “membuat aplikasi”, tetapi mengurangi waktu pendaftaran, mengurangi duplikasi data, dan mempercepat akses rekam medis. Aplikasi hanyalah cara mencapai tujuan itu.

**Kesalahan umum:** menulis solusi di BRD, misalnya “harus memakai React dan PostgreSQL”, padahal itu keputusan desain. BRD boleh menyebut constraint teknologi jika benar-benar mengikat, tetapi tidak mendikte arsitektur tanpa alasan bisnis.

## 3. Functional requirement

**Functional requirement (FR)** menjelaskan perilaku, fungsi, dan kemampuan sistem. FR diturunkan dari business requirement.

Pola penulisan:

> Sistem **harus** `<melakukan sesuatu>` ketika `<kondisi>`, sehingga `<hasil>`.

Contoh:

- BR: mengurangi kesalahan transaksi.
- FR: sistem harus menghitung total transaksi dan menolak pembayaran jika total tidak sesuai.
- BR: meningkatkan keterlibatan pengguna.
- FR: sistem harus memberi poin setelah transaksi berhasil.

FR yang baik bersifat **testable**. “Sistem harus user-friendly” bukan FR, karena tidak bisa diuji. “Sistem harus menampilkan error dalam 1 detik setelah input tidak valid” adalah FR atau NFR yang lebih terukur, tergantung fokusnya.

**Turunan FR dari BRD:** ambil satu business requirement, tanyakan “perilaku apa yang harus dilakukan sistem agar tujuan itu tercapai?”, lalu pecah menjadi fungsi yang bisa diuji.

## 4. Non-functional requirement

**NFR** menjelaskan seberapa baik sistem bekerja. NFR sering dianggap “jelas”, padahal justru paling sering hilang. Contoh kategori:

| Kategori | Pertanyaan | Contoh terukur |
| --- | --- | --- |
| Performance | Berapa cepat respons? | p95 < 2 detik untuk 5.000 pengguna |
| Availability | Berapa lama layanan harus hidup? | 99,9% per bulan |
| Security | Siapa boleh mengakses apa? | Hanya pemilik order yang bisa melihat detail |
| Usability | Apakah pengguna bisa menyelesaikan tugas? | 90% pengguna menyelesaikan checkout tanpa bantuan |
| Reliability | Apa yang terjadi saat komponen gagal? | Tidak ada kehilangan order saat database failover |
| Maintainability | Berapa biaya perubahan? | Perubahan aturan pajak di satu modul |
| Portability | Di lingkungan apa harus jalan? | Browser modern, Android 10+, PostgreSQL 15 |

NFR harus punya **ukuran, kondisi, dan cara verifikasi**. “Aman” bukan NFR. “Data pribadi dienkripsi saat transit dengan TLS 1.2+” lebih bisa diuji.

## 5. Use case diagram

Use case diagram menjawab **siapa bisa melakukan apa** dari sudut pandang pengguna. Diagram ini bukan rancangan internal dan bukan urutan langkah.

Elemen:

- **Actor:** pengguna atau sistem lain yang berinteraksi. Aktor bisa manusia atau sistem eksternal.
- **System boundary:** batas sistem yang dibahas.
- **Use case:** tujuan yang bernilai bagi aktor, biasanya kata kerja + objek.
- **Association:** garis antara aktor dan use case.
- **Include:** use case dasar selalu membutuhkan use case lain. Arah panah dari base ke included.
- **Extend:** use case tambahan hanya berjalan pada kondisi tertentu. Arah panah dari extending ke base.
- **Generalization:** hubungan pewarisan antar aktor atau use case.

Contoh:

```text
Customer -> (Melihat detail order)
Customer -> (Membatalkan order)
(Membatalkan order) -. include .-> (Memeriksa status order)
(Membatalkan order) <-. extend .- (Mengajukan refund)
```

**Jebakan:**
- Menjadikan setiap fungsi internal sebagai use case.
- Memakai include untuk langkah opsional; yang opsional adalah extend.
- Menulis “login” sebagai use case utama padahal login hanya syarat.
- Menggambar alur if/else di use case diagram; alur detail ada di activity atau sequence.
- Actor bukan hanya manusia; payment gateway dan sistem logistik juga aktor.

## 6. Skenario use case

Satu use case perlu skenario agar bisa diuji:

- **Nama dan tujuan.**
- **Aktor utama dan aktor pendukung.**
- **Precondition:** kondisi sebelum use case dimulai.
- **Main flow:** langkah normal.
- **Alternative flow:** variasi yang sah, misalnya pembayaran gagal lalu mencoba metode lain.
- **Exception flow:** kondisi error yang menghentikan alur.
- **Postcondition:** keadaan setelah use case selesai.
- **Business rule:** aturan yang membatasi, misalnya satu order hanya boleh dibatalkan sebelum dikirim.

Gunakan format bernomor agar test case bisa merujuk langkah tertentu.

## 7. Activity diagram

Activity diagram memodelkan **alur kerja**, urutan aktivitas, keputusan, dan proses paralel.

Simbol penting:

- **Start node:** lingkaran hitam.
- **End node:** lingkaran hitam dengan cincin.
- **Action:** persegi panjang bersudut membulat.
- **Decision:** belah ketupat dengan satu input dan beberapa output.
- **Merge:** belah ketupat dengan beberapa input dan satu output.
- **Fork:** garis tebal untuk memecah alur paralel.
- **Join:** garis tebal untuk menyatukan alur paralel.
- **Swimlane:** kolom atau baris per aktor/unit yang bertanggung jawab.

Kapan dipakai: proses bisnis, alur persetujuan, alur order, alur pendaftaran, atau proses yang punya percabangan dan paralelisme.

**Jebakan:**
- Menukar decision dan merge.
- Memakai fork/join untuk pilihan, bukan paralel.
- Swimlane tidak jelas siapa pemilik aksi.
- Alur tidak punya end node.
- Menulis aksi terlalu teknis, misalnya “INSERT INTO orders”, padahal levelnya proses bisnis.

## 8. Sequence diagram

Sequence diagram menunjukkan interaksi objek dalam urutan waktu. Sumbu vertikal adalah waktu, sumbu horizontal adalah objek.

Elemen:

- **Actor/Object:** `namaObjek:Kelas` atau `:Kelas`.
- **Lifeline:** garis putus-putus dari objek.
- **Activation:** kotak tipis yang menunjukkan periode objek aktif.
- **Synchronous message:** panah solid dengan kepala penuh; pengirim menunggu.
- **Asynchronous message:** panah solid dengan kepala terbuka; pengirim tidak menunggu.
- **Return message:** panah putus-putus kembali ke pemanggil.
- **Frame:** `alt`, `opt`, `loop`, `par` untuk percabangan, opsional, pengulangan, dan paralel.

Contoh alur pembayaran:

```text
Customer -> UI: klik bayar
UI -> PaymentService: createPayment(orderId)
PaymentService -> Gateway: charge(token, amount)
Gateway --> PaymentService: accepted
PaymentService --> UI: paymentAccepted
UI --> Customer: tampilkan status
```

**Jebakan:**
- Menggambar waktu sebagai durasi, padahal urutan vertikal lebih penting.
- Lupa return message.
- Memakai synchronous untuk proses yang seharusnya asinkron.
- Menampilkan terlalu banyak objek internal sampai diagram tidak terbaca.
- Menulis method yang tidak ada di desain kelas.

## 9. SRS: spesifikasi yang bisa diverifikasi

SRS adalah dokumen acuan bersama. Developer memakainya untuk membangun, QA untuk membuat test case, dan manajemen untuk menyetujui scope.

**Standar:**

- **IEEE 830-1998:** standar lama, document-centric, cocok untuk waterfall. Ditarik pada 2011.
- **ISO/IEC/IEEE 29148:2018:** standar saat ini, mencakup stakeholder, system, dan software requirements. Menekankan sintaks `shall`, `should`, `may`.

**Struktur umum ISO/IEC/IEEE 29148:2018:**

1. **Introduction:** purpose, scope, audience, references, definitions, document overview.
2. **Overall description:** perspective, functions, user characteristics, constraints/assumptions/dependencies, operational environment.
3. **Functional requirements:** per fitur, berisi description, inputs, processing, outputs, use case terkait, constraint, priority, traceability.
4. **Non-functional requirements:** performance, safety/security, reliability/availability, usability, maintainability, portability, kualitas lain.
5. **External interface requirements:** user, hardware, software, communication.
6. **Appendices:** data dictionary, index, supporting information.

**Kata kunci:**
- **Shall:** kewajiban.
- **Should:** rekomendasi, bukan wajib.
- **May:** opsional.

**Kualitas requirement:** unambiguous, complete, consistent, verifiable, traceable, feasible, necessary, prioritized.

**Traceability:** hubungkan business goal -> FR -> use case -> desain -> test case. Tanpa traceability, perubahan sulit dinilai dampaknya.

## 10. Security dalam requirement

Keamanan bukan tambahan di akhir. Mulai dari aset, aktor, izin, dan ancaman.

Contoh sistem order:

| Aset | Risiko | Kontrol |
| --- | --- | --- |
| Data pribadi pelanggan | Kebocoran, penipuan | Enkripsi, masking, akses berbasis peran |
| Detail order | IDOR, perubahan status liar | Ownership check, RBAC, validasi transisi status |
| Kredensial/sesi | Account takeover | Hash password, rotasi token, HTTPS |
| Riwayat transaksi | Manipulasi data bisnis | Audit log, immutable record |

**IDOR (Insecure Direct Object Reference):** pengguna mengganti `order_id` di URL untuk melihat order orang lain. Mitigasi: cek kepemilikan di server, jangan hanya percaya ID dari client.

**Pola kontrol:** centralized authorization layer di API gateway atau service layer, RBAC + ownership check, audit log, test case negatif.

Contoh security test case:

> `TC-SEC-01`: login sebagai Customer A, kirim `GET /orders/1002` milik Customer B. Harapan: 403/404, data tidak tampil, percobaan tercatat di log.

## 11. AI dalam analisis dan desain

AI bisa mempercepat drafting BRD, use case, activity, sequence, dan test case. Batasnya:

- AI membantu menghasilkan variasi, bukan menjadi sumber kebenaran requirement.
- Setiap requirement tetap harus diverifikasi ke stakeholder dan dokumen bisnis.
- Jangan memasukkan data pelanggan atau rahasia ke prompt tanpa kebijakan.
- Hasil AI harus dicek untuk ambiguity, requirement palsu, dan traceability.
- Dokumentasikan prompt dan perubahan jika dipakai dalam tugas.

Pola kerja: AI membuat draft -> analis mengoreksi -> stakeholder memvalidasi -> QA membuat test case -> traceability diperbarui.

## 12. Latihan

1. Sebuah klinik ingin mengurangi waktu pendaftaran. Tulis satu business requirement dan dua functional requirement.
2. Ubah “sistem harus aman” menjadi NFR yang bisa diuji.
3. Kapan memakai include dan kapan extend?
4. Apa beda decision dan merge pada activity diagram?
5. Apa beda synchronous dan asynchronous message pada sequence diagram?
6. Sebutkan tiga perbedaan IEEE 830 dan ISO/IEC/IEEE 29148.
7. Mengapa `shall`, `should`, dan `may` penting?
8. Rancang satu security test case untuk IDOR.
9. Apa yang harus diperiksa jika satu FR berubah?
10. Mengapa use case diagram tidak boleh memuat alur if/else?

### Kunci jawaban

1. BR: mempersingkat waktu pendaftaran pasien. FR: sistem membuat nomor antrean otomatis; sistem mengirim notifikasi jadwal.
2. “Data pribadi dienkripsi saat transit dengan TLS 1.2+ dan saat disimpan dengan AES-256; akses hanya untuk peran berwenang.”
3. Include untuk perilaku wajib yang selalu dipanggil; extend untuk perilaku opsional/kondisional.
4. Decision memecah satu alur menjadi beberapa; merge menyatukan beberapa alur menjadi satu.
5. Synchronous menunggu respons; asynchronous tidak menunggu.
6. IEEE 830 lama dan document-centric; 29148 mencakup lifecycle dan stakeholder/system/software; 29148 menekankan sintaks shall/should/may dan traceability.
7. Membedakan kewajiban, rekomendasi, dan opsional agar requirement tidak ambigu.
8. Login sebagai A, akses order B, harapan 403/404 dan log.
9. FR terkait, use case, activity/sequence, SRS, test case, dan traceability.
10. Use case menunjukkan tujuan pengguna; alur keputusan ada di activity/sequence agar diagram tetap sederhana.

## 13. Sumber

- Deck `adpl-p1.pdf`, `adpl-p2.pdf`, `adpl-p5-activity_diagram.pdf`, `adpl-p7-sequence_diagram.pdf`, `adpl-ucd-example.pdf`.
- Deck SRS `p10-srs/slide.local.pdf`.
- Artefak `p03-brd-fr-ucd/BRD.md`, `FR.md`, `p12-security/MY-QUESTIONS.md`.
- ISO/IEC/IEEE 29148:2018, *Systems and software engineering: Life cycle processes, Requirements engineering*.
- IEEE 830-1998, *Recommended Practice for Software Requirements Specifications*.
- Wiegers dan Beatty, *Software Requirements*, 3rd edition.
