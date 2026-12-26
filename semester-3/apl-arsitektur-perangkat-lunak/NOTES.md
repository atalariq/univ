# Catatan Arsitektur Perangkat Lunak

Catatan ini menjelaskan cara membaca, memilih, dan mempertahankan keputusan arsitektur. Fokusnya bukan menghafal nama pola, tetapi bisa menjawab: komponen apa yang ada, siapa memiliki data, apa yang terjadi saat gagal, dan biaya apa yang diterima. Dokumen pendamping:

- `quickref.typ`: tabel keputusan dan checklist untuk dipindai saat bekerja.
- `cheatsheet.typ`: ringkasan dua halaman untuk hafalan akademik.

Jembatan hafalan: **kotak = tanggung jawab; panah = cara berkomunikasi; silinder = siapa yang punya data.** Saat menggambar, lingkari unit yang bisa dirilis sendiri. Coret satu panah dan jelaskan apa yang terjadi pada pengguna.

## 1. Arsitektur, desain, dan quality attributes

**Arsitektur** menentukan struktur sistem dan keputusan yang punya dampak luas: pembagian komponen, cara berkomunikasi, kepemilikan data, dan model deployment. **Desain** lebih taktis: algoritma, struktur class, format data di dalam satu komponen, dan detail antarmuka. Batasnya tidak selalu tajam, tetapi cara mengujinya sederhana: jika keputusan itu mengubah cara tim bekerja, cara sistem gagal, atau cara sistem di-deploy, kemungkinan besar itu keputusan arsitektur.

**Functional requirement** menyatakan kemampuan, misalnya “pembeli dapat memilih kursi.” **Quality attribute** menyatakan bagaimana kemampuan itu harus bekerja, misalnya “p95 reservasi di bawah 500 ms saat 10.000 pengguna bersamaan.” Quality attribute yang baik bisa diuji: ada stimulus, keadaan sistem, respons, dan ukuran.

Contoh quality attribute:

| Attribute | Pertanyaan yang diuji | Contoh target |
| --- | --- | --- |
| Availability | Berapa lama layanan harus bisa diakses? | 99,9% per bulan |
| Performance | Berapa cepat respons pada beban tertentu? | p95 < 500 ms |
| Scalability | Apakah kapasitas naik tanpa mengubah desain? | 2x traffic dengan menambah replika |
| Security | Siapa boleh mengakses apa? | Hanya pemilik tiket yang bisa melihat detail |
| Modifiability | Berapa biaya perubahan satu aturan? | Aturan refund berubah di satu modul |
| Deployability | Bisakah satu komponen dirilis sendiri? | Satu service tanpa menghentikan checkout |

**Domain partitioning** mengelompokkan kode menurut urusan bisnis seperti pembayaran atau pengiriman. **Technical partitioning** mengelompokkan menurut fungsi teknis seperti UI, logika, dan akses data. Keduanya bisa hadir bersama: bagi sistem per domain, lalu buat layer di dalam tiap domain.

## 2. Gaya arsitektur

### 2.1 Layered architecture

Layered architecture membagi sistem menjadi lapisan yang punya tanggung jawab berbeda. Bentuk standar: **presentation, business, persistence, dan database**.

Lima prinsip akses:

1. **Layer isolation:** lapisan bergantung pada interface, bukan implementasi lapisan lain.
2. **Neighbour communication:** komunikasi hanya melalui lapisan tetangga langsung.
3. **Downward dependency:** lapisan atas bergantung pada lapisan bawah, bukan sebaliknya.
4. **Upward notification:** lapisan bawah memberi kabar ke atas lewat interface, callback, atau event.
5. **Sidecar spanning:** lapisan samping untuk logging, monitoring, atau layanan eksternal.

**Closed layer** mewajibkan komunikasi melewati setiap lapisan. **Open layer** membolehkan lompatan dan melemahkan isolasi. PCBMER memecah business layer menjadi Controller, Bean, Mediator, Entity, dan Resource.

Bayangkan gedung bertingkat: lift hanya berhenti di lantai tetangga, dan lantai bawah tidak boleh mengubah denah lantai atas. Kalau presentation memanggil database langsung, aturan lift dilanggar. Build biasanya tidak gagal, jadi disiplin dan review yang menegakkan aturan.

