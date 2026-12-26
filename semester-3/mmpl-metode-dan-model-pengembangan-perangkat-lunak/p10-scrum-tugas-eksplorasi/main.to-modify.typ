#set document(title: "Eksplorasi Kerangka Kerja Scrum di Industri")
#set page(paper: "a4", margin: 1in, numbering: "1")
#set text(font: "Times New Roman", size: 11pt, lang: "id")
#set par(justify: true, first-line-indent: (amount: 1.5em, all: true), spacing: 1.05em)
#set heading(numbering: "1.1")
#show cite: it => box(it)
#set figure(supplement: [Gambar])
#show figure.where(kind: table): set figure(supplement: [Tabel])
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: table): set text(size: 9pt, hyphenate: false)
#show figure.where(kind: table): set par(justify: false)

#align(center)[
  #text(size: 14pt, weight: "bold")[Eksplorasi Kerangka Kerja Scrum di Industri] \
  #text(size: 11.5pt)[Tantangan, Faktor Keberhasilan, Manfaat, dan Keterbatasan]
  #v(0.9em)
  Atalariq Barra Hadinugraha \
  25/557554/SV/26192 \
  PL3BB
  #v(1.2em)
]

= Pendahuluan

Scrum termasuk kerangka kerja agile yang paling sering dibahas di literatur. Hron dan Obwegeser @hron2022[hlm. 1] menyebutnya sebagai metodologi agile paling populer, sementara Putrianasari dkk. @putrianasari2024[hlm. 495] menunjukkan bahwa adopsinya tidak selalu berjalan mulus. Jarak antara popularitas dan hasil di lapangan itulah yang jadi titik berangkat laporan ini.

Laporan ini membahas empat hal: tantangan dan hambatan (_barrier_) yang dilaporkan, faktor keberhasilan (_critical success factor_, CSF), manfaat (_benefit_) yang diklaim, serta keterbatasan (_limitation_) Scrum atau cara menerapkannya. Cakupannya dibatasi pada implementasi Scrum di pengembangan perangkat lunak, dengan bukti dari dua _systematic literature review_ (SLR) dan tiga studi empiris.

= Artikel yang Dipakai

Artikel dicari lewat Google Scholar lalu disaring dengan empat syarat: membahas implementasi Scrum di pengembangan perangkat lunak, membahas minimal satu dari tantangan, CSF, manfaat, atau keterbatasan, berupa SLR atau studi empiris, dan tersedia teks lengkap secara terbuka. Status akses serta metadata dicek lewat OpenAlex dan halaman DOI. Rentang publikasinya 2013–2024; tahun tidak dibatasi ketat karena studi empiris yang relevan belum tentu yang terbaru. Hasilnya lima artikel pada Tabel 1.

