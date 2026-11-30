# Draft seri blog: dari ruang kuliah ke sistem nyata

Dokumen ini bukan artikel jadi. Isinya bahan mentah untuk memulai: satu pertanyaan inti per artikel, pertanyaan pemantik, kerangka bagian, bukti yang bisa dipakai, dan klaim yang harus dijaga. Tujuannya supaya kamu tidak menatap halaman kosong.

## Cara pakai

1. Pilih satu artikel, jangan sepuluh.
2. Jawab dulu pertanyaan pemantik secara mentah selama 20 menit. Belum perlu rapi.
3. Baru susun jawaban itu ke dalam kerangka. Setiap bagian harus menjawab satu pertanyaan.
4. Cari satu bukti eksternal dan satu contoh yang bisa diverifikasi. Jangan menambah angka atau cerita yang tidak ada sumbernya.
5. Sebelum publish, jalankan checklist di bagian akhir.

**Aturan klaim.** Kamu menulis sebagai pelajar yang menguji materi, bukan sebagai konsultan yang sudah memimpin sepuluh proyek. Bedakan tiga hal: **kasus nyata** (ada sumbernya), **simulasi** (kamu rancang sendiri, beri label), dan **pendapat** (tulis sebagai pendapat). Jangan mengaku pernah mengalami kejadian perusahaan kalau belum.

**Formula tiap artikel.** Adegan atau masalah konkret → pertanyaan → mekanisme → bukti dari kasus nyata → trade-off → penutup yang bisa dipakai pembaca.

## Peta seri

| # | Judul kerja | Pertanyaan inti | Jenis | Sumber utama |
| --- | --- | --- | --- | --- |
| 1 | Scrum, XP, Kanban bukan tiga merek yang sama | Masalah apa yang dijawab masing-masing, dan kapan digabung? | Explainer | Scrum Guide, Kanban Guide, Fowler XP |
| 2 | Apa yang sebenarnya kamu kerjakan saat "ikut Scrum"? | Bagaimana alur kerja Scrum terlihat dari Senin sampai rilis? | Naratif | Scrum Guide, catatan Scrum |
| 3 | Kenapa retry bisa membunuh sistem | Kapan retry menolong dan kapan memperparah kegagalan? | Case study | Amazon Builders' Library, GitHub postmortem |
| 4 | Monolith bukan dosa | Kapan monolith atau modular monolith pilihan yang benar? | Case study | Shopify, Fowler MonolithFirst |
| 5 | Satu kursi, dua pembeli | Di mana konsistensi harus dijaga saat flash sale? | System design | Stripe, AWS outbox, PostgreSQL |
| 6 | Cara membaca arsitektur dari bukti, bukan logo | Bagaimana membedakan klaim arsitektur dan bukti? | Kritik | studi kasus arsitektur, WordPress docs |
| 7 | Desain software: keputusan tentang apa yang mudah diubah | Apa yang membuat satu pembagian modul lebih baik? | Essay | Parnas 1972, Design Stamina Hypothesis |
| 8 | Design system bukan folder komponen | Apa yang membuat design system dipakai dan bertahan? | Essay | GOV.UK Design System, WCAG 2.2, Atomic Design |
| 9 | RAD, MVP, dan prototipe: tiga kata yang sering tertukar | Pertanyaan apa yang dijawab masing-masing? | Explainer | materi RAD/Agile, Scrum Guide |
| 10 | Scaling agile: menambah tim atau mengurangi pekerjaan? | Kapan Nexus, SAFe, atau struktur lain masuk akal? | Case study | Nexus Guide, SAFe, Microsoft Learn |

## Artikel 1: Scrum, XP, Kanban bukan tiga merek yang sama

**Pembaca.** Mahasiswa dan developer awal yang baru masuk tim dan baru mendengar istilah Agile.

**Janji.** Setelah membaca, pembaca bisa menebak masalah utama sebuah tim dan memilih praktik yang relevan, bukan memasang semua label.

**Pertanyaan inti.** Kalau Scrum, XP, dan Kanban sama-sama "Agile", mengapa ketiganya punya bentuk kerja yang berbeda?

**Pertanyaan pemantik.**