**Kekuatan:** implementasi satu lapisan bisa diganti tanpa menyentuh lapisan lain selama interface tetap; perubahan interface paling banyak merembet ke satu lapisan; lapisan bisa di-deploy terpisah.

**Biaya:** latensi karena satu request melewati beberapa lapisan; boilerplate DTO dan mapper; disiplin yang tidak otomatis; mudah kembali menjadi *big ball of mud* jika aturan dilanggar.

### 2.2 Pipeline, microkernel, dan pola klasik

- **Pipeline:** data mengalir melewati filter berurutan. Setiap filter bisa diganti sendiri, tetapi kurang cocok untuk interaksi bercabang.
- **Microkernel:** inti kecil ditambah plugin. Variasi fitur tanpa mengubah inti, tetapi kontrak plugin harus stabil sejak awal.
- **Client-server:** data terpusat di server; client mengirim request. Server menjadi titik konsentrasi beban dan kegagalan.
- **Broker:** client memakai broker untuk menemukan server. Client tidak perlu tahu lokasi server, tetapi broker menjadi komponen kritis.
- **MVC:** memisahkan model, view, dan controller. Tampilan bisa diganti tanpa menyentuh model, tetapi controller cenderung membengkak.

Pola bukan resep. Kalau tidak ada konsekuensi yang bisa disebut, pola itu hanya menambah komponen.

### 2.3 Service-based architecture

Sistem dipartisi menjadi **domain service** yang cukup besar, masing-masing menangani satu proses bisnis. UI berkomunikasi melalui **service API**. Satu database bersama lazim, meskipun ada varian dengan database terpisah.

Empat elemen: UI, domain service, service API, dan database. Handout menyebut sistem service-based biasanya punya enam sampai dua belas domain service; angka itu titik awal desain, bukan batas keras.

Dua prinsip:

- **Independent Service Principle:** service sebaiknya independen, tanpa dependensi pada service lain.
- **API Abstraction Principle:** service menyediakan API yang menyembunyikan detail implementasi.

Ekstensi: pisahkan database, pisahkan UI, atau tambahkan API layer. API layer bisa menjadi titik masuk, routing, dan load balancing. Kalau database dipakai bersama, kepemilikan per kelompok tabel mengurangi dampak perubahan. Kalau semua service boleh menulis semua tabel, batasnya mudah bocor.

**Kapan dipakai:** sistem menengah, domain cukup jelas, dan tim perlu deploy per domain tanpa harus mengelola data terdistribusi sepenuhnya.

**Biaya:** database bersama bisa menjadi bottleneck dan titik kopling; UI yang memanggil banyak service menjadi rumit; perubahan skema bisa mengikat beberapa service.

### 2.4 Monolith dan modular monolith

**Monolith** adalah satu unit deploy dan satu basis kode. Ini bukan otomatis desain buruk. Monolith memberi transaksi lokal sederhana, satu pipeline, debugging mudah, dan biaya operasional rendah. Masalahnya muncul ketika batas domain kabur: perubahan kecil memicu efek samping, onboarding lambat, dan semua tim harus rilis bersama.

**Modular monolith** tetap satu unit deploy, tetapi modul punya interface yang jelas dan kepemilikan logika atau data. Batasnya ditegakkan lewat aturan kode, tes, atau tool analisis dependensi. Ini cocok ketika domain masih berubah dan tim belum perlu deploy mandiri.

Tanda modular monolith yang sehat:

- Modul hanya mengakses API publik modul lain.
- Setiap modul memiliki data dan aturan bisnisnya.
- Tidak ada siklus dependensi.
- Perubahan satu modul tidak memaksa perubahan modul lain.
- Ada tes atau tool yang gagal ketika batas dilanggar.

### 2.5 Microservices

Microservices adalah kumpulan service kecil yang dikembangkan dan di-deploy secara independen, berkomunikasi lewat kontrak, dan idealnya mengelola data sendiri. Service yang baik **kohesif** menurut kemampuan bisnis, bukan menurut tabel database.