#figure(
  table(
    columns: (2.9cm, 1fr, 4.2cm, 2.3cm),
    stroke: none,
    inset: (x: 4pt, y: 2.5pt),
    align: (left, left, left, left),
    table.header([*Penulis dan tahun*], [*Judul dan tautan*], [*Venue*], [*Jenis*]),
    table.hline(stroke: 0.8pt),
    [Putrianasari dkk. (2024)],
    [Problems in the Adoption of Agile-Scrum Software Development Process in Small Organization: A Systematic Literature Review #linebreak() #link("https://doi.org/10.33395/sinkron.v9i1.13271")[10.33395/sinkron.v9i1.13271]],
    [Sinkron: Jurnal dan Penelitian Teknik Informatika #box[9(1), 495–503]],
    [SLR, 15 studi],
    [Maulana dan Raharjo (2021)],
    [Identification of Challenges, Critical Success Factors, and Best Practices of Scrum Implementation: An Indonesia Telecommunication Company Case Study #linebreak() #link("https://doi.org/10.1088/1742-6596/1811/1/012120")[10.1088/1742-6596/1811/1/012120]],
    [Journal of Physics: Conference Series #box[1811(1), 012120]],
    [Studi kasus, SLR],
    [Ozierańska dkk. (2016)],
    [The critical factors of Scrum implementation in IT project – the case study #linebreak() #link("https://doi.org/10.22367/jem.2016.25.06")[10.22367/jem.2016.25.06]],
    [Journal of Economics and Management #box[25(3), 79–97]],
    [Studi kasus],
    [Wan dkk. (2013)],
    [Case Study on Critical Success Factors of Running Scrum #linebreak() #link("https://doi.org/10.4236/jsea.2013.62010")[10.4236/jsea.2013.62010]],
    [Journal of Software Engineering and Applications #box[6(2), 59–64]],
    [Studi kasus, survei],
    [Hron dan Obwegeser (2022)],
    [Why and how is Scrum being adapted in practice: A systematic review #linebreak() #link("https://doi.org/10.1016/j.jss.2021.111110")[10.1016/j.jss.2021.111110]],
    [Journal of Systems and Software #box[183, 111110]],
    [SLR, 925 studi],
    table.hline(stroke: 0.5pt),
  ),
  caption: [Artikel yang dipakai; semuanya dapat diakses terbuka.],
) <tab:artikel>

Dua di antaranya SLR. Putrianasari dkk. @putrianasari2024[hlm. 499–500] menyaring 9.070 publikasi jadi 15 studi dan fokus pada organisasi kecil; Hron dan Obwegeser @hron2022[hlm. 3] menyaring 3.145 publikasi jadi 925 studi dan fokus pada adaptasi Scrum. Tiga sisanya studi empiris: Maulana dan Raharjo @maulana2021[hlm. 4–6] meneliti perusahaan telekomunikasi Indonesia yang pindah dari _waterfall_ ke Scrum lewat wawancara, observasi, data _dashboard_ tujuh sprint, dan SLR 33 studi; Ozierańska dkk. @ozieranska2016[hlm. 83] mengamati satu perusahaan IT Prancis selama empat sprint; Wan dkk. @wan2013[hlm. 62] meneliti J group (50 proyek, 600 orang) dan menyurvei 40 responden.

= Temuan

== Tantangan dan hambatan

Di SLR-nya, Putrianasari dkk. @putrianasari2024[hlm. 501] menemukan _cultural issues_ disebut 11 kali dari 15 studi, komitmen manajemen puncak 10 kali, dan dukungan manajemen yang kurang 7 kali. Bagian _Conclusion_ menyebut budaya sebagai masalah yang paling berpotensi muncul @putrianasari2024[hlm. 503]. Dari sisi orang, kolaborasi dan komunikasi bermasalah di 7 studi, resistensi terhadap perubahan 6 studi, dan anggota tim yang mementingkan tujuan sendiri 3 studi @putrianasari2024[hlm. 500]. Polanya jelas: hambatan adopsi lebih banyak soal organisasi dan orang, bukan soal alat.

Studi kasus menguatkan pola itu. Maulana dan Raharjo @maulana2021[hlm. 7] mencatat _stakeholder_ yang belum paham Scrum, pola pikir _waterfall_, permintaan tambahan di tengah sprint, integrasi dengan aplikasi lama, kontrak vendor, dan rotasi anggota _tribe_. Ozierańska dkk. @ozieranska2016[hlm. 85–86] menemukan kompetensi anggota yang terpisah-pisah dan ketersediaan yang cuma _part-time_ (50%, 25%, bahkan 10%). Mereka juga menyorot disiplin rapat yang rendah (kehadiran _Daily Scrum_ baru lewat 80% pada sprint keempat), Scrum Master yang hanya tersedia 50% waktu kerja, dan pelatihan Scrum yang dinilai wajib @ozieranska2016[hlm. 87–89]. Faktor lingkungan juga mengganggu: rapat organisasi bentrok dengan _Scrum events_, jadwal yang kaku, dependensi antar tim, dan komunikasi ke _customer_ yang terbatas @ozieranska2016[hlm. 91–93].

== Faktor keberhasilan

Faktor keberhasilan yang dilaporkan hampir selalu kebalikan dari hambatan tadi. Putrianasari dkk. @putrianasari2024[hlm. 502–503] menempatkan komitmen dan dukungan manajemen puncak sebagai kunci, ditambah definisi sukses yang jelas, kesadaran akan batas kemampuan organisasi, dan praktik agile yang selaras dengan nilai bisnis.

Maulana dan Raharjo @maulana2021[hlm. 8–9] memetakan hambatan ke CSF dan praktik terbaik: _workshop_ untuk menyusun _product backlog_ dan visi produk, mengundang _stakeholder_ ke rapat Scrum, estimasi bersama, spesifikasi produk yang lengkap, aturan rapat yang dipatuhi, teknik prioritas _backlog_, visualisasi dependensi, _continuous integration_, komposisi tim yang stabil, anggota yang tersedia penuh, dan _team building_. Perlu dicatat, kolom CSF di tabel mereka mengutip literatur lain, jadi bukan murni temuan lapangan. Ozierańska dkk. @ozieranska2016[hlm. 85, 89] menambahkan tim kecil yang bekerja berdekatan, kompetensi yang saling melengkapi, Scrum Master yang berkomitmen, Product Owner yang kompeten, dan pelatihan untuk seluruh tim.

Wan dkk. @wan2013[hlm. 63] merumuskan tiga CSF: proses manajemen proyek yang eksplisit dengan tim _self-managing_, kapabilitas pengembangan dan rilis agile yang profesional, serta organisasi pembelajar. Sementara itu Hron dan Obwegeser @hron2022[hlm. 5–6] menunjukkan bahwa adaptasi Scrum memang lazim, dengan sembilan tujuan dan tujuh strategi modifikasi. Bacaan praktisnya: cocok atau tidaknya metode dengan konteks lebih menentukan daripada patuh harfiah pada resep Scrum.

== Manfaat

Wan dkk. @wan2013[hlm. 62] melaporkan persepsi kenaikan _cooperation ability_ 81%, _productive efficiency_ 68%, _adaptability_ 63%, _responsibility_ 62%, dan _teamwork_ 52%. Abstraknya juga menyebut biaya turun, _time-to-market_ lebih cepat, kepuasan pelanggan naik, proses lebih transparan, dan hasil lebih mudah diprediksi @wan2013[hlm. 59]. Masalahnya, angka itu datang dari 40 responden di lima perusahaan, tanpa kelompok pembanding dan tanpa uji statistik. Jadi yang terbaca adalah persepsi responden, bukan bukti Scrum menyebabkan kinerja naik. Artikel lain dalam kumpulan ini tidak mengukur manfaat sama sekali, sehingga klaimnya belum bisa digeneralisasi.

== Keterbatasan

Hron dan Obwegeser @hron2022[hlm. 2] menyebut Scrum dirancang untuk tim kecil yang bekerja di lokasi yang sama, dengan asumsi _customer_ tersedia untuk sering berinteraksi. Asumsi itu sulit dipenuhi dalam praktik, jadi adaptasi hampir tidak terhindarkan @hron2022[hlm. 5–6]. Di tingkat adopsi, Putrianasari dkk. @putrianasari2024[hlm. 502] melihat organisasi kecil sering meniru seluruh proses pengembangan tanpa menyesuaikan praktik dengan proyeknya; masalah _agile practices customizing_ ini muncul di 7 studi.

Keterbatasan bukti juga perlu diakui. Ozierańska dkk. @ozieranska2016[hlm. 94] menyebut studinya _single case study_; Wan dkk. @wan2013[hlm. 62–63] hanya satu perusahaan dan bersandar pada survei persepsi; Hron dan Obwegeser @hron2022[hlm. 4–6] fokus pada adaptasi, bukan hubungan praktik dengan kinerja; Putrianasari dkk. @putrianasari2024[hlm. 495] melakukan SLR tetapi khusus organisasi kecil.

= Sintesis

Ada tiga pola yang muncul. Pertama, faktor manusia dan organisasi mendominasi. Di SLR Putrianasari dkk. @putrianasari2024[hlm. 501], budaya, komitmen manajemen, dan dukungan manajemen ada di urutan atas, sedangkan faktor teknis seperti _tools_ dan _tracking_ masing-masing cuma muncul di tiga studi. Ozierańska dkk. @ozieranska2016[hlm. 93–94] juga menempatkan faktor tim, psikologis, dan lingkungan sebagai penentu, sementara faktor teknologi hanya dua. Bukan berarti _tools_ tidak penting, hanya saja di kasus-kasus ini bukan itu penghambat utamanya.

Kedua, hambatan dan CSF saling bercermin. Ketika _stakeholder_ tidak paham Scrum, CSF-nya komunikasi dan _workshop backlog_; ketika anggota tim _part-time_, CSF-nya ketersediaan penuh dan tim yang stabil; ketika Scrum Master cuma 50%, CSF-nya komitmen penuh dan pemahaman peran. Ini berguna secara praktis: daftar hambatan bisa dipakai sebagai diagnosis, lalu dipilih CSF yang relevan, bukan semua praktik terbaik ditelan sekaligus.

Ketiga, bukti manfaat lebih tipis daripada bukti hambatan dan CSF. Hanya Wan dkk. @wan2013[hlm. 62] yang memberi angka, dan itu pun persepsi. Literatur dalam sampel ini lebih kuat menjelaskan kenapa implementasi gagal atau berhasil daripada membuktikan Scrum menaikkan kinerja. Studi longitudinal dengan pembanding atau pengukuran sebelum-sesudah masih dibutuhkan.

Implikasi praktisnya, adopsi Scrum lebih tepat dilihat sebagai perubahan organisasi daripada ganti metode. Diagnosisnya perlu menyentuh budaya kerja, komitmen manajemen, keterlibatan _stakeholder_, stabilitas tim, dan kesiapan memberi ruang bagi _Scrum events_. Tanpa itu, Scrum cuma jalan sebagai ritual.

= Kesimpulan

Dari lima artikel, tantangan implementasi Scrum berpusat pada budaya organisasi, komitmen manajemen, kolaborasi dengan _stakeholder_, stabilitas tim, kompetensi Scrum Master dan Product Owner, serta struktur organisasi yang kaku. CSF-nya hampir selalu kebalikan dari hambatan itu, ditambah proses manajemen yang eksplisit, tim _self-managing_, pembelajaran organisasi, dan penyesuaian praktik dengan konteks. Manfaat yang dilaporkan masih sebatas persepsi responden. Keterbatasan Scrum ada pada asumsi tim kecil, _co-located_, dan _customer_ yang selalu tersedia, plus kebiasaan organisasi menyalin praktik tanpa menyesuaikannya.

#pagebreak()
#bibliography("references.yaml", style: "ieee", title: [Daftar Pustaka])

#pagebreak()
#set heading(numbering: none)
= Lampiran A: Bukti Screenshot Artikel

Gambar-gambar berikut adalah potongan halaman PDF asli artikel. Nomor halaman yang ditulis mengikuti halaman tercetak artikel, bukan urutan halaman berkas PDF.

#figure(
  image("assets/crop/ev_putrianasari_501.local.png", width: 100%),
  caption: [Putrianasari dkk. (2024, hlm. 501), Tabel 8. Baris _Cultural issues_ menunjukkan angka 11 dan _Top management commitment_ 10 — dasar temuan hambatan organisasi.],
) <fig:putri501>

#figure(
  image("assets/crop/ev_maulana_7.local.png", width: 90%),
  caption: [Maulana dan Raharjo (2021, hlm. 7), bagian 4.1. Dua paragraf setelah judul bagian memuat hambatan pengetahuan _stakeholder_, integrasi aplikasi, _change request_, vendor, dan rotasi anggota _tribe_.],
) <fig:maulana7>

#figure(
  image("assets/crop/ev_ozieranska_85.local.png", width: 85%),
  caption: [Ozierańska dkk. (2016, hlm. 85), bagian 3.2.1. Faktor komposisi tim: jumlah anggota, kompetensi yang terpisah, dan ketersediaan _part-time_; rincian persentasenya ada di hlm. 86.],
) <fig:oz85>

#figure(
  image("assets/crop/ev_maulana_8.local.png", width: 90%),
  caption: [Maulana dan Raharjo (2021, hlm. 8), bagian 4.3 dan Tabel 3. Tabel memetakan hambatan ke CSF dan praktik terbaik.],
) <fig:maulana8>

#figure(
  image("assets/crop/ev_ozieranska_89.local.png", width: 85%),
  caption: [Ozierańska dkk. (2016, hlm. 89), bagian 3.2.3. Scrum Master hanya tersedia 50% waktu kerja dan pelatihan Scrum disebut _indispensable_.],
) <fig:oz89>

#figure(
  image("assets/crop/ev_ozieranska_92.local.png", width: 90%),
  caption: [Ozierańska dkk. (2016, hlm. 92), bagian 3.2.4. Komunikasi _customer_ yang terbatas dan dependensi antar tim sebagai faktor lingkungan yang negatif.],
) <fig:oz92>

#figure(
  image("assets/crop/ev_wan_62.local.png", width: 90%),
  caption: [Wan dkk. (2013, hlm. 62), bagian 4.3 dan Tabel 1. Persentase adalah persepsi responden terhadap perubahan setelah menjalankan Scrum.],
) <fig:wan62>

#figure(
  image("assets/crop/ev_hron_2.local.png", width: 60%),
  caption: [Hron dan Obwegeser (2022, hlm. 2), bagian 3. Paragraf terakhir menyebut asumsi ketersediaan _customer_ yang “can be difficult to achieve in practice”.],
) <fig:hron2>

#pagebreak()
= Lampiran B: Penggunaan AI dan Validasi

== Prompt dan peran AI

Laporan ini disusun dengan bantuan asisten AI. Prompt awal yang dipakai:

#quote(block: true, attribution: [Prompt pengguna])[
  Bantu saya mengerjakan TASK.local.md, keluaran berupa laporan main.typ dengan referensi/bibliography references.yaml. Cari 4–6 artikel ilmiah (open access, full text tersedia) tentang tantangan, benefit, atau critical success factors implementasi Scrum. Utamakan systematic literature review atau studi empiris. Untuk setiap artikel beri: judul, penulis, tahun, venue, URL/DOI. Untuk setiap temuan beri: kategori, parafrase singkat, dan nomor halaman + nama bagian tempat temuan itu ada. Jangan mengarang. Kalau tidak yakin, tulis “tidak terverifikasi”.
]