1. Tim A punya Sprint dua minggu, Daily Scrum, dan papan task. Tetapi tidak ada Sprint Goal. Apa yang mungkin hilang, dan gejala apa yang muncul di Daily Scrum?
2. Tim B menulis tes setelah fitur selesai dan menggabungkan branch tiap dua minggu. Praktik XP mana yang belum berjalan, dan bagaimana cara mengujinya?
3. Tim C punya papan Kanban tanpa batas WIP. Apa yang biasanya terjadi pada kolom Review, dan metrik apa yang bergerak lebih dulu?
4. Ketiga tim di atas bisa memakai istilah "Agile" tanpa menjadi Agile. Apa beda ritual dan mekanisme?
5. Kapan menggabungkan Scrum untuk ritme, XP untuk engineering, dan Kanban untuk flow justru membingungkan tim?

**Kerangka.**

1. **Adegan:** tiga tim, tiga masalah. Jangan mulai dari definisi.
2. **Satu peta:** Scrum mengatur tujuan dan inspeksi; XP mengatur feedback teknis; Kanban mengatur aliran.
3. **Mekanisme:** satu paragraf per pendekatan, dengan satu kegagalan khas.
4. **Kombinasi:** contoh tim checkout yang memakai Sprint Goal, TDD, dan WIP limit.
5. **Penutup:** tiga pertanyaan diagnosis, bukan daftar sertifikasi.