**Bounded context** menentukan batas tempat model dan istilah domain punya arti konsisten. Istilah “tiket” di checkout bisa berarti reservasi sementara; di akses gedung berarti kredensial masuk. Satu bounded context belum tentu satu service.

**Entity service anti-pattern:** satu service per entity atau per tabel, sehingga satu operasi bisnis harus memanggil banyak service CRUD. Ini menghasilkan chatty communication dan transaksi terdistribusi yang tidak perlu.

**Synchronous chain:** service A memanggil B, B memanggil C, C memanggil D. Latensi bertambah dan peluang kegagalan parsial meningkat. Gunakan asynchronous communication atau batasi rantai kritis.

**API gateway** menangani pintu masuk, autentikasi, routing, dan kadang rate limiting. Kontrak perlu kompatibel terhadap perubahan: tambahkan field opsional sebelum mewajibkannya, dan pertahankan versi lama selama consumer masih memakainya.

**Choreography vs orchestration:** choreography memakai reaksi antar service terhadap event; orchestration memberi satu komponen tanggung jawab alur. Choreography lebih longgar tetapi alur sulit dibaca; orchestration lebih mudah dilacak tetapi menambah kopling ke orchestrator.

**Kapan microservices masuk akal:** ada alasan konkret untuk deploy, scaling, atau ownership mandiri; tim mampu menanggung observability, on-call, dan transaksi lintas service. **Kapan ditolak:** masalahnya hanya satu pipeline lambat, batas domain belum stabil, atau tim belum punya platform operasional.

### 2.6 Perbandingan

| Gaya | Unit rilis dan komunikasi | Pilih ketika | Biaya utama |
| --- | --- | --- | --- |
| Monolith | Satu unit deploy; panggilan lokal | Tim kecil, domain belum stabil, transaksi lokal penting | Semua bagian ikut rilis; batas mudah kabur |
| Modular monolith | Satu unit deploy; modul lewat interface | Perlu batas tegas tetapi belum perlu deploy mandiri | Batas harus ditegakkan lewat tooling dan disiplin |
| Service-based | Domain service kasar; UI lewat API; database sering bersama | Domain perlu deploy terpisah, data masih bisa dikelola bersama | Skema bersama dan UI yang memanggil banyak service |
| Microservices | Service kecil, deploy mandiri, data sendiri | Ada alasan rilis/scaling/ownership yang jelas | Jaringan, kontrak, observability, transaksi, on-call |

## 3. Batas domain, data, dan kontrak

Memilih batas bukan memilih nama folder. Mulai dari kemampuan bisnis dan data yang harus berubah bersama. Jika dua aturan selalu berubah bersamaan, mungkin mereka satu modul. Jika satu aturan berubah setiap Sprint dan yang lain stabil, pisahkan.

**Kepemilikan data:** satu modul atau service menjadi sumber kebenaran untuk sekelompok data. Modul lain memakai API atau event, bukan membaca tabel langsung. Ini mengurangi kopling dan memungkinkan perubahan skema tanpa menghentikan semua konsumen.

**Kontrak:** API adalah janji. Perubahan yang kompatibel biasanya menambah field opsional atau endpoint baru. Perubahan yang merusak termasuk menghapus field, mengubah tipe, atau mengubah arti status. Uji kontrak dengan consumer nyata, bukan hanya unit test.

**Konsistensi:** transaksi lokal menjaga invariant di satu database. Lintas service, gunakan pola seperti saga atau outbox. Jangan menahan transaksi database terbuka selama menunggu provider pembayaran.

## 4. Event-driven architecture

**Event** menyatakan sesuatu yang terjadi, misalnya `SeatReserved`. **Command** meminta sesuatu dilakukan, misalnya `ReserveSeat`. Pada komunikasi asinkron, pengirim tidak perlu memblokir alur sampai receiver selesai. Respons cepat tidak berarti pekerjaan sudah selesai: API dapat menerima permintaan dan memberi status `pending`.

```text
Broker:   PaymentAccepted → channel → Notifikasi
                                     → Analitik

Mediator: PaymentRequested → mediator → VerifyPayment
                                 ↑           │ hasil
                                 └───────────┘
                                             ├─ sukses → FulfillOrder
                                             └─ gagal  → ReleaseReservation
```