AI membantu memilih kandidat dari koleksi PDF, mengekstrak metadata, membaca bagian hasil, dan menyusun draf awal. Keputusan akhir soal artikel yang dipakai, nomor halaman, dan rumusan temuan tetap diperiksa ulang terhadap PDF aslinya.

#figure(
  image("assets/screenshot_20261101_213733-annotated.local.png", width: 100%),
  caption: [Percakapan dengan AI, bagian prompt dan awal pengerjaan.],
) <fig:prompt>

#figure(
  image("assets/screenshot_20261101_213733-annotated_2.local.png", width: 100%),
  caption: [Percakapan dengan AI, bagian jawaban dan ringkasan pemeriksaan yang dilakukan.],
) <fig:jawaban>

Satu catatan kecil untuk pembaca: tangkapan layar di atas berasal dari draf pertama yang jumlah halamannya masih 15. Versi final sedikit lebih pendek karena matriks temuan dipindahkan ke badan laporan.

== Proses validasi

Validasi dilakukan dalam lima langkah. Pertama, tiap DOI dicek lewat OpenAlex untuk memastikan judul, penulis, tahun, venue, dan status akses terbuka. Kedua, tiap klaim dicocokkan ke halaman dan bagian pada PDF lengkap; nomor halaman yang dikutip adalah halaman tercetak. Ketiga, potongan gambar di Lampiran A diambil langsung dari halaman PDF yang bersangkutan. Keempat, metadata di Tabel 1 dan daftar pustaka dibandingkan dengan header artikel dan catatan DOI. Kelima, klaim yang tidak bisa dilacak ke halaman tertentu tidak dimasukkan.

== Koreksi yang dilakukan

Beberapa hal dikoreksi sebelum masuk laporan. Tahun Hron dan Obwegeser semula terbaca 2021 dari metadata _online first_, padahal header jurnal menunjukkan volume 183 (2022), jadi sitasi memakai 2022. Nomor halaman metode Putrianasari dkk. semula tertulis “hlm. 4–5” karena tercampur nomor halaman berkas PDF; setelah dicek, angka 9.070 publikasi dan 15 studi terpilih ada di hlm. 499–500. Angka 84% kegagalan adopsi di hlm. 495 Putrianasari dkk. tidak dipakai karena itu kutipan sekunder dari Skala (2019). Klaim manfaat Wan dkk. juga dibatasi: angka 68% berasal dari persepsi 40 responden, tanpa kelompok pembanding, jadi tidak diubah menjadi klaim sebab-akibat.
