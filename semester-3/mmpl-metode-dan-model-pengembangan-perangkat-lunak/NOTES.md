# Catatan Metode dan Model Pengembangan Perangkat Lunak

Catatan ini untuk dipahami, bukan dihafal sebagai daftar istilah. Setiap bagian menjelaskan masalah yang diselesaikan, cara kerja, contoh, dan kegagalan yang sering muncul. Dokumen pendamping:

- `quickref.typ`: tabel keputusan dan checklist untuk dipindai saat bekerja.
- `cheatsheet.typ`: ringkasan dua halaman untuk hafalan akademik.

## 1. Peta cepat

| Masalah yang kamu hadapi | Pendekatan yang menjawab | Pertanyaan pertama |
| --- | --- | --- |
| Tim perlu tujuan jangka pendek dan cara memeriksa hasil bersama stakeholder | Scrum | Apa tujuan Sprint ini, dan apa syarat sebuah hasil dianggap selesai? |
| Perubahan kecil sering merusak kode lama; feedback datang terlambat | Extreme Programming (XP) | Di mana tes, pairing, dan integrasi berjalan? |
| Pekerjaan menumpuk di satu tahap; tim tidak tahu harus mulai apa | Kanban | Di mana pekerjaan mulai dan selesai, dan berapa yang boleh berjalan bersamaan? |
| Tanggal dan biaya tetap, tetapi cakupan masih bisa ditawar | DSDM | Mana kebutuhan *Must Have*, dan apa yang terjadi jika yang lain ditunda? |
| Tim kecil butuh proses ringan yang menyesuaikan risiko | Crystal | Seberapa besar tim, dan seberapa mahal akibat jika terjadi cacat? |
| Domain bisnis kompleks dan progres harus terlihat per fitur | Feature Driven Development (FDD) | Apa definisi fitur yang bisa diuji dan siapa pemilik tiap class? |
| Beberapa Scrum Team menghasilkan satu produk yang harus terintegrasi | Nexus | Di mana dependensi antar tim, dan siapa yang memastikan integrasi? |
| Banyak tim perlu ritme perencanaan dan prioritas lintas kelompok | SAFe | Apa satu Agile Release Train, dan bagaimana dependensinya dikelola? |

Jembatan hafalan: **Scrum mengatur tujuan dan inspeksi; XP mengatur feedback teknis; Kanban mengatur aliran kerja.** Ketiganya bisa dipakai bersama karena menjawab masalah yang berbeda.

## 2. Fondasi Agile

### 2.1 Manifesto Agile