**Broker topology:** event disiarkan, handler bereaksi sendiri. Broker tidak mengatur urutan proses bisnis dan tidak menyimpan state proses. Cocok untuk banyak reaksi independen. **Mediator topology:** mediator mengoordinasikan langkah, dapat menyimpan state, memilih langkah berikutnya, dan menangani pemulihan. Cocok untuk alur bercabang atau proses panjang.

| Kebutuhan | Pilihan |
| --- | --- |
| Beberapa worker membagi pekerjaan | Queue dengan competing consumers |
| Semua consumer melihat event yang sama | Pub/sub atau stream dengan posisi per consumer group |
| Perlu membaca riwayat | Stream dengan retensi yang sesuai |
| Pesan bisa terkirim lebih dari sekali | Consumer idempoten atau deduplikasi |
| Publish gagal setelah commit | Transactional outbox |
| Urutan penting | Partisi berdasarkan entity dan tolak versi lama |

**Idempotensi:** mengulang operasi yang sama tidak mengubah efek akhir. Ini penting karena broker sering memberi *at-least-once delivery*. Simpan identitas operasi dan efeknya secara konsisten; untuk sistem luar, gunakan idempotency key jika tersedia.

**Transactional outbox:** tulis perubahan bisnis dan catatan event dalam satu transaksi lokal. Publisher membaca outbox dan mengirim event. Publisher bisa mengirim ulang, jadi consumer tetap harus aman terhadap duplikat.

**Poison message:** pesan yang membuat receiver gagal terus. Strategi: retry terbatas, dead-letter queue, atau pesan khusus untuk menghentikan konsumsi. **Poison pill** adalah pesan yang sengaja dikirim untuk meminta receiver berhenti menunggu pesan.

## 5. Distributed Systems I: keandalan dan scaling

Panggilan jaringan bisa gagal ketika penerima belum mulai, sedang memproses, atau sudah selesai tetapi respons hilang. Pemanggil tidak selalu bisa membedakan kondisi itu.

**Delapan fallacy:**

1. Jaringan selalu andal.
2. Latensi nol.
3. Bandwidth tak terbatas.
4. Jaringan aman.
5. Topologi tidak berubah.
6. Hanya ada satu administrator.
7. Biaya transport nol.
8. Jaringan homogen.

**Timeouts dan retries.** Setiap panggilan remote sebaiknya punya deadline dan timeout. Retry hanya untuk kegagalan sementara, dengan jumlah terbatas, backoff, dan jitter. Hindari retry di semua lapisan. Rantai lima lapis dengan tiga percobaan di tiap lapis dapat menghasilkan `3^5 = 243` percobaan ke dependency terakhir. Retry pada operasi yang punya efek samping hanya aman jika operasi idempoten.

**Reliability vs availability.** Reliability berarti sistem bekerja sesuai harapan dari waktu ke waktu. Availability berarti layanan bisa diakses saat diminta. Fault tolerance berarti layanan tetap berjalan ketika sebagian komponen gagal. Redundansi membantu hanya jika salinan tidak gagal karena penyebab yang sama.

**Scaling.** Vertical scaling memperbesar satu mesin; horizontal scaling menambah mesin dan membagi beban. Load balancer mengarahkan request ke instance sehat. Instance aplikasi yang tidak menyimpan sesi lokal lebih mudah diganti. Auto-scaling menyesuaikan jumlah instance berdasarkan kebijakan dan batas min/max; pilih metrik yang benar, misalnya CPU untuk komputasi atau usia antrean untuk worker.

## 6. Distributed Systems II: replikasi, partisi, dan transaksi

Bayangkan perpustakaan: **replikasi** menyalin katalog yang sama ke beberapa cabang; **partisi** membagi katalog, misalnya A-M dan N-Z. Replikasi menyinkronkan salinan; partisi mengarahkan query ke bagian yang tepat.