**Bukti.** [Scrum Guide 2020](https://scrumguides.org/scrum-guide.html), [The Kanban Guide](https://kanbanguides.org/english/), [Fowler tentang XP](https://martinfowler.com/bliki/ExtremeProgramming.html). Catatan lokal: [MMPL notes](mmpl-metode-dan-model-pengembangan-perangkat-lunak/NOTES.md#3-scrum) dan quickref Typst `quickref.typ`.

**Jebakan.** Menulis "Scrum cocok untuk semua proyek" atau "Kanban tidak punya peran". Keduanya tidak didukung sumber.

## Artikel 2: Apa yang sebenarnya kamu kerjakan saat "ikut Scrum"?

**Pembaca.** Orang yang akan magang atau baru bergabung dengan tim Scrum.

**Janji.** Pembaca bisa membayangkan satu Sprint utuh dan tahu pertanyaan apa yang layak diajukan di hari pertama.

**Pertanyaan inti.** Kalau Scrum hanya punya lima event dan tiga artefak, mengapa tim masih sering bingung?

**Pertanyaan pemantik.**

1. Product Owner membawa 20 item ke Sprint Planning. Bagaimana kamu membantu memilih item tanpa mengambil alih peran?
2. Di tengah Sprint, Sales meminta fitur baru. Apa yang boleh dinegosiasikan, apa yang tidak boleh dikorbankan, dan siapa yang memutuskan pembatalan Sprint?
3. Empat item selesai dengan 10, 5, 22, dan 8 story point; satu item 10 poin baru 99% selesai. Berapa velocity Sprint itu, dan mengapa angka 99% tidak dihitung?
4. Tim lain punya velocity 60. Apakah itu bukti mereka lebih produktif? Jelaskan asumsi yang harus diperiksa.
5. Burn-down turun lalu naik setelah scope bertambah. Apa yang bisa dan tidak bisa kamu simpulkan dari grafik itu?
6. Kalau perusahaan memakai Sprint tiga minggu dan rencana tiga Sprint seperti Microsoft, bagian mana yang masih Scrum dan bagian mana yang merupakan adaptasi organisasi?

**Kerangka.**

1. **Senin pagi:** Product Backlog dan Sprint Goal.
2. **Sepanjang Sprint:** Daily Scrum, refinement, negosiasi scope.
3. **Akhir Sprint:** Review, Retrospective, Increment, rilis.
4. **Angka:** hitung velocity 45 SP, batas definisi Done, kesalahan membandingkan tim.
5. **Dunia nyata:** adaptasi Microsoft, dengan pemisahan F-crew dan C-crew.
6. **Penutup:** lima pertanyaan untuk hari pertama.

**Bukti.** [Scrum Guide](https://scrumguides.org/scrum-guide.html), [catatan Scrum](mmpl-metode-dan-model-pengembangan-perangkat-lunak/NOTES.md#3-scrum), [Microsoft Learn](https://learn.microsoft.com/en-us/devops/plan/how-microsoft-plans-devops).

**Jebakan.** Menyebut semua praktik di slide sebagai "aturan Scrum". Bedakan Scrum Guide, praktik kelas, dan kebijakan perusahaan.

## Artikel 3: Kenapa retry bisa membunuh sistem

**Pembaca.** Developer yang baru pertama kali memanggil API eksternal atau membuat worker.

**Janji.** Pembaca bisa mendesain timeout, retry, dan idempotensi tanpa menambah badai request.

**Pertanyaan inti.** Kalau kegagalan jaringan bersifat sementara, mengapa mencoba lagi bisa membuat layanan makin sulit pulih?

**Pertanyaan pemantik.**

1. Request pembayaran timeout. Apa tiga kemungkinan yang terjadi di sisi penerima, dan mengapa pemanggil tidak bisa membedakannya?
2. Rantai lima lapis masing-masing mencoba tiga kali. Berapa maksimum percobaan yang mencapai database, dan mengapa angka itu penting saat database sedang kelebihan beban?
3. Kapan retry justru bukan solusi, melainkan cara memperpanjang outage?
4. Apa perbedaan timeout koneksi dan timeout total request? Di mana keduanya perlu dipasang?
5. Mengapa jitter diperlukan kalau semua klien sudah memakai backoff eksponensial?
6. Operasi seperti apa yang harus punya idempotency key, dan apa yang terjadi kalau key-nya berubah pada setiap percobaan?

**Kerangka.**

1. **Adegan:** satu timeout di checkout, lalu dashboard error meledak.
2. **Anatomi:** request bisa belum sampai, sedang diproses, atau selesai tetapi respons hilang.
3. **Hitungan:** `3^5 = 243`, retry di banyak lapis, backoff tanpa jitter.
4. **Kasus nyata:** GitHub 2018, 43 detik kehilangan koneksi memicu 24 jam degradasi; Amazon tentang retry yang egois.
5. **Desain:** deadline, timeout, retry terbatas, jitter, idempotensi, retry di satu titik.
6. **Penutup:** checklist lima baris sebelum menambah retry.

**Bukti.** [Amazon Builders' Library](https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter/), [GitHub postmortem](https://github.blog/news-insights/company-news/oct21-post-incident-analysis/), [catatan APL](apl-arsitektur-perangkat-lunak/NOTES.md#5-distributed-systems-i-keandalan-dan-scaling).

**Jebakan.** Menyimpulkan "retry selalu buruk". Yang salah adalah retry tanpa batas, tanpa backoff, dan pada operasi yang tidak idempoten.

## Artikel 4: Monolith bukan dosa

**Pembaca.** Tim kecil yang pressure-nya "harus microservices" karena tren.

**Janji.** Pembaca bisa menilai kapan monolith modular lebih masuk akal dan apa bukti yang diperlukan sebelum memecah service.

**Pertanyaan inti.** Kalau microservices lebih "modern", mengapa Shopify justru memperkuat modular monolith?

**Pertanyaan pemantik.**

1. Apa gejala monolith yang benar-benar mahal: build lambat, batas domain kabur, atau pipeline rilis yang menghambat satu tim? Ketiganya punya obat berbeda.
2. Kalau dua service berjalan di container terpisah tetapi selalu harus rilis bersamaan, apakah itu microservices atau distributed monolith?
3. Apa arti "kepemilikan data" dalam modular monolith, dan bagaimana kamu mengujinya?
4. Kapan kamu akan menolak permintaan "pecah semua service tahun ini"?
5. Setelah satu alur diekstrak dengan Strangler Fig, metrik apa yang membuktikan keputusan itu membantu?
6. Apa risiko rollback jika data sudah ditulis di penyimpanan baru tetapi rute lama masih dipakai?

**Kerangka.**

1. **Adegan:** rilis Jumat, satu perubahan kecil memicu tes pengiriman yang tidak berhubungan.
2. **Sejarah singkat:** monolith, modular monolith, service-based, microservices.
3. **Kasus Shopify:** 1.000+ developer, componentization, Wedge, batas data.
4. **Biaya microservices:** jaringan, kontrak, observability, on-call, transaksi.
5. **Cara memutuskan:** ukuran tim, stabilitas domain, kebutuhan deploy, biaya operasional.
6. **Penutup:** satu paragraf yang bisa dipakai saat rapat arsitektur.

**Bukti.** [Shopify Engineering](https://shopify.engineering/deconstructing-monolith-designing-software-maximizes-developer-productivity), [Fowler: MonolithFirst](https://martinfowler.com/bliki/MonolithFirst.html), [catatan APL](apl-arsitektur-perangkat-lunak/NOTES.md#2-gaya-arsitektur).

**Jebakan.** Membuat perbandingan biner "monolith jelek, microservices bagus". Keduanya punya biaya yang bisa diukur.

## Artikel 5: Satu kursi, dua pembeli

**Pembaca.** Pembaca yang ingin latihan system design atau wawancara teknis.

**Janji.** Pembaca bisa menjelaskan konsistensi lewat satu alur nyata, bukan hanya menghafal definisi.

**Pertanyaan inti.** Di bagian mana sistem tiket harus kuat konsistensinya, dan di bagian mana data basi masih bisa diterima?

**Pertanyaan pemantik.**

1. Katalog dibaca dari replika yang tertinggal dua detik. Apakah ini bug? Jawab dengan membedakan tampilan dan keputusan reservasi.
2. Dua pembeli menekan tombol pada milidetik yang sama. Operasi apa yang harus atomik, dan di mana sumber kebenarannya?
3. Provider pembayaran timeout. Kapan kamu boleh melepas kursi, dan kapan kamu harus menunggu rekonsiliasi?
4. Worker menerbitkan invoice lalu crash sebelum mengakui pesan. Apa yang dicegah oleh idempotensi, dan mengapa outbox pengirim tidak cukup?
5. Semua request konser memakai `event_id` yang sama. Mengapa hash key tidak menyelamatkan partisi panas?
6. Kalau pembayaran sukses datang setelah kursi diambil orang lain, kompensasi apa yang adil bagi pembeli?

**Kerangka.**

1. **Adegan:** flash sale, dua tab, satu kursi.
2. **Peta data:** katalog, reservasi, pembayaran, notifikasi. Tandai sumber kebenaran.
3. **Jalur bahagia:** conditional update, status pending, event.
4. **Jalur gagal:** timeout, duplikat, replika basi, hot partition.
5. **Keputusan:** apa yang dijaga, apa yang dikorbankan, metrik apa yang dipantau.
6. **Penutup:** enam pertanyaan yang harus dijawab sebelum menyebut "eventual consistency".

**Bukti.** [Stripe payment API](https://stripe.com/blog/payment-api-design), [AWS transactional outbox](https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/transactional-outbox.html), [PostgreSQL isolation](https://www.postgresql.org/docs/current/transaction-iso.html), [studi kasus APL](apl-arsitektur-perangkat-lunak/NOTES.md#4-event-driven-architecture).

**Jebakan.** Menjawab "pakai eventual consistency" tanpa menyebut invariant yang dijaga dan pengalaman pengguna saat data belum konvergen.

## Artikel 6: Cara membaca arsitektur dari bukti, bukan logo

**Pembaca.** Mahasiswa yang harus menilai presentasi arsitektur atau membaca diagram produk nyata.

**Janji.** Pembaca punya rubrik sederhana untuk memisahkan klaim dan bukti.

**Pertanyaan inti.** Apa yang membuat satu diagram arsitektur bisa dipercaya, dan apa yang hanya ilustrasi?

**Pertanyaan pemantik.**

1. Deck menyebut "microservices" dan menampilkan logo Kafka. Bukti apa lagi yang kamu minta?
2. Apa beda "modular monolith" dan "monolith yang kodenya kebetulan punya folder"?
3. Kalau sebuah produk memakai hooks, apakah itu otomatis event-driven architecture? Di mana batasnya?
4. Bagaimana kamu menandai pemilik data pada diagram, dan mengapa panah API saja tidak cukup?
5. Jalur mana yang lebih penting digambar: request sukses atau request gagal? Mengapa?
6. Apa satu pertanyaan yang bisa meruntuhkan klaim arsitektur paling cepat?

**Kerangka.**

1. **Adegan:** delapan deck, delapan label.
2. **Rubrik:** unit deploy, pemilik data, alur request, alur gagal, trade-off, bukti.
3. **Contoh:** Shopify (modular monolith dengan enforcement), KAI/Halodoc (klaim microservices), WordPress hooks.
4. **Cara menulis review:** satu paragraf pujian, satu paragraf keberatan, satu pertanyaan.
5. **Penutup:** template review 300 kata.

**Bukti.** [Catatan arsitektur](apl-arsitektur-perangkat-lunak/NOTES.md#9-membaca-arsitektur-dari-bukti), [WordPress Hooks](https://developer.wordpress.org/plugins/hooks/), quickref Typst `quickref.typ`.

**Jebakan.** Menilai kualitas arsitektur dari jumlah teknologi di diagram.

## Artikel 7: Desain software: keputusan tentang apa yang mudah diubah

**Pembaca.** Developer yang menganggap desain berarti membuat diagram UML sebelum coding.

**Janji.** Pembaca bisa menjelaskan desain sebagai pengelolaan perubahan dan information hiding, dengan contoh modul konkret.

**Pertanyaan inti.** Kriteria apa yang membuat satu pembagian modul lebih baik daripada pembagian lain?

**Pertanyaan pemantik.**

1. Parnas membandingkan dekomposisi berdasarkan langkah proses dengan dekomposisi berdasarkan keputusan yang mungkin berubah. Mengapa yang kedua lebih tahan lama?
2. Apa arti information hiding yang benar? Apakah menyembunyikan getter dan setter sudah cukup?
3. Kapan menunda desain adalah keputusan yang benar, dan kapan itu menjadi technical debt?
4. Apa beda desain arsitektur dan desain detail? Beri contoh keputusan untuk masing-masing pada aplikasi tiket.
5. Kalau satu modul berubah setiap Sprint dan modul lain stabil, apa yang sebaiknya dipisahkan?
6. Bagaimana kamu menguji bahwa batas modul benar-benar ditegakkan, bukan hanya disepakati di dokumen?

**Kerangka.**

1. **Adegan:** dua cara memecah sistem penjualan tiket.
2. **Parnas:** sembunyikan keputusan yang paling mungkin berubah.
3. **Coupling:** perubahan apa yang ikut menjalar ketika satu aturan berubah.
4. **Design stamina:** kapan investasi desain membayar.
5. **Praktik:** interface, ownership, test, dependency rule.
6. **Penutup:** tiga pertanyaan sebelum membuat modul baru.

**Bukti.** [Parnas 1972](https://doi.org/10.1145/361598.361623), [Design Stamina Hypothesis](https://martinfowler.com/bliki/DesignStaminaHypothesis.html), [catatan APL: desain, layer, dan pola](apl-arsitektur-perangkat-lunak/NOTES.md#2-gaya-arsitektur).

**Jebakan.** Menulis "desain yang baik itu rapi". Rapi bukan kriteria yang bisa diuji.

## Artikel 8: Design system bukan folder komponen

**Pembaca.** Desainer atau frontend developer yang baru mulai membuat library komponen.

**Janji.** Pembaca bisa membedakan component library, pattern library, design system, dan design token, serta tahu bukti adopsi yang layak diukur.

**Pertanyaan inti.** Apa yang membuat design system dipakai konsisten, bukan hanya dipamerkan di Figma?

**Pertanyaan pemantik.**

1. Tombol dengan tiga ukuran dan lima warna disebut component library. Apa lagi yang perlu ada sebelum layak disebut design system?
2. Mengapa dokumentasi GOV.UK mencantumkan bagaimana dan kapan komponen diuji dengan pengguna?
3. Apa perbedaan atom, molecule, organism, template, dan page? Di mana analogi ini menyesatkan?
4. Mengapa token semantik seperti `color-text-danger` lebih berguna daripada `red-500`?
5. Bagaimana kamu mengukur adopsi design system tanpa mengklaim angka yang tidak ada?
6. Apa proses kontribusi yang mencegah setiap tim punya tombol versinya sendiri?
7. Bagaimana WCAG 2.2 mengubah keputusan tentang warna, fokus, ukuran target, dan autentikasi?

**Kerangka.**

1. **Adegan:** enam tombol berbeda di satu checkout.
2. **Lapisan:** token, komponen, pattern, dokumentasi, governance.
3. **Kasus GOV.UK:** komponen dipublikasikan dengan bukti riset.
4. **Aksesibilitas:** kontras, fokus, target size, reduced motion.
5. **Adopsi:** jumlah varian liar, waktu membuat halaman baru, temuan audit, bukan angka karangan.
6. **Penutup:** minimum viable design system untuk satu tim kecil.

**Bukti.** [GOV.UK Design System](https://design-system.service.gov.uk/get-started/), [WCAG 2.2](https://www.w3.org/TR/WCAG22/), [Atomic Design bab 2](https://atomicdesign.bradfrost.com/chapter-2/), [spesifikasi design token komunitas](https://www.designtokens.org/tr/drafts/format/) dengan label draft.

**Jebakan.** Menyebut design token sebagai standar W3C resmi. Dokumen yang dirujuk masih draft komunitas dan meminta tidak dipakai sebagai otoritas.

## Artikel 9: RAD, MVP, dan prototipe: tiga kata yang sering tertukar

**Pembaca.** Mahasiswa yang harus menjelaskan istilah metodologi tanpa tertukar.

**Janji.** Pembaca bisa memilih istilah yang tepat berdasarkan pertanyaan yang ingin dijawab.

**Pertanyaan inti.** Apa beda pertanyaan yang dijawab prototipe, MVP, dan Increment?

**Pertanyaan pemantik.**

1. Prototipe klik yang tidak bisa membayar menjawab pertanyaan apa? Apa yang tidak bisa disimpulkan darinya?
2. Materi Agile mendefinisikan MVP sebagai hal terkecil yang memberi nilai ke pelanggan. Apakah MVP harus jelek?
3. Satu MVP bisa terdiri dari beberapa Increment Scrum. Beri contoh dan jelaskan batasnya.
4. Kapan throwaway prototyping lebih tepat daripada evolutionary prototyping?
5. Mengapa menyebut versi setengah jadi sebagai MVP bisa menyesatkan investor dan pengguna?
6. Dalam RAD, apa peran CASE tools dan keterlibatan pengguna yang tidak tergantikan oleh framework Agile modern?

**Kerangka.**

1. **Adegan:** tiga artefak di meja, satu pertanyaan untuk masing-masing.
2. **Definisi:** prototipe, MVP, Increment, RAD.
3. **Tabel keputusan:** pertanyaan yang dijawab, risiko yang dikurangi, apa yang dibuang.
4. **Contoh tiket:** prototipe alur, MVP satu acara, Increment refund.
5. **Kesalahan umum:** MVP sebagai alasan kualitas rendah.
6. **Penutup:** tiga kalimat yang bisa dipakai saat presentasi.

**Bukti.** [Catatan Agile](mmpl-metode-dan-model-pengembangan-perangkat-lunak/NOTES.md#2-fondasi-agile), [catatan RAD](mmpl-metode-dan-model-pengembangan-perangkat-lunak/NOTES.md#25-rapid-application-development), [Scrum Guide](https://scrumguides.org/scrum-guide.html).

**Jebakan.** Menganggap MVP adalah versi produksi dengan fitur dikurangi. MVP adalah keputusan tentang nilai dan pembelajaran.

## Artikel 10: Scaling agile: menambah tim atau mengurangi pekerjaan?

**Pembaca.** Mahasiswa atau tech lead yang mendengar "kita butuh SAFe" tanpa tahu masalahnya.

**Janji.** Pembaca bisa memilih Nexus, SAFe, atau tidak melakukan scaling sama sekali berdasarkan jenis dependensi.

**Pertanyaan inti.** Kapan masalahnya adalah koordinasi antar tim, dan kapan masalahnya adalah terlalu banyak pekerjaan?

**Pertanyaan pemantik.**

1. Lima Scrum Team mengerjakan satu produk. Masing-masing tim selesai, tetapi hasil gabungan gagal. Masalah apa yang sebenarnya terlihat?
2. Nexus menambahkan Nexus Integration Team. Apakah tim ini mengambil alih pekerjaan tim, atau hanya memastikan integrasi terjadi?
3. SAFe menambahkan PI Planning. Masalah apa yang diselesaikan PI Planning yang tidak diselesaikan Sprint Review biasa?
4. Kapan SAFe justru menjadi birokrasi baru?
5. Microsoft memakai Sprint tiga minggu dan rencana tiga Sprint. Bagian mana dari praktik itu yang bisa ditiru tim kecil, dan bagian mana yang tidak?
6. Jika dependensi berasal dari arsitektur yang buruk, apakah menambah event atau framework akan menyelesaikannya?

**Kerangka.**

1. **Adegan:** lima tim, satu integrasi yang selalu terlambat.
2. **Jenis dependensi:** produk, komunikasi, data, deployment.
3. **Nexus:** satu Product Backlog, satu Integrated Increment, event lintas tim.
4. **SAFe:** ART, PI Planning, portfolio; biaya koordinasi.
5. **Kasus Microsoft:** adaptasi, bukan resep universal.
6. **Penutup:** pohon keputusan tiga pertanyaan.

**Bukti.** [Nexus Guide](https://www.scrum.org/resources/online-nexus-guide), [SAFe PI Planning](https://scaledagileframework.com/pi-planning/), [Microsoft Learn](https://learn.microsoft.com/en-us/devops/plan/how-microsoft-plans-devops), [catatan framework](mmpl-metode-dan-model-pengembangan-perangkat-lunak/NOTES.md#6-framework-lain).

**Jebakan.** Menulis "SAFe cocok untuk perusahaan besar" tanpa syarat. Ukuran perusahaan bukan satu-satunya variabel.

## Cadangan

- **CAP bukan pilihan dua huruf.** Pertanyaan: apa yang sebenarnya dikorbankan saat partisi, dan bagaimana keputusan itu terlihat di UX? Sumber: Gilbert dan Lynch; catatan APL.
- **API adalah kontrak, bukan sekadar URL.** Pertanyaan: perubahan seperti apa yang kompatibel, dan bagaimana menguji kompatibilitas? Sumber: Stripe API; dokumentasi kontrak.
- **Kanban metrics tanpa mistisisme.** Pertanyaan: kapan WIP, throughput, work item age, dan cycle time saling bertentangan? Sumber: Kanban Guide; Little's Law.
- **Kegagalan arsitektur yang layak dipelajari.** Pertanyaan: dari GitHub, Shopify, dan Stripe, pola kegagalan mana yang berulang? Sumber: postmortem dan tulisan engineering.

## Template outline artikel

```text
Judul:
Pembaca:
Janji satu kalimat:
Pertanyaan inti:

1. Adegan atau masalah (150 kata)
2. Mengapa jawaban naif gagal (200 kata)
3. Mekanisme atau konsep (300 kata)
4. Bukti dari kasus nyata (300 kata)
5. Trade-off dan batas klaim (200 kata)
6. Penutup yang bisa dipakai pembaca (100 kata)

Sumber:
Angka yang diverifikasi:
Klaim yang belum diverifikasi:
```

## Urutan menulis

1. **Minggu 1:** artikel 2 dan 3. Keduanya punya alur jelas dan bukti kuat.
2. **Minggu 2:** artikel 4 dan 5. Saling melengkapi: keputusan arsitektur dan konsistensi data.
3. **Minggu 3:** artikel 1 dan 9. Cocok untuk pembaca awal.
4. **Minggu 4:** artikel 6, 8, dan 10. Artikel 7 bisa terakhir karena paling konseptual.

Target realistis: satu artikel 600 sampai 1.000 kata per dua hari, bukan sepuluh artikel dalam semalam.

## Checklist sebelum publish

- [ ] Pertanyaan inti dijawab di paragraf pertama atau kedua.
- [ ] Setiap angka punya sumber atau perhitungan yang bisa diikuti.
- [ ] Setiap kasus perusahaan menyebut sumber dan tidak ditambahi detail yang tidak ada.
- [ ] Simulasi diberi label "skenario", bukan "pengalaman saya".
- [ ] Ada satu trade-off, bukan hanya daftar kelebihan.
- [ ] Istilah asing dijelaskan saat pertama muncul.
- [ ] Tidak ada klaim "terbaik", "selalu", atau "pasti" tanpa bukti.
- [ ] Penutup memberi pembaca satu tindakan atau pertanyaan, bukan ringkasan kosong.
- [ ] Judul dan subjudul bisa dipindai.
- [ ] Tautan sumber bisa dibuka.