Empat nilai [Agile Manifesto](https://agilemanifesto.org/):

1. **Individuals and interactions** lebih diutamakan daripada proses dan alat.
2. **Working software** lebih diutamakan daripada dokumentasi yang lengkap.
3. **Customer collaboration** lebih diutamakan daripada negosiasi kontrak.
4. **Responding to change** lebih diutamakan daripada mengikuti rencana secara kaku.

Yang di kanan bukan berarti tidak bernilai. Kalau dokumentasi diperlukan untuk audit pembayaran, tim tetap membuatnya. Nilai Agile hanya menentukan mana yang lebih diutamakan ketika terjadi trade-off.

### 2.2 Dua belas prinsip

1. Utamakan kepuasan pelanggan melalui pengiriman software bernilai sejak awal dan secara berkelanjutan.
2. Sambut perubahan kebutuhan, termasuk ketika pengembangan sudah berjalan.
3. Kirim software yang berfungsi secara sering, dengan preferensi interval pendek.
4. Orang bisnis dan developer bekerja sama setiap hari.
5. Bangun proyek di sekitar orang yang termotivasi; beri dukungan dan kepercayaan.
6. Percakapan langsung adalah cara paling efektif untuk menyampaikan informasi di dalam tim.
7. Software yang berfungsi adalah ukuran utama kemajuan.
8. Jaga ritme pengembangan yang bisa dipertahankan.
9. Perhatikan kualitas teknis dan desain yang baik agar perubahan tetap murah.
10. Sederhanakan pekerjaan dengan menghilangkan hal yang tidak perlu.
11. Arsitektur, kebutuhan, dan desain yang baik muncul dari tim yang mengatur diri.
12. Secara berkala, tim meninjau cara kerjanya lalu menyesuaikan perilaku.

### 2.3 Iteratif dan inkremental

Bayangkan melukis Mona Lisa. Membuat sketsa satu gambar utuh lalu memperjelas bayangannya adalah **iterasi**. Menambahkan bagian yang sebelumnya belum ada, misalnya latar belakang, adalah **inkremen**. Agile menggunakan keduanya: memperbaiki hasil yang sudah ada sambil menambah kemampuan baru.

Pada aplikasi tiket, buat dulu alur pilih kursi, bayar, dan terima tiket untuk satu jenis acara. Setelah itu perbaiki checkout berdasarkan feedback, lalu tambahkan metode pembayaran lain. Irisan kecil yang bisa dipakai memberi pembelajaran lebih cepat daripada menyelesaikan seluruh UI tetapi belum bisa membeli apa pun.

### 2.4 Prototipe, MVP, dan Increment

| Artefak | Pertanyaan yang dijawab | Contoh | Yang tidak dijamin |
| --- | --- | --- | --- |
| Prototipe | Apakah pengguna memahami alur atau konsep ini? | Klik-klik mockup pemilihan kursi | Belum tentu bisa menyimpan data atau menerima pembayaran |
| MVP | Apa hal terkecil yang memberi nilai nyata dan menguji permintaan pasar? | Pembelian tiket satu acara dengan satu metode bayar | Tidak harus jelek, tetapi cakupannya sengaja dibatasi |
| Increment | Apakah hasil Sprint ini memenuhi standar kualitas dan bisa dipakai? | Fitur refund yang sudah lolos tes dan DoD | Tidak otomatis menjadi MVP atau rilis publik |

Prototipe *throwaway* dipakai untuk belajar lalu dibuang. Prototipe *evolutionary* dikembangkan menjadi solusi. MVP bukan alasan menurunkan kualitas; ia adalah keputusan tentang nilai dan pembelajaran.

### 2.5 Rapid Application Development

RAD menekankan delivery cepat, prototyping, dan keterlibatan pengguna. Alurnya sering diringkas: *business, data, and process modeling → application generation → testing and turnover*. Bahan utamanya:

- **Tools:** CASE tools untuk mempercepat pemodelan dan pembuatan aplikasi.
- **People:** developer kompeten dan stakeholder yang memahami bisnis.
- **Methodology:** daftar tugas yang lengkap tetapi dapat disesuaikan.
- **Management:** keterlibatan pengguna dan dukungan untuk membuka hambatan birokrasi.

RAD cocok ketika waktu terbatas, kebutuhan belum jelas, proyek berukuran kecil sampai menengah, dan pengguna bisa terlibat. Ia kurang cocok ketika regulasi menuntut spesifikasi lengkap di awal atau pengguna tidak tersedia untuk memberi feedback.

### 2.6 Agile dan tim tradisional

| Aspek | Tradisional | Agile |
| --- | --- | --- |
| Fokus | Proses dan rencana | Orang dan nilai |
| Cakupan | Selesaikan semua bagian dulu | Utamakan bagian terpenting, lalu lanjut |
| Perubahan | Prosedur kaku | Prosedur fleksibel dan adaptif |
| Kolaborasi | Anggota bekerja sendiri-sendiri | Kolaborasi lintas fungsi |
| Manajemen | Mengontrol | Memfasilitasi dan mendukung |
| Pelanggan | Terlibat di awal dan akhir | Terlibat sepanjang proyek |

### 2.7 Mengapa Agile bisa gagal

- Ritual dijalankan tanpa tujuan: Daily Scrum tanpa Sprint Goal, retro tanpa perubahan.
- Tim tidak punya kemampuan teknis yang cukup untuk menjaga kualitas.
- Cakupan terus bertambah tanpa negosiasi, sehingga Sprint menjadi daftar keinginan.
- Dokumentasi dihapus seluruhnya, padahal ada kebutuhan audit atau onboarding.
- Manajemen memakai velocity sebagai alat menekan tim, bukan untuk forecast.
- Arsitektur dan batas modul tidak dijaga, sehingga perubahan kecil menyebar.

## 3. Scrum

### 3.1 Definisi dan teori

Scrum adalah framework ringan untuk menghasilkan nilai melalui solusi adaptif atas masalah kompleks. Dasar pemikirannya adalah **empirisme**: keputusan diambil dari apa yang bisa diamati dan diperiksa. Tiga pilar:

- **Transparency:** keadaan pekerjaan dan hasilnya bisa dilihat bersama.
- **Inspection:** artefak dan kemajuan diperiksa secara berkala.
- **Adaptation:** tindakan diubah ketika ditemukan penyimpangan.

Lima nilai Scrum: **commitment, focus, openness, respect, courage**. Nilai bukan slogan; mereka menjelaskan perilaku yang membuat inspeksi dan adaptasi mungkin.

### 3.2 Peran

| Peran | Tanggung jawab utama | Kesalahan umum |
| --- | --- | --- |
| Product Owner | Memaksimalkan nilai produk dan mengelola Product Backlog | Menjadi komite, atau menyerahkan prioritas ke stakeholder paling berisik |
| Developers | Merencanakan Sprint, menjaga DoD, menyesuaikan pekerjaan harian | Menunggu instruksi, atau menganggap estimasi sebagai komitmen harga mati |
| Scrum Master | Membantu tim menerapkan Scrum dan meningkatkan efektivitas | Menjadi project manager yang mengatur tugas orang lain |

Scrum Team bersifat **cross-functional** dan **self-managing**. Satu orang boleh merangkap peran di tim kecil, tetapi konflik kepentingan harus disadari, misalnya Product Owner yang juga menjadi Developer untuk item yang sama.

### 3.3 Event

| Event | Tujuan | Timebox untuk Sprint satu bulan |
| --- | --- | --- |
| Sprint | Wadah seluruh pekerjaan dan inspeksi | Maksimal satu bulan |
| Sprint Planning | Menetapkan *why*, *what*, dan *how* | Maksimal delapan jam |
| Daily Scrum | Memeriksa kemajuan menuju Sprint Goal dan menyesuaikan rencana | 15 menit |
| Sprint Review | Memeriksa hasil bersama stakeholder dan menyesuaikan Product Backlog | Maksimal empat jam |
| Sprint Retrospective | Meningkatkan kualitas dan efektivitas cara kerja | Maksimal tiga jam |

Sprint berikutnya dimulai segera setelah Sprint sebelumnya berakhir. Review bukan gerbang rilis; Increment bisa dirilis lebih awal jika sudah memenuhi DoD.

### 3.4 Artefak dan komitmen

| Artefak | Isi | Komitmen |
| --- | --- | --- |
| Product Backlog | Daftar kebutuhan produk yang terus berkembang dan diurutkan | Product Goal |
| Sprint Backlog | Sprint Goal, item terpilih, dan rencana Developers | Sprint Goal |
| Increment | Hasil yang bisa dipakai dan sudah terverifikasi | Definition of Done |

**Definition of Done** adalah standar kualitas bersama. Jika sebuah item belum memenuhi DoD, item itu belum menjadi bagian Increment. *Acceptance criteria* lebih sempit: ia menjelaskan perilaku satu item, misalnya sistem menolak kursi yang sudah dipesan.

### 3.5 Alur kerja: dari Senin sampai rilis

**Senin pagi.** Product Owner membawa Product Backlog yang sudah diurutkan. Tim menyepakati satu Sprint Goal, misalnya “pembeli bisa menyelesaikan pembayaran tanpa membuat pesanan ganda.” Developers memilih item yang mendukung tujuan itu dan menyusun rencana.

**Sepanjang Sprint.** Daily Scrum dipakai untuk memeriksa apakah tujuan masih bisa dicapai. Jika integrasi payment gateway tertinggal, tim memindahkan bantuan atau memecah pekerjaan. Sales meminta fitur baru? Developers dan Product Owner boleh menegosiasikan cakupan selama Sprint Goal tetap aman dan kualitas tidak turun.

**Akhir Sprint.** Item yang memenuhi DoD menjadi Increment. Tim bisa merilisnya sebelum Review. Di Sprint Review, tim dan stakeholder melihat hasil serta menentukan langkah produk berikutnya. Di Retrospective, tim membahas cara kerja: misalnya memperbaiki test fixture gateway yang memperlambat integrasi.

**Saat kacau.** Jika Sprint Goal kehilangan relevansi, hanya Product Owner yang boleh membatalkan Sprint. Jika item belum selesai, item kembali ke Product Backlog. Jangan mengklaim selesai hanya karena bisa didemokan.

### 3.6 Product Backlog, user story, dan INVEST

Satu produk memakai satu Product Backlog. Isinya bisa berupa fitur, defect, perbaikan teknis, kebutuhan nonfungsional, atau eksperimen untuk mengurangi ketidakpastian. Backlog tidak harus lengkap sebelum pekerjaan dimulai; ia berkembang seiring pemahaman.

Format user story yang umum: “Sebagai [peran], saya ingin [kemampuan], supaya [tujuan].” Tujuan membantu tim menemukan solusi selain yang pertama terlintas. “Pakai SQL” menyebut implementasi, bukan kebutuhan pengguna.

**INVEST** adalah pemeriksaan kualitas story:

- **Independent:** bisa diurutkan tanpa ikatan yang berlebihan.
- **Negotiable:** detail masih bisa dibicarakan.
- **Valuable:** memberi nilai ke pengguna atau bisnis.
- **Estimable:** cukup dipahami untuk diperkirakan.
- **Small:** muat dalam satu Sprint.
- **Testable:** ada cara memeriksa hasilnya.

Contoh acceptance criteria reset sandi: token kedaluwarsa ditolak, dan token yang sudah dipakai tidak bisa dipakai ulang. Target nonfungsional seperti “laporan selesai maksimal lima detik” juga bisa menjadi item backlog; sertakan lingkungan dan beban pengujiannya agar bisa diperiksa.

**Refinement** menambah detail, estimasi, dan keterbacaan item. Ini aktivitas berkelanjutan, bukan event wajib. Developers melakukan *sizing*; Product Owner bertanggung jawab atas urutan. Urutan bisa mempertimbangkan nilai, biaya, risiko, dan dependensi.

Contoh ordering: A bernilai €6.000/bulan dengan 10 story point, B €7.000 dengan 90, C €1.000 dengan 1. Berdasarkan nilai bulanan saja, B teratas. Berdasarkan rasio nilai terhadap estimasi usaha, C teratas, lalu A. Jika C baru bisa dikerjakan setelah A, urutannya berubah. Rasio membantu diskusi, bukan menggantikan pertimbangan risiko.

### 3.7 Estimasi dan forecast

| Teknik | Cara kerja | Jebakan |
| --- | --- | --- |
| Ideal days/hours | Perkirakan waktu kerja fokus tanpa gangguan | Delapan jam ideal belum tentu selesai dalam satu hari kalender |
| Story points | Bandingkan ukuran relatif dengan item acuan | Jangan menganggap satu poin sama dengan jumlah jam yang berlaku di semua tim |
| T-shirt sizing | Kelompokkan ukuran relatif S/M/L | Item L yang masih kabur perlu dipecah |
| Planning Poker | Developers memilih ukuran sendiri, membuka bersamaan, membahas selisih, lalu memilih ulang | Nilai 3 dan 13 sering menunjukkan asumsi berbeda; tanya alasannya |
| Affinity estimation | Kelompokkan banyak item berdasarkan kemiripan ukuran | Cocok untuk awal; item berisiko masih perlu refinement |

**Velocity** adalah jumlah pekerjaan yang selesai per Sprint, biasanya dalam story point. Empat item Done bernilai 10, 5, 22, dan 8 menghasilkan `45 SP`. Item 10 SP yang 99% selesai belum dihitung. Jika tim menyelesaikan 136 SP dalam 12 Sprint, rata-rata sekitar 11,3 SP/Sprint. Backlog 34 SP dengan kondisi serupa membutuhkan sekitar tiga Sprint. Ini forecast, bukan janji.

Bandingkan velocity dengan riwayat tim yang sama, bukan dengan tim lain. Dua tim bisa memakai skala poin yang berbeda. Velocity juga berubah ketika komposisi tim, cakupan, atau tingkat ketidakpastian berubah.

**Burn-down dan burn-up.** Burn-down menunjukkan sisa pekerjaan; burn-up menunjukkan pekerjaan yang selesai dan total cakupan. Jika total awal 60 SP, 20 SP selesai, dan 10 SP ditambahkan, burn-down bergerak dari 60 ke 40 lalu kembali ke 50. Burn-up bisa memperlihatkan garis 20 SP selesai dan total 70 SP. Grafik membantu memisahkan kemajuan dari perubahan cakupan.

### 3.8 Kasus tepi

- **Permintaan baru di tengah Sprint.** Negosiasikan cakupan dengan Product Owner selama Sprint Goal dan kualitas tetap terjaga. Jangan diam-diam menambah pekerjaan.
- **Sprint Goal tidak lagi relevan.** Product Owner boleh membatalkan Sprint. Ini keputusan produk, bukan hukuman untuk tim.
- **Item belum memenuhi DoD.** Kembalikan ke Product Backlog. Jangan menghitungnya sebagai Increment.
- **Sprint pertama.** Tidak perlu Sprint Zero sebagai fase terpisah. Lakukan persiapan yang benar-benar dibutuhkan sambil mencari Increment yang berguna.
- **Rilis.** Rilis bisa dilakukan kapan saja setelah Increment memenuhi DoD. Review bukan syarat rilis.
- **Tim baru.** Mulai dengan Sprint lebih pendek jika perlu, tetapi jaga durasi tetap konsisten agar velocity bisa dibaca.

### 3.9 Anti-pattern Scrum

- Daily Scrum berubah menjadi laporan ke manajer.
- Retrospective menghasilkan daftar keluhan tanpa pemilik tindakan.
- Product Owner tidak berwenang atas urutan backlog.
- Sprint Backlog dibekukan total, lalu tim menghindari percakapan tentang perubahan.
- Velocity dipakai membandingkan tim atau menekan orang.
- “Done” berarti “kode sudah ditulis”, bukan “sudah teruji dan bisa dipakai”.

## 4. Extreme Programming

XP adalah metode pengembangan yang menekankan feedback cepat, perubahan kecil, dan kualitas teknis. Lima nilai edisi kedua Beck dan Andres: **communication, simplicity, feedback, courage, respect**.

| Praktik | Cara kerja | Mengapa penting |
| --- | --- | --- |
| Test-first programming | Tulis tes yang gagal, buat kode minimum, lalu refactor | Memaksa perilaku yang diinginkan jelas sebelum implementasi |
| Pair programming | Dua orang mengerjakan kode yang sama, bertukar peran | Review terjadi saat keputusan dibuat, bukan setelahnya |
| Continuous integration | Gabungkan perubahan kecil sesering mungkin dan verifikasi otomatis | Konflik ditemukan saat masih kecil dan murah diperbaiki |
| Refactoring | Perbaiki struktur tanpa mengubah perilaku, dengan tes sebagai jaring | Menjaga kode tetap mudah diubah |
| Small releases | Rilis kecil dan sering | Memperpendek jarak antara keputusan dan feedback pengguna |
| Whole team | Orang bisnis dan teknis menyelesaikan pertanyaan bersama | Mengurangi salah paham yang mahal |
| Shared ownership | Anggota tim boleh memperbaiki kode yang diperlukan | Mengurangi bus factor dan silo pengetahuan |
| Sustainable pace | Jaga ritme kerja yang bisa dipertahankan | Lembur terus-menerus menurunkan kualitas dan kecepatan jangka panjang |

**Siklus TDD:** red (tes gagal karena alasan yang benar) → green (kode minimum lolos) → refactor (rapikan tanpa mengubah perilaku). Tes yang ditulis setelah implementasi tetap berguna, tetapi tidak memberi manfaat test-first saat keputusan desain dibuat.

**CI yang sehat:** mainline tunggal, build otomatis, tes sebagai bagian build, integrasi setiap hari atau lebih sering, build cepat, dan build merah segera diperbaiki. Build otomatis di branch yang menginap berminggu-minggu bukan CI penuh karena perubahan belum bertemu perubahan orang lain.

**Kasus tepi: kode lama tanpa tes.** Tambahkan tes regresi pada batas yang bisa diuji, gunakan test double untuk layanan eksternal, perbaiki jalur yang bermasalah, lalu refactor setelah ada perlindungan. Jangan memulai refactor besar tanpa jaring pengaman.

**Kasus tepi: CI merah karena perubahanmu.** Bantu pulihkan segera. Jika penyebabnya jelas, perbaiki; jika tidak, revert agar tim bisa melanjutkan. Menunda perbaikan membuat build merah menjadi normal.

## 5. Kanban

Kanban adalah strategi mengoptimalkan aliran nilai melalui proses. Tiga praktik yang bekerja bersama:

1. **Definisikan dan visualisasikan alur kerja.**
2. **Kelola item secara aktif.**
3. **Perbaiki alur kerja.**

Kanban bisa ditambahkan ke alur yang sudah berjalan tanpa mengganti peran atau menunggu Sprint berakhir. Ia tidak mewajibkan Sprint, estimasi story point, atau jabatan Product Owner.

### 5.1 Definition of Workflow

Definition of Workflow (DoW) menetapkan:

- Unit kerja dan jenis item.
- Titik mulai dan selesai.
- Status yang dilalui item.
- Cara WIP dikendalikan.
- Kebijakan perpindahan antar status.
- Service Level Expectation (SLE), misalnya “85% item selesai dalam delapan hari atau kurang sejak dimulai”.

Papan Kanban adalah visualisasi DoW. Papan yang hanya berisi To Do, Doing, Done tanpa kebijakan dan batas WIP belum tentu sistem Kanban yang sehat.

### 5.2 WIP dan pull

**WIP** adalah jumlah item yang sudah dimulai dan belum selesai. Batas WIP mengurangi pekerjaan yang berjalan bersamaan, mengurangi context switching, dan membuat masalah terlihat lebih cepat. Saat ada kapasitas, tim **menarik** item baru. Ini berbeda dari **push**, ketika pekerjaan dimasukkan tanpa melihat kapasitas.

Jika kolom Review penuh, menambah item baru hanya memperpanjang antrean. Bantu menyelesaikan review, buka hambatan, atau perbaiki kebijakan. Item yang terblokir tetap dihitung sebagai WIP selama sudah dimulai dan belum selesai.

### 5.3 Metrik

| Metrik | Definisi | Contoh |
| --- | --- | --- |
| WIP | Item sudah mulai, belum selesai | 6 tiket |
| Throughput | Item selesai per satuan waktu | 12 tiket per minggu |
| Work item age | Waktu sejak item mulai sampai sekarang | Tiket A berumur 3 hari |
| Cycle time | Waktu dari mulai sampai selesai | Tiket B selesai dalam 2 hari |

Contoh: tiket masuk `Ready` Senin 09.00, mulai Rabu 09.00, selesai Jumat 09.00. Cycle time dua hari. Jika tim mengukur lead time dari permintaan masuk, hasilnya empat hari; definisi awal harus ditulis. Pada Kamis 09.00, item yang belum selesai berumur satu hari.

**Little's Law** menghubungkan rata-rata `WIP = throughput × cycle time` pada sistem stabil. Jika rata-rata 6 item aktif dan throughput 2 item/hari, rata-rata cycle time sekitar 3 hari. Ini rata-rata, bukan batas maksimum tiap tiket.

**Cumulative flow diagram** membantu melihat penumpukan. Pita Review yang melebar menunjukkan lebih banyak item masuk daripada yang selesai direview. Cek kebijakan, kapasitas reviewer, dan ukuran batch.

### 5.4 Kasus tepi

- **Insiden produksi saat WIP penuh.** Gunakan kebijakan *expedite* yang eksplisit, misalnya satu slot khusus dengan konsekuensi yang terlihat. Jangan diam-diam melanggar batas.
- **Item lama menumpuk.** Periksa umur item, cari hambatan, dan batasi pekerjaan baru. Menambah WIP tidak mempercepat keluaran.
- **Permintaan dari banyak stakeholder.** Buat kelas layanan atau kebijakan prioritas. Tanpa kebijakan, semua orang menganggap pekerjaannya paling mendesak.
- **Tim belum punya data historis.** Mulai dari perkiraan SLE, lalu perbarui setelah cukup data cycle time.

## 6. Framework lain

### 6.1 Crystal

Crystal adalah keluarga metode dari Alistair Cockburn. Prosesnya disesuaikan dengan ukuran tim dan tingkat kekritisan. Skala Cockburn untuk akibat kegagalan: **comfort (C), discretionary money (D), essential money (E), life (L)**. Semakin besar tim dan semakin mahal akibat kegagalan, semakin berat prosesnya.

Crystal Clear menargetkan tim kecil di satu lokasi. Tujuh propertinya:

1. Frequent delivery.
2. Reflective improvement.
3. Osmotic communication.
4. Personal safety.
5. Focus.
6. Easy access to expert users.
7. Technical environment yang mendukung tes otomatis, configuration management, dan integrasi.

Crystal cocok untuk tim kecil dengan kebutuhan yang berubah dan expert user yang mudah diakses. Ia kurang cocok untuk tim tersebar, sistem life-critical tanpa penyesuaian proses, atau organisasi yang menuntut proses seragam.

### 6.2 DSDM

DSDM (Dynamic Systems Development Method) mengunci waktu, biaya, dan standar kualitas, lalu menyesuaikan cakupan. Prinsip utamanya: fokus pada kebutuhan bisnis, serahkan tepat waktu, berkolaborasi, jangan mengorbankan kualitas, bangun bertahap dari fondasi yang jelas, kembangkan secara iteratif, berkomunikasi terus, dan tunjukkan kendali.

**MoSCoW:**

- **Must Have:** syarat agar solusi layak dipakai.
- **Should Have:** penting, tetapi bisa ditunda atau punya workaround.
- **Could Have:** bisa dikorbankan lebih dulu.
- **Won't Have this time:** sengaja dikeluarkan dari cakupan periode ini.

**Minimum Usable SubseT** adalah kombinasi kebutuhan wajib yang cukup untuk dipakai. Timebox biasanya 2 sampai 4 minggu. Ketika waktu mepet, cakupan yang turun, bukan kualitas.

Lifecycle handbook: **Pre-Project → Feasibility → Foundations → Evolutionary Development → Deployment → Post-Project**. Versi klasik memakai Feasibility, Business Study, Functional Model Iteration, Design and Build Iteration, dan Implementation. Bedakan istilah klasik dan handbook.

Peran kunci: Business Sponsor (business case), Business Visionary (arah bisnis), Business Ambassador (kebutuhan harian), Technical Coordinator (arah teknis), Project Manager, Team Leader.

### 6.3 Feature Driven Development

FDD adalah framework client-centric dan architecture-centric. Fitur adalah fungsi kecil bernilai klien dengan pola nama *action result object*, misalnya “Hitung total biaya satu reservasi.” Fitur dijaga selesai sekitar dua minggu atau kurang.

Lima proses:

1. **Develop an Overall Model.** Domain expert dan chief architect memandu pembuatan model bisnis dan struktur dasar.
2. **Build a Features List.** Pecah domain menjadi subject area, business activity, lalu feature.
3. **Plan by Feature.** Urutkan berdasarkan nilai dan dependensi; tetapkan feature set owner dan class owner.
4. **Design by Feature.** Feature team meninjau contoh bersama domain expert, membuat rancangan, dan melakukan design inspection.
5. **Build by Feature.** Class owner mengimplementasikan dan menguji; setelah code inspection, fitur masuk main build.

Tiga proses pertama terjadi sekali di awal inisiatif. Dua proses terakhir berulang per fitur. FDD cocok untuk proyek besar dengan aturan bisnis kaya dan arsitek kuat. Ia kurang lentur jika kebutuhan berubah besar di tengah jalan.

### 6.4 Nexus

Nexus adalah Scrum yang diperluas untuk sekitar tiga sampai sembilan Scrum Team pada satu produk. Semua tim berbagi satu Product Owner, satu Product Backlog, dan satu Definition of Done untuk **Integrated Increment**.

Nexus Integration Team (NIT) terdiri dari Product Owner, satu Scrum Master, dan anggota dengan skill relevan. NIT memastikan Integrated Increment yang Done dihasilkan setiap Sprint, termasuk membantu mengelola dependensi. NIT tidak mengambil alih seluruh pekerjaan integrasi tim.

Event lintas tim:

- Cross-Team Refinement.
- Nexus Sprint Planning.
- Nexus Daily Scrum.
- Nexus Sprint Review.
- Nexus Sprint Retrospective.

Nexus cocok ketika dependensi antar tim nyata dan setiap tim sudah menjalankan Scrum dengan baik. Ia tidak menyelesaikan masalah produk yang berbeda-beda atau organisasi yang belum siap.

### 6.5 SAFe

SAFe adalah framework untuk menyelaraskan agile di level enterprise. Unit pentingnya adalah **Agile Release Train (ART)**, yaitu beberapa tim yang punya misi dan ritme perencanaan bersama. **PI Planning** mempertemukan tim untuk menyepakati tujuan, dependensi, dan risiko.

Konfigurasi SAFe:

- **Essential:** tim dan ART.
- **Large Solution:** koordinasi beberapa ART.
- **Portfolio:** strategi, anggaran, dan value stream.
- **Full:** gabungan seluruh level.

Empat nilai inti SAFe 6.0: **Alignment, Transparency, Respect for People, Relentless Improvement**. PI biasanya 8 sampai 12 minggu. SAFe cocok untuk organisasi besar dengan banyak tim saling bergantung dan dukungan manajemen. Ia bisa menjadi birokrasi baru jika diterapkan tanpa masalah nyata atau tanpa perubahan budaya.

### 6.6 Perbandingan

| Framework | Fokus | Skala | Irama | Kapan dipilih |
| --- | --- | --- | --- | --- |
| Crystal | Proses menyesuaikan risiko | Tim kecil sampai sedang | Pengiriman berkala | Tim satu lokasi, criticality rendah sampai menengah |
| DSDM | Tanggal dan biaya tetap, cakupan ditawar | Tim dengan sponsor bisnis | Timebox 2 sampai 4 minggu | Kontrak dan tanggal sudah dijanjikan |
| FDD | Fitur kecil dan arsitektur awal | 15 sampai 50 developer | Siklus fitur maksimal 2 minggu | Domain kompleks, arsitek kuat, progres per fitur |
| Nexus | Integrasi beberapa Scrum Team | 3 sampai 9 tim | Sprint Scrum | Satu produk, dependensi antar tim |
| SAFe | Koordinasi lintas tim dan portofolio | 50 sampai 125 orang per ART | PI 8 sampai 12 minggu | Banyak tim saling bergantung, dukungan manajemen |

## 7. Kasus industri

- **Chrysler C3 dan XP.** Martin Fowler mencatat proyek C3 sebagai salah satu tempat praktik XP awal dipakai bersama. Pelajaran untuk hari pertama kerja: tanyakan kapan kode benar-benar digabung dan diverifikasi, bukan hanya berapa sering branch dibuat.
- **Corbis dan Kanban.** Sejarah Kanban untuk knowledge work sering merujuk pada praktik di Corbis sekitar 2006. Yang bisa ditiru: mulai dari alur yang benar-benar terjadi, cari langkah yang menahan pekerjaan, lalu ubah satu kebijakan WIP.
- **FDD di perbankan Singapura.** Praktik awal FDD dikaitkan dengan proyek perbankan yang dibahas Coad, Lefebvre, dan De Luca dalam *Java Modeling in Color with UML* (1999). Pelajarannya: hubungkan model bisnis yang dipahami bersama dengan fitur kecil yang bisa diuji.
- **Stripe dan feedback produk.** Stripe menulis bahwa desain PaymentIntents lahir dari bertahun-tahun mempelajari integrasi pengguna dan kasus pembayaran nyata. Ini contoh pengembangan berbasis feedback, bukan bukti bahwa Stripe memakai Scrum atau XP.
- **Microsoft dan perencanaan adaptif.** Microsoft mendokumentasikan Sprint tiga minggu, rencana tiga Sprint, musim enam bulan, dan strategi dua belas bulan. Tim dibagi menjadi F-crew untuk fitur dan C-crew untuk gangguan produksi. Mereka juga memakai bug cap dan OKR, serta tidak memakai velocity atau burndown sebagai ukuran hasil bisnis.

## 8. Latihan

1. Sebuah tim punya Sprint dua minggu, Daily Scrum, dan papan task, tetapi tidak ada Sprint Goal. Gejala apa yang mungkin muncul, dan apa yang perlu diperbaiki?
2. Kapan permintaan fitur baru boleh masuk ke Sprint yang sedang berjalan? Kapan Sprint sebaiknya dibatalkan?
3. Sebutkan tiga artefak Scrum dan komitmennya.
4. Apa beda acceptance criteria dan Definition of Done?
5. Empat item selesai dengan 10, 5, 22, dan 8 story point; satu item 10 poin baru 99% selesai. Berapa velocity Sprint itu?
6. Tim lain melaporkan velocity 60. Apakah itu bukti tim tersebut lebih produktif? Jelaskan.
7. Total awal 60 SP, 20 SP selesai, lalu scope bertambah 10 SP. Jelaskan yang terlihat di burn-down dan burn-up.
8. Tulis satu user story dan dua acceptance criteria untuk fitur reset sandi.
9. Apa tiga langkah TDD, dan mengapa tes yang ditulis setelah implementasi tidak sama dengan test-first?
10. Apa yang harus dilakukan ketika CI merah karena perubahanmu?
11. Apa tiga praktik inti Kanban?
12. Tiket mulai Rabu dan selesai Jumat. Berapa cycle time-nya? Apa bedanya dengan work item age pada Kamis?
13. WIP rata-rata 9 item dan throughput stabil 3 item/hari. Berapa cycle time rata-rata? Apakah itu batas maksimum setiap tiket?
14. Kapan DSDM lebih tepat daripada Scrum?
15. Sebutkan lima proses FDD dan mana yang berulang.
16. Kapan Nexus lebih tepat daripada SAFe?
17. Apa yang membedakan Crystal Clear dari Scrum dari sisi penyesuaian proses?
18. Mengapa menambah tim belum tentu menambah nilai?

### Kunci jawaban

1. Tim kehilangan fokus dan Daily Scrum menjadi laporan tugas. Perbaiki dengan Sprint Goal yang jelas dan keputusan cakupan yang eksplisit.
2. Boleh dinegosiasikan jika Sprint Goal tetap aman dan kualitas tidak turun. Sprint dibatalkan jika tujuannya kehilangan relevansi; hanya Product Owner yang berwenang.
3. Product Backlog dengan Product Goal, Sprint Backlog dengan Sprint Goal, Increment dengan Definition of Done.
4. Acceptance criteria menjelaskan perilaku satu item; DoD adalah standar kualitas bersama untuk Increment.
5. `45 SP`. Item 99% belum dihitung.
6. Belum tentu. Skala poin dan konteks pekerjaan bisa berbeda; velocity hanya bermakna untuk riwayat tim yang sama.
7. Burn-down turun 60 → 40, lalu naik ke 50. Burn-up menunjukkan 20 SP selesai dan total bergerak 60 → 70.
8. “Sebagai pembeli, saya ingin reset sandi supaya bisa membuka tiket saya.” Acceptance criteria: token kedaluwarsa ditolak; token yang sudah dipakai tidak bisa dipakai ulang.
9. Red, green, refactor. Tes setelah implementasi tidak memandu keputusan desain dan tidak membuktikan tes benar-benar gagal sebelum kode ditulis.
10. Bantu pulihkan segera; perbaiki jika jelas, atau revert agar tim bisa melanjutkan.
11. Definisikan dan visualisasikan alur, kelola item secara aktif, perbaiki alur.
12. Cycle time dua hari. Pada Kamis, item yang belum selesai berumur satu hari; work item age hanya untuk item aktif.
13. Sekitar tiga hari rata-rata. Bukan batas maksimum; gunakan distribusi cycle time untuk SLE.
14. Ketika tanggal, biaya, dan kualitas sudah dijanjikan, tetapi cakupan masih bisa ditawar dan sponsor bisnis terlibat.
15. Develop an Overall Model, Build a Features List, Plan by Feature, Design by Feature, Build by Feature. Yang berulang: Design by Feature dan Build by Feature.
16. Nexus untuk satu produk dengan beberapa Scrum Team dan masalah utama integrasi. SAFe ketika banyak tim perlu ritme perencanaan, prioritas, dan koordinasi lintas ART atau portofolio.
17. Crystal menyesuaikan berat proses dengan ukuran tim dan criticality; Scrum memakai kerangka event dan peran yang sama untuk banyak konteks.
18. Koordinasi dan dependensi bertambah. Menambah orang tanpa mengurangi dependensi bisa memperlambat aliran.

## 9. Latihan dari kertas kosong

Tutup catatan. Gambar tiga benda: **peta dan kalender** untuk Scrum, **lampu merah-hijau** untuk XP, dan **antrean dengan papan kapasitas** untuk Kanban. Selama lima menit, tulis definisi, mekanisme, satu kegagalan, dan keputusan tim di bawah tiap gambar. Ulangi besok dan tiga hari lagi dengan kasus berbeda, misalnya dari tiket konser ke gudang.

**Latihan esai.** Tim registrasi kampus punya tanggal rilis tetap. Ia memakai Sprint, review kerja menumpuk, dan perbaikan pembayaran sering merusak alur lama. Jelaskan perubahan yang bisa diterapkan minggu ini dan apa yang tidak perlu diubah.

**Kerangka jawaban.** Pertahankan Sprint Goal agar tim punya fokus. Gunakan MoSCoW untuk menyepakati *Must Have* dan menunda fitur opsional. Bereskan antrean review dengan kontrol WIP dan kebijakan pull, lalu periksa work item age dan cycle time. Tambahkan tes regresi test-first serta integrasi sering di jalur pembayaran. Risiko utama adalah menurunkan kualitas untuk mengejar tanggal; DoD tetap berlaku. Tambah koordinasi lintas tim ala Nexus hanya jika beberapa Scrum Team memang perlu menghasilkan satu Increment terintegrasi.

## 10. Sumber

- [The Scrum Guide 2020](https://scrumguides.org/scrum-guide.html), Ken Schwaber dan Jeff Sutherland.
- [The Kanban Guide](https://kanbanguides.org/english/), edisi Mei 2025.
- [The Official Kanban Method Guide](https://kanban.university/kanban-guide/), Kanban University.
- [Extreme Programming](https://martinfowler.com/bliki/ExtremeProgramming.html), Martin Fowler.
- [Continuous Integration](https://martinfowler.com/articles/continuousIntegration.html), Martin Fowler.
- [Extreme Programming Explained](https://www.informit.com/store/extreme-programming-explained-embrace-change-9780321278654), Kent Beck dan Cynthia Andres.
- [Agile Manifesto](https://agilemanifesto.org/) dan [dua belas prinsipnya](https://agilemanifesto.org/principles.html).
- [Crystal Clear](https://www.informit.com/store/crystal-clear-a-human-powered-methodology-for-small-9780132800075), Alistair Cockburn.
- [DSDM Agile Project Framework Handbook](https://www.agilebusiness.org/wp-content/uploads/2026/05/DSDM-Agile-Project-Framework-Handbook.pdf), Agile Business Consortium.
- [Feature Driven Development](https://agilemodeling.com/essays/fdd.htm), Scott Ambler.
- [Online Nexus Guide](https://www.scrum.org/resources/online-nexus-guide), Scrum.org.
- [SAFe PI Planning](https://scaledagileframework.com/pi-planning/), Scaled Agile.
- [How Microsoft plans with DevOps](https://learn.microsoft.com/en-us/devops/plan/how-microsoft-plans-devops), Microsoft Learn.
- [Stripe’s payments APIs: the first 10 years](https://stripe.com/blog/payment-api-design), Stripe Engineering.
- [October 21 post-incident analysis](https://github.blog/news-insights/company-news/oct21-post-incident-analysis/), GitHub.