| Keputusan | Trade-off |
| --- | --- |
| Leader-follower sinkron | Leader menunggu replika sebelum mengakui penulisan; lebih aman terhadap kehilangan data, tetapi latensi dan ketersediaan menurun saat replika bermasalah |
| Leader-follower asinkron | Penulisan lebih cepat; follower bisa tertinggal dan kehilangan tulisan terakhir saat failover |
| Multi-leader | Beberapa lokasi menerima tulisan; perlu strategi konflik dan konvergensi |
| Leaderless + quorum | Client berinteraksi dengan beberapa replika; `w + r > n` memberi irisan, tetapi tetap perlu aturan versi dan konflik |
| Partisi rentang | Query rentang mudah; key berurutan bisa menumpuk di satu ujung |
| Partisi hash | Penyebaran lebih merata; query rentang bisa menyentuh banyak partisi |

Routing partisi bisa ditangani node penerima, lapisan routing, atau client yang sadar topologi. Rebalancing memindahkan kepemilikan data saat node ditambah atau beban timpang.

**ACID:**

- **Atomicity:** semua langkah transaksi berlaku atau tidak ada.
- **Consistency:** transaksi menjaga aturan data.
- **Isolation:** transaksi bersamaan tidak menghasilkan anomali yang melanggar syarat.
- **Durability:** hasil commit bertahan sesuai jaminan penyimpanan.

*Read Committed* dapat melihat nilai berbeda pada dua query dalam satu transaksi. *Serializable* memberi hasil setara urutan serial dan bisa meminta transaksi diulang. Untuk penjualan satu kursi, conditional update atau constraint unik bisa cukup, tergantung model data.

## 7. Distributed Systems III: urutan, kesepakatan, dan pemulihan

| Konsep | Pertanyaan |
| --- | --- |
| Eventual consistency | Jika penulisan berhenti, apakah salinan akhirnya setuju? Kapan? |
| Read-your-writes | Setelah saya menyimpan, apakah saya langsung melihatnya? |
| Monotonic reads | Setelah melihat versi baru, bisakah saya kembali melihat versi lama? |
| Causal ordering | Bisakah jawaban muncul sebelum pertanyaan yang memicunya? |
| Linearisability | Jika satu operasi selesai sebelum yang lain mulai, apakah urutannya menghormati waktu nyata? |
| Serializability | Apakah transaksi bersamaan setara dengan suatu urutan serial? |

**Consensus** memilih satu nilai yang disepakati. Empat properti di handout:

- **Uniform agreement:** semua node sepakat pada keputusan.
- **Integrity:** node hanya memilih sekali.
- **Validity:** nilai yang dipilih berasal dari usulan node.
- **Termination:** node yang tidak crash akhirnya memutuskan.

Contoh pemakaian: pemilihan leader dan replikasi log. Raft memakai mayoritas; kelompok tanpa mayoritas tidak bisa terus commit sendiri. **Byzantine fault** berarti node bisa memberi respons salah atau rusak, bukan hanya berhenti.

**Two-phase commit:** coordinator meminta peserta bersiap (*prepare*), lalu mengirim keputusan commit atau abort. Peserta yang sudah siap bisa tertahan jika coordinator gagal. **Saga** merangkai transaksi lokal dan kompensasi bisnis; kompensasi refund memperbaiki dampak, tetapi tidak menghapus fakta bahwa pendebitan sempat terjadi.

**CAP:** saat partisi jaringan, sistem tidak bisa sekaligus menjamin konsistensi kuat dan respons berhasil untuk semua request yang mencapai node non-gagal. Pada tiket, menolak reservasi ketika otoritas stok tidak bisa dihubungi menjaga invariant; katalog masih bisa menampilkan data basi jika kontraknya mengizinkan.

## 8. Decomposition dan deployment

**Strangler Fig Pattern:** pindahkan satu alur ke komponen baru sambil sistem lama tetap melayani alur lain. Rute lama bisa dipakai untuk rollback hanya jika masih bisa membaca data yang sudah berubah.

**Atomic decomposition:** ganti fungsi satu service penuh pada satu waktu. **Stepwise decomposition:** pindahkan fungsi aplikasi satu service pada satu waktu. **Macroservice** bisa dipisah, tetapi mencakup lebih dari satu domain atau masih berbagi database. **Nanoservice** terlalu kecil untuk deploy mandiri karena terus bergantung pada service lain.

Langkah dekomposisi:

1. Ukur masalah: pipeline, coupling, beban, atau frekuensi perubahan.
2. Petakan bounded context dan dependensi.
3. Pilih alur bernilai tinggi dan risiko terkendali.
4. Pisahkan kode, kontrak, dan kepemilikan data.
5. Alihkan traffic bertahap; siapkan rollback.
6. Ukur apakah deploy, latensi, atau frekuensi insiden membaik.

**Strategi deployment:**

- Recreate: hentikan versi lama, jalankan versi baru.
- Rolling: ganti instance bertahap.
- Blue-green: dua lingkungan, pindahkan traffic.
- Canary: sebagian kecil pengguna mencoba versi baru.
- Shadow: salin traffic untuk observasi tanpa menjadikan respons baru sebagai jawaban pengguna.
- A/B: bandingkan dua varian untuk tujuan eksperimen.

Jangan menggandakan efek tulis saat menjalankan shadow traffic.

## 9. Membaca arsitektur dari bukti

Saat menilai arsitektur produk nyata, pisahkan klaim dari bukti. “Ada API, Kafka, dan Kubernetes” belum menjawab apakah service bisa dirilis sendiri.

Rubrik:

- **Unit deploy:** apa yang benar-benar dirilis bersama?
- **Kepemilikan data:** siapa sumber kebenaran tiap kelompok data?
- **Alur request:** dari UI sampai penyimpanan, termasuk panggilan sinkron dan asinkron.
- **Alur gagal:** apa yang terjadi jika satu komponen mati atau lambat?
- **Kontrak:** bagaimana perubahan API dijaga kompatibel?
- **Trade-off:** apa yang dikorbankan, bukan hanya kelebihannya.
- **Bukti:** angka, dokumentasi, atau perilaku yang bisa diverifikasi.

Contoh: WordPress memakai hooks untuk ekstensi. Itu belum otomatis berarti broker atau stream. Untuk menyimpulkan event-driven architecture, perlu bukti jalur pesan, batas proses, dan cara consumer bereaksi. KAI dan Halodoc mengklaim microservices; pertanyaan lanjutannya adalah service mana yang punya data sendiri dan bisa rilis terpisah. Traveloka memakai microservices dan event-driven, tetapi rancangan pemesanan hotel yang dipresentasikan justru monolith tiga lapis; bedakan produk nyata dan rancangan studi.

## 10. Kasus industri

- **GitHub, 2018.** Maintenance memutus koneksi antara network hub dan data center selama 43 detik. Failover otomatis memindahkan primary MySQL ke region lain. Kedua situs punya tulisan yang tidak ada di situs lain. Tim memilih fail-forward untuk menjaga data; layanan terganggu 24 jam 11 menit. Pelajaran: failover yang benar secara infrastruktur belum tentu cocok bagi aplikasi.
- **Shopify.** Basis kode Rails dipakai lebih dari seribu developer. Perubahan kecil bisa memicu kegagalan tes yang tidak berhubungan. Shopify memilih modular monolith: kode dikelompokkan menurut konsep bisnis, tiap komponen punya API publik dan kepemilikan data, lalu tool internal mendeteksi pelanggaran batas. Ini contoh modular monolith yang batasnya diuji, bukan hanya dijanjikan.
- **Stripe.** `Charges` dan `Tokens` cukup untuk kartu, lalu ACH dan Bitcoin menambah status pending dan webhook. `Sources` mencoba menyatukan semuanya tetapi mempersulit integrasi. `PaymentIntents` dan `PaymentMethods` dirancang dari kebutuhan nyata; migrasinya butuh sekitar dua tahun tanpa memutus integrasi lama. Pelajaran: API sederhana menyembunyikan keputusan tentang status, waktu, dan kompatibilitas.
- **Amazon.** Rantai lima lapis dengan tiga percobaan di setiap lapis dapat menaikkan beban ke dependency terakhir hingga 243 kali. Timeout, retry terbatas, backoff, jitter, dan idempotensi adalah satu paket.
- **Microsoft.** Sprint tiga minggu, rencana tiga Sprint, musim enam bulan, dan strategi dua belas bulan. Tim dibagi menjadi F-crew untuk fitur dan C-crew untuk gangguan produksi, dengan bug cap dan OKR. Velocity dan burndown tidak dipakai sebagai ukuran hasil bisnis.

## 11. Latihan

1. Sebutkan dua prinsip service-based. Apa bunyi DDD Paradox?
2. `PaymentAccepted` perlu diproses email dan analitik; pembayaran gagal harus dipulihkan dari langkah terakhir. Topologi apa untuk masing-masing?
3. Monitoring menunjukkan tiga instance aktif; target scaling naik menjadi lima. Istilah untuk masing-masing angka?
4. Setelah menyimpan profil, pengguna melihat versi lama. Jaminan apa yang dilanggar? Bagaimana jika orang lain masih melihat versi lama?
5. Dengan `n=3`, `w=2`, `r=2`, apa yang dijamin rumus quorum? Apakah dua penulisan bersamaan pasti aman?
6. Satu pesan membuat worker crash setiap kali diproses. Apa namanya, dan bedanya dengan poison pill?
7. Payment provider timeout. Bolehkah worker langsung membuat transaksi baru?
8. Tim mengalihkan hanya URL profil ke service baru dan membiarkan fitur lain di monolith. Pola apa itu?
9. Apa dua fase 2PC dan risikonya jika coordinator gagal?
10. Terraform plan menunjukkan database akan diganti setelah perubahan manual. Bedakan konfigurasi, state, dan drift.
11. Dua service di container terpisah tetapi selalu rilis bersamaan. Apa buktinya agar klaim deploy mandiri masuk akal?
12. Broker mengirim ulang pesan setelah worker menerbitkan invoice dan crash sebelum ack. Apa yang dicegah, dan mengapa outbox pengirim tidak cukup?
13. Tiga percobaan di lima lapis. Berapa maksimum percobaan ke dependency terakhir?
14. Mengapa hash `event_id` tidak membantu satu konser besar? Alternatif untuk katalog dan reservasi?
15. Pengguna melihat `RESERVED`, lalu katalog menunjukkan `FREE`. Apa yang perlu diketahui sebelum menyatakan invariant “kursi tidak terjual dua kali” gagal?
16. Sebutkan lima prinsip layered architecture.
17. Kapan modular monolith lebih tepat daripada microservices?
18. Apa yang membuat API changes kompatibel atau merusak?

### Kunci jawaban

1. Independent Service Principle dan API Abstraction Principle. DDD Paradox: *Services are bounded contexts. Bounded contexts are not necessarily services.*
2. Broker untuk email dan analitik; mediator untuk proses pembayaran yang perlu state dan pemulihan.
3. Tiga adalah capacity; lima adalah desired capacity.
4. Monotonic reads. Jika versi baru adalah perubahan pengguna sendiri, read-your-writes juga dilanggar. Orang lain masih bisa melihat data lama.
5. `2 + 2 > 3`, himpunan penulisan dan pembacaan beririsan. Tetap perlu aturan versi dan penanganan konflik.
6. Poison message. Poison pill sengaja dikirim untuk meminta receiver berhenti menunggu pesan.
7. Jangan membuat pembayaran baru hanya karena timeout. Cek status provider atau ulangi operasi yang sama dengan idempotency key.
8. Strangler Fig Pattern.
9. Prepare, lalu commit atau abort. Peserta yang sudah siap dapat tertahan.
10. Konfigurasi adalah tujuan; state mengaitkan definisi dengan resource nyata; drift adalah selisih konfigurasi dan kenyataan.
11. Kontrak kompatibel saat dua versi berjalan, kepemilikan data jelas, dan rilis satu service tidak memaksa service lain berubah.
12. Cegah invoice kedua. Outbox mengatasi celah commit dan publish; consumer tetap harus idempoten.
13. `3^5 = 243`.
14. Semua request memakai key yang sama sehingga masuk partisi yang sama. Katalog bisa dilayani cache/replika; reservasi bisa dibagi per sektor jika aturannya lokal.
15. Cek dari mana katalog membaca, apakah replika tertinggal, dan apa yang dilakukan jalur reservasi otoritatif. Tampilan basi berbeda dari dua reservasi yang sama-sama berhasil.
16. Layer isolation, neighbour communication, downward dependency, upward notification, sidecar spanning.
17. Ketika batas domain sudah jelas tetapi tim belum perlu deploy mandiri, atau biaya operasional microservices lebih besar daripada manfaatnya.
18. Kompatibel: menambah field opsional atau endpoint baru. Merusak: menghapus field, mengubah tipe, atau mengubah arti status tanpa versi baru.

## 12. Latihan kertas kosong

Gambar sistem tiket: katalog, reservasi, pembayaran, notifikasi, database, dan broker. Beri label **pemilik data** dan **unit deploy**. Gambar satu jalur sukses dan satu jalur gagal saat provider pembayaran timeout. Tulis tiga kalimat: jaminan yang dipertahankan, biaya yang diterima, dan metrik yang dipantau.

**Latihan esai.** Perusahaan logistik memakai monolith Rails selama delapan tahun. Dua tim berebut rilis, laporan keuangan sering terlambat, dan perubahan kecil membuat fitur pengiriman rusak. Manajemen ingin langsung memecah semuanya menjadi microservices tahun ini. Susun rekomendasi bertahap, sebutkan risiko, dan jelaskan kapan kamu menolak microservices.

**Kerangka jawaban.** Mulai dari keluhan terukur. Pisahkan jalur baca laporan dari jalur tulis pengiriman, tegakkan batas modul dan kepemilikan data, lalu ukur apakah pipeline dan coupling masih menghambat. Pilih satu alur bernilai tinggi untuk diekstrak dengan Strangler Fig; siapkan kontrak, observability, dan rollback. Tolak microservices jika masalah utamanya hanya pipeline lambat atau batas domain belum stabil.

## 13. Sumber

- UQ Architecture (`00-materials/csse.uq.local/w1a-architecture.pdf`, lokal)
- UQ Layered Architecture (`00-materials/csse.uq.local/w1b-layered.pdf`, lokal)
- UQ Pipeline (`00-materials/csse.uq.local/w2d-pipeline.pdf`, lokal)
- UQ Service-Based Architecture (`00-materials/csse.uq.local/w4b-service-based.pdf`, lokal)
- UQ Microservices (`00-materials/csse.uq.local/w6b-microservices.slides.pdf`, lokal)
- UQ Event-Driven Architecture (`00-materials/csse.uq.local/w5b-event_driven_architecture.pdf`, lokal)
- UQ Distributed Systems I (`00-materials/csse.uq.local/w6a-distributed1.pdf`, lokal)
- UQ Distributed Systems II (`00-materials/csse.uq.local/w7a-distributed2.pdf`, lokal)
- UQ Distributed Systems III (`00-materials/csse.uq.local/w9b-distributed3.pdf`, lokal)
- UQ Infrastructure as Code (`00-materials/csse.uq.local/w4a-iac.pdf`, lokal)
- UQ Decomposing Monoliths (`00-materials/csse.uq.local/w11c-decompose-monolith.slides.pdf`, lokal)
- Decomposing Monoliths (`00-materials/from-elok.local/arpl-p8-decompose-monolith.pdf`, lokal)
- [Fowler dan Lewis: Microservices](https://martinfowler.com/articles/microservices.html)
- [Parnas 1972](https://doi.org/10.1145/361598.361623)
- [Design Stamina Hypothesis](https://martinfowler.com/bliki/DesignStaminaHypothesis.html)
- [Terraform state](https://developer.hashicorp.com/terraform/language/state/purpose)
- [Transactional outbox](https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/transactional-outbox.html)
- [PostgreSQL transaction isolation](https://www.postgresql.org/docs/current/transaction-iso.html)
- [Amazon Builders’ Library: timeouts, retries, backoff](https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter/)
- [GitHub postmortem 2018](https://github.blog/news-insights/company-news/oct21-post-incident-analysis/)
- [Shopify modular monolith](https://shopify.engineering/deconstructing-monolith-designing-software-maximizes-developer-productivity)
- [Stripe payments API](https://stripe.com/blog/payment-api-design)
