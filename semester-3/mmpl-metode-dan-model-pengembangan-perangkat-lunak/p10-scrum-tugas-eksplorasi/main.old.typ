#set document(title: "Menjalankan Scrum di Organisasi Nyata")
#set page(
  paper: "a4",
  margin: (top: 2.2cm, bottom: 2.2cm, left: 2.4cm, right: 2.4cm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "id")
#set par(justify: true, leading: 0.72em, spacing: 0.85em)
#set heading(numbering: "1.")
#show heading.where(level: 1): set text(size: 13pt)
#show heading.where(level: 1): set block(above: 1.2em, below: 0.55em)
#show heading.where(level: 2): set text(size: 11.5pt)
#show heading.where(level: 2): set block(above: 0.9em, below: 0.45em)
#show link: set text(fill: rgb("#1f4e79"))
#set figure(supplement: [Gambar])
#show figure.where(kind: table): set figure(supplement: [Tabel])
#show figure.where(kind: table): set text(size: 8.1pt)
#show figure.where(kind: image): set text(size: 9pt)
#show bibliography: set text(size: 9pt)
#show bibliography: set par(leading: 0.65em)

#align(center)[
  #text(size: 9pt, fill: luma(90))[LAPORAN TUGAS INDIVIDU]
  #v(0.35em)
  #text(size: 17pt, weight: "bold")[Menjalankan Scrum di Organisasi Nyata]
  #v(0.2em)
  #text(size: 12pt)[Tantangan, Faktor Keberhasilan, Manfaat, dan Limitasi]
  #v(0.55em)
  #text(
    size: 9.5pt,
    fill: luma(70),
  )[Eksplorasi literatur atas dua _systematic review_ dan tiga studi empiris]
]
#v(0.7em)
#align(center)[#line(length: 32%, stroke: 0.5pt + luma(150))]
#v(0.7em)

= Pendahuluan

Scrum termasuk kerangka kerja agile yang paling sering dibahas dalam literatur. #cite(<hron2022>, form: "prose", supplement: [hlm. 1]) menyebut Scrum sebagai metodologi agile yang paling populer, sedangkan #cite(<putrianasari2024>, form: "prose", supplement: [hlm. 1]) menunjukkan bahwa adopsinya tidak selalu berhasil. Kesenjangan antara popularitas Scrum dan hasil implementasinya itulah yang menjadi titik berangkat laporan ini.

Laporan ini menjawab empat pertanyaan: tantangan dan _barrier_ apa yang dilaporkan, _critical success factor_ (CSF) apa yang muncul, _benefit_ apa yang diklaim, dan limitasi apa yang melekat pada Scrum atau pada cara ia diterapkan. Cakupan dibatasi pada implementasi Scrum dalam pengembangan perangkat lunak, dengan bukti dari dua _systematic literature review_ (SLR) dan tiga studi empiris.

= Artikel dan Metode

Lima artikel dipilih dari koleksi PDF yang tersedia. Kriteria seleksinya: membahas implementasi Scrum dalam pengembangan perangkat lunak; membahas setidaknya satu dari tantangan, _barrier_, CSF, _benefit_, atau limitasi; berupa SLR atau studi empiris; serta tersedia dalam teks lengkap dan dapat diakses terbuka. Status akses dan metadata dicek melalui OpenAlex dan halaman DOI. Rentang publikasi 2013–2024; tahun tidak dibatasi secara ketat karena studi empiris yang relevan tidak selalu baru. Profil kelima artikel disajikan pada Tabel 1.

#figure(
  table(
    columns: (0.6cm, 4.9cm, 3.2cm, 5.2cm, 2.3cm),
    inset: 3.5pt,
    align: (center, left, left, left, left),
    table.header([*No*], [*Artikel*], [*Venue*], [*DOI dan akses*], [*Jenis*]),
    table.hline(stroke: 0.8pt),
    [1],
    [Putrianasari dkk. (2024). _Problems in the Adoption of Agile-Scrum Software Development Process in Small Organization: A Systematic Literature Review_],
    [Sinkron: Jurnal dan Penelitian Teknik Informatika, 9(1), 495–503],
    [#link("https://doi.org/10.33395/sinkron.v9i1.13271")[10.33395/sinkron.v9i1.13271] (gold OA)],
    [SLR, 15 studi],
    [2],
    [Maulana & Raharjo (2021). _Identification of Challenges, Critical Success Factors, and Best Practices of Scrum Implementation: An Indonesia Telecommunication Company Case Study_],
    [Journal of Physics: Conference Series, 1811(1), 012120],
    [#link("https://doi.org/10.1088/1742-6596/1811/1/012120")[10.1088/1742-6596/1811/1/012120] (diamond OA)],
    [Studi kasus dan SLR],
    [3],
    [Ozierańska dkk. (2016). _The critical factors of Scrum implementation in IT project – the case study_],
    [Journal of Economics and Management, 25(3), 79–97],
    [#link("https://doi.org/10.22367/jem.2016.25.06")[10.22367/jem.2016.25.06] (diamond OA)],
    [Studi kasus],
    [4],
    [Wan dkk. (2013). _Case Study on Critical Success Factors of Running Scrum_],
    [Journal of Software Engineering and Applications, 6(2), 59–64],
    [#link("https://doi.org/10.4236/jsea.2013.62010")[10.4236/jsea.2013.62010] (hybrid OA)],
    [Studi kasus dan survei],
    [5],
    [Hron & Obwegeser (2022). _Why and how is Scrum being adapted in practice: A systematic review_],
    [Journal of Systems and Software, 183, 111110],
    [#link("https://doi.org/10.1016/j.jss.2021.111110")[10.1016/j.jss.2021.111110] (green OA)],
    [SLR, 925 studi],
    table.hline(stroke: 0.5pt),
  ),
  caption: [Artikel yang digunakan. Status akses dicek melalui OpenAlex dan halaman DOI.],
) <tab:artikel>

Hron dan Obwegeser berstatus green OA: versi penerbit berbayar, tetapi naskah yang diterima tersedia di repositori Aarhus University. Empat artikel lainnya tersedia langsung dari penerbit.

Dua artikel merupakan SLR. #cite(<putrianasari2024>, form: "prose", supplement: [hlm. 4–5]) menyaring 9.070 publikasi menjadi 15 studi dan berfokus pada organisasi kecil. #cite(<hron2022>, form: "prose", supplement: [hlm. 3–4]) menyaring 3.145 publikasi menjadi 925 studi dan berfokus pada adaptasi Scrum. Tiga artikel lainnya adalah studi empiris. #cite(<maulana2021>, form: "prose", supplement: [hlm. 4–6]) meneliti perusahaan telekomunikasi Indonesia yang bertransisi dari _waterfall_ ke Scrum, dengan wawancara, observasi, data _dashboard_ tujuh sprint, dan SLR 33 studi. #cite(<ozieranska2016>, form: "prose", supplement: [hlm. 83]) mengamati sebuah perusahaan IT Prancis selama empat sprint melalui observasi partisipatif. #cite(<wan2013>, form: "prose", supplement: [hlm. 62]) mempelajari J group, melibatkan 50 proyek Scrum dan 600 orang, lalu menambahkan survei terhadap 40 responden.

= Temuan

Rincian setiap temuan, termasuk kategori, parafrase, halaman, dan nama bagian, disajikan pada Tabel 2 di Lampiran A. Bagian ini membahas pola utamanya.

== Tantangan dan _barrier_

#cite(<putrianasari2024>, form: "prose", supplement: [hlm. 501]) menemukan bahwa dari 15 studi yang disintesiskan, _cultural issues_ disebut 11 kali, _top management commitment_ 10 kali, dan _inadequate management support_ 7 kali. Pada bagian _Conclusion_, _cultural issues_ disebut sebagai masalah yang paling berpotensi muncul @putrianasari2024[hlm. 503]. Masalah pada dimensi _people_ juga muncul: kolaborasi dan komunikasi (7 studi), resistensi terhadap perubahan (6), serta tujuan individu (3). Angka-angka ini menunjukkan bahwa hambatan adopsi lebih banyak bersifat organisasi dan sosial daripada teknis.

Studi kasus memperkuat pola tersebut. #cite(<maulana2021>, form: "prose", supplement: [hlm. 7]) mencatat rendahnya pengetahuan _stakeholder_, mental model _waterfall_, permintaan tambahan di tengah sprint, integrasi dengan aplikasi lama dan vendor, serta rotasi anggota _tribe_. #cite(<ozieranska2016>, form: "prose", supplement: [hlm. 85–86]) menemukan bahwa kompetensi yang terpisah dan ketersediaan _part-time_ melemahkan tim. Pada halaman 87–89, disiplin rapat rendah, Scrum Master yang hanya tersedia 50% waktu, dan pelatihan Scrum yang dinilai _indispensable_ juga menjadi catatan. Faktor lingkungan, seperti rapat organisasi yang bentrok, jadwal yang kaku, dependensi antar tim, dan komunikasi _customer_ yang terbatas, memberi dampak negatif @ozieranska2016[hlm. 91–93].

== _Critical success factor_

CSF sebagian besar merupakan cerminan terbalik dari hambatan di atas. #cite(<putrianasari2024>, form: "prose", supplement: [hlm. 502–503]) menempatkan komitmen manajemen puncak dan dukungan manajemen sebagai faktor kunci, serta menekankan perlunya kejelasan definisi keberhasilan, penilaian keterbatasan organisasi, dan keselarasan praktik agile dengan nilai bisnis.

#cite(<maulana2021>, form: "prose", supplement: [hlm. 8–9]) memetakan hambatan ke CSF dan praktik terbaik: _workshop_ untuk menyusun _product backlog_ dan visi produk, mengundang _stakeholder_ ke rapat Scrum, estimasi bersama, spesifikasi produk yang lengkap, aturan rapat yang dipatuhi, teknik prioritas _backlog_, visualisasi dependensi, _continuous integration_, komposisi tim yang stabil, anggota yang tersedia penuh, dan _team building_. #cite(<ozieranska2016>, form: "prose", supplement: [hlm. 85, 89]) menambahkan tim kecil yang bekerja berdekatan, kompetensi yang saling melengkapi, Scrum Master yang berkomitmen, Product Owner yang kompeten, dan pelatihan untuk seluruh tim.

#cite(<wan2013>, form: "prose", supplement: [hlm. 63]) merumuskan tiga CSF: proses manajemen proyek yang eksplisit disertai tim _self-managing_, kapabilitas pengembangan dan rilis agile yang profesional, serta organisasi pembelajar. #cite(<hron2022>, form: "prose", supplement: [hlm. 5–6]) menunjukkan bahwa adaptasi Scrum lazim terjadi, dengan sembilan tujuan dan tujuh strategi modifikasi. Temuan itu bisa dibaca sebagai implikasi bahwa kesesuaian antara metode dan konteks lebih penting daripada kepatuhan literal pada resep Scrum.

== _Benefit_

#cite(<wan2013>, form: "prose", supplement: [hlm. 62]) melaporkan peningkatan persepsi pada _cooperation ability_ (81%), _productive efficiency_ (68%), _adaptability_ (63%), _responsibility_ (62%), dan _teamwork_ (52%). Abstrak artikel juga menyebut penurunan biaya, percepatan _time-to-market_, peningkatan kepuasan pelanggan, transparansi proses, dan prediktabilitas yang lebih tinggi @wan2013[hlm. 59]. Angka-angka itu berasal dari 40 responden di lima perusahaan; artikel tidak melaporkan kelompok pembanding atau uji statistik. Karena itu, angka tersebut menunjukkan persepsi responden, bukan efek kausal Scrum. Studi lain dalam kumpulan ini tidak mengukur _benefit_, sehingga klaim manfaat belum bisa digeneralisasi.

== Limitasi

#cite(<hron2022>, form: "prose", supplement: [hlm. 2]) menyebut Scrum dirancang untuk tim kecil yang bekerja di lokasi yang sama, dengan asumsi _customer_ tersedia untuk interaksi sering. Asumsi itu sulit dipenuhi dalam praktik, sehingga adaptasi hampir tidak terhindarkan @hron2022[hlm. 5–6]. Pada tingkat adopsi, #cite(<putrianasari2024>, form: "prose", supplement: [hlm. 502]) mencatat bahwa organisasi kecil sering menerapkan seluruh proses pengembangan tanpa menyesuaikan praktik dengan proyeknya; _agile practices customizing_ muncul di tujuh studi.

Keterbatasan bukti juga perlu disebut. #cite(<ozieranska2016>, form: "prose", supplement: [hlm. 94]) mengakui bahwa studi mereka adalah _single case study_. #cite(<wan2013>, form: "prose", supplement: [hlm. 62–63]) hanya meneliti satu perusahaan dan mengandalkan survei persepsi. #cite(<hron2022>, form: "prose", supplement: [hlm. 4–6]) memiliki sampel besar, tetapi fokusnya pada adaptasi, bukan pada hubungan antara praktik Scrum dan kinerja. #cite(<putrianasari2024>, form: "prose", supplement: [hlm. 1]) melakukan SLR, tetapi cakupannya spesifik pada organisasi kecil.

= Sintesis

Ada tiga pola yang muncul dari lima artikel. Pertama, faktor manusia dan organisasi mendominasi. Di SLR #cite(<putrianasari2024>, form: "prose", supplement: [hlm. 501]), _cultural issues_, komitmen manajemen, dan dukungan manajemen menempati urutan teratas; faktor teknis seperti _tools_ dan _tracking_ hanya muncul tiga kali. Studi kasus #cite(<ozieranska2016>, form: "prose", supplement: [hlm. 93–94]) juga menempatkan faktor tim, psikologis, dan lingkungan sebagai penentu, sementara faktor teknologi hanya dua. Ini bukan berarti _tools_ tidak penting, tetapi _tools_ bukan hambatan utama dalam kasus-kasus ini.

Kedua, hambatan dan CSF saling mencerminkan. Ketika _stakeholder_ tidak tahu Scrum, CSF-nya adalah komunikasi dan _workshop backlog_; ketika anggota tim _part-time_, CSF-nya adalah ketersediaan penuh dan komposisi tim yang stabil; ketika Scrum Master hanya 50%, CSF-nya adalah komitmen penuh dan pemahaman peran. Pola ini berguna secara praktis: organisasi bisa memakai daftar hambatan sebagai diagnosis, lalu mencari CSF yang sesuai, bukan menerapkan semua praktik terbaik sekaligus.

Ketiga, bukti _benefit_ lebih tipis daripada bukti hambatan dan CSF. Hanya #cite(<wan2013>, form: "prose", supplement: [hlm. 62]) yang melaporkan angka manfaat, dan itu pun berbentuk persepsi. Literatur dalam sampel ini lebih kuat menjelaskan apa yang membuat implementasi gagal atau berhasil daripada membuktikan bahwa Scrum menghasilkan kinerja lebih tinggi. Kesenjangan ini penting untuk penelitian berikutnya: studi longitudinal dengan pembanding, atau pengukuran sebelum-sesudah, masih dibutuhkan.

Implikasi praktisnya: adopsi Scrum sebaiknya diperlakukan sebagai perubahan organisasi, bukan sekadar pergantian metode. Diagnosis awal perlu mencakup budaya, komitmen manajemen, keterlibatan _stakeholder_, stabilitas tim, kompetensi peran, dan kesiapan organisasi untuk memberi ruang pada _Scrum events_. Tanpa itu, Scrum bisa berjalan secara ritual tetapi tidak menghasilkan manfaat yang dijanjikan.

= Kesimpulan

Lima artikel yang ditelaah menunjukkan bahwa tantangan implementasi Scrum berpusat pada budaya organisasi, komitmen manajemen, kolaborasi _stakeholder_, komposisi dan stabilitas tim, kompetensi Scrum Master dan Product Owner, serta struktur organisasi yang kaku. CSF yang dilaporkan sebagian besar merupakan kebalikan dari hambatan tersebut, ditambah proses manajemen yang eksplisit, tim _self-managing_, pembelajaran organisasi, dan penyesuaian praktik dengan konteks. _Benefit_ yang dilaporkan, terutama peningkatan produktivitas dan kerja sama, menjanjikan tetapi masih terbatas pada persepsi responden. Limitasi Scrum terletak pada asumsinya tentang tim kecil, _co-located_, dan _customer_ yang tersedia, serta pada kecenderungan organisasi menyalin praktik tanpa menyesuaikannya.

#pagebreak()
#bibliography("references.yaml", style: "apa", title: [Daftar Pustaka])

#pagebreak()
#set heading(numbering: none)
= Lampiran A: Matriks Temuan

Tabel berikut memuat setiap temuan yang digunakan di badan laporan, lengkap dengan kategori, parafrase, sumber, nomor halaman tercetak, dan nama bagian. Satu temuan dapat berasal dari lebih dari satu halaman.

#figure(
  table(
    columns: (0.55cm, 1.75cm, 6.2cm, 2.7cm, 5.0cm),
    inset: 3pt,
    align: (center, left, left, left, left),
    table.header(
      [*No*],
      [*Kategori*],
      [*Temuan (parafrase)*],
      [*Sumber*],
      [*Halaman dan bagian*],
    ),
    table.hline(stroke: 0.8pt),
    [1], [Barrier],
    [_Cultural issues_ disebut 11 kali, _top management commitment_ 10 kali, dan _inadequate management support_ 7 kali; budaya disebut sebagai masalah paling berpotensi.],
    [Putrianasari dkk. 2024],
    [hlm. 501, Tabel 8; hlm. 503, _Conclusion_],
    [2], [Barrier],
    [Kolaborasi dan komunikasi kurang (7 studi), resistensi perubahan (6), tujuan individu (3), rotasi anggota tanpa pola.],
    [Putrianasari dkk. 2024],
    [hlm. 501, bagian _People_],
    [3], [Barrier],
    [Pengetahuan _stakeholder_ rendah, mental model _waterfall_, permintaan tambahan di tengah sprint menunda jadwal.],
    [Maulana & Raharjo 2021],
    [hlm. 7, bagian 4.1],
    [4], [Barrier],
    [Integrasi aplikasi pendukung dan _legacy_ memerlukan _change request_ lama; kontrak vendor habis; rotasi _tribe_ memperlambat alih pengetahuan.],
    [Maulana & Raharjo 2021],
    [hlm. 7, bagian 4.1],
    [5], [Barrier],
    [Kompetensi anggota terpisah-pisah (hanya dua yang mirip 20%), ketersediaan _part-time_ 50%/25%/10%, kerja jarak jauh menurunkan partisipasi rapat.],
    [Ozierańska dkk. 2016],
    [hlm. 85–86, bagian 3.2.1],
    [6], [Barrier],
    [Kehadiran _Daily Scrum_ baru melewati 80% pada sprint ke-4; Scrum Master hanya 50% waktu; Product Owner harus kompeten; pelatihan Scrum dinilai _indispensable_.],
    [Ozierańska dkk. 2016],
    [hlm. 87–89, bagian 3.2.2–3.2.3],
    [7], [Barrier],
    [Rapat organisasi bentrok dengan _Scrum events_, jadwal kaku, tidak ada prosedur tugas tambahan, dependensi antar tim, komunikasi _customer_ terbatas.],
    [Ozierańska dkk. 2016],
    [hlm. 91–93, bagian 3.2.4],
    [8], [CSF],
    [Komitmen manajemen puncak, dukungan manajemen, definisi sukses, keselarasan praktik dengan nilai bisnis.],
    [Putrianasari dkk. 2024],
    [hlm. 502–503, bagian _Organization_ dan _Conclusion_],
    [9], [CSF],
    [_Workshop_ backlog dan visi, undang _stakeholder_, estimasi bersama, spesifikasi lengkap, aturan rapat, prioritas, visualisasi dependensi, _continuous integration_, tim stabil, _team building_.],
    [Maulana & Raharjo 2021],
    [hlm. 8–9, Tabel 3; hlm. 9, bagian 4.3 dan 5],
    [10], [CSF],
    [Tim kecil _co-located_, kompetensi saling melengkapi, ketersediaan penuh, Scrum Master berkomitmen, Product Owner kompeten, pelatihan.],
    [Ozierańska dkk. 2016],
    [hlm. 85 dan 89, bagian 3.2.1 dan 3.2.3],
    [11], [CSF],
    [Proses manajemen eksplisit dan tim _self-managing_, kapabilitas _agile development/release_, organisasi pembelajar.],
    [Wan dkk. 2013],
    [hlm. 61–63, bagian 4.2 dan 4.4],
    [12], [Benefit],
    [_Cooperation_ +81%, produktivitas +68%, _adaptability_ +63%, _responsibility_ +62%, _teamwork_ +52% (persepsi responden).],
    [Wan dkk. 2013],
    [hlm. 62, Tabel 1],
    [13], [Benefit],
    [Penurunan biaya, percepatan _time-to-market_, kepuasan pelanggan, transparansi, prediktabilitas.],
    [Wan dkk. 2013],
    [hlm. 59, _Abstract_],
    [14], [Limitasi],
    [Scrum dirancang untuk tim kecil _co-located_; asumsi _customer_ tersedia untuk interaksi sering sulit dipenuhi.],
    [Hron & Obwegeser 2022],
    [hlm. 2, bagian 3],
    [15], [Limitasi],
    [Adaptasi lazim: sembilan tujuan dan tujuh strategi modifikasi; Scrum bukan templat universal.],
    [Hron & Obwegeser 2022],
    [hlm. 5–6, bagian 6],
    [16], [Limitasi],
    [Organisasi menyalin seluruh proses tanpa menyesuaikan praktik dengan proyek; _agile practices customizing_ muncul di 7 studi.],
    [Putrianasari dkk. 2024],
    [hlm. 502, bagian _Process_],
    table.hline(stroke: 0.5pt),
  ),
  caption: [Matriks temuan: kategori, parafrase, sumber, halaman, dan bagian.],
) <tab:matriks>

#pagebreak()
= Lampiran B: Bukti Halaman Pendukung

Gambar-gambar berikut adalah potongan halaman PDF artikel yang mendukung temuan. Nomor halaman mengikuti halaman tercetak pada artikel, bukan urutan halaman PDF. Gambar 1–3 mendukung temuan tantangan; Gambar 4–5 mendukung CSF; Gambar 6–7 mendukung _benefit_ dan limitasi; Gambar 8 mendukung temuan tantangan pada faktor lingkungan. Setiap gambar ditampilkan dalam ukuran besar agar teks artikel tetap terbaca.

#figure(
  image("assets/ev_putrianasari_501.local.png", width: 92%),
  caption: [Putrianasari dkk. (2024, hlm. 501), Tabel 8 dan bagian _People_. Angka 11 pada baris _Cultural issues_ adalah jumlah studi yang melaporkan masalah tersebut; baris _Top management commitment_ menunjukkan angka 10.],
) <fig:putri501>

#figure(
  image("assets/ev_maulana_7.local.png", width: 92%),
  caption: [Maulana dan Raharjo (2021, hlm. 7), bagian 4.1. Dua paragraf setelah judul bagian memuat hambatan pengetahuan _stakeholder_, integrasi aplikasi, _change request_, vendor, dan rotasi anggota _tribe_.],
) <fig:maulana7>

#figure(
  image("assets/ev_ozieranska_85.local.png", width: 88%),
  caption: [Ozierańska dkk. (2016, hlm. 85), bagian 3.2.1. Tiga faktor komposisi tim: jumlah anggota kecil, kompetensi yang terpisah, dan ketersediaan _part-time_.],
) <fig:oz85>

#figure(
  image("assets/ev_maulana_8.local.png", width: 88%),
  caption: [Maulana dan Raharjo (2021, hlm. 8), bagian 4.3 dan Tabel 3. Tabel memetakan hambatan ke CSF dan praktik terbaik.],
) <fig:maulana8>

#figure(
  image("assets/ev_ozieranska_89.local.png", width: 88%),
  caption: [Ozierańska dkk. (2016, hlm. 89), bagian 3.2.3. Scrum Master hanya tersedia 50% waktu kerja; pelatihan Scrum disebut _indispensable_.],
) <fig:oz89>

#figure(
  image("assets/ev_wan_62.local.png", width: 70%),
  caption: [Wan dkk. (2013, hlm. 62), bagian 4.3 dan Tabel 1. Persentase adalah persepsi responden terhadap perubahan setelah menjalankan Scrum.],
) <fig:wan62>

#figure(
  image("assets/ev_hron_2.local.png", width: 52%),
  caption: [Hron dan Obwegeser (2022, hlm. 2), bagian 3. Paragraf terakhir menyebut asumsi ketersediaan _customer_ yang “can be difficult to achieve in practice”.],
) <fig:hron2>

#figure(
  image("assets/ev_ozieranska_92.local.png", width: 92%),
  caption: [Ozierańska dkk. (2016, hlm. 92), bagian 3.2.4. Komunikasi _customer_ terbatas dan dependensi antar tim dilaporkan sebagai faktor lingkungan yang negatif.],
) <fig:oz92>

#pagebreak()
= Lampiran C: Penggunaan AI dan Validasi

== Prompt dan peran AI

Laporan ini disusun dengan bantuan asisten AI Buffy (Freebuff). Prompt awal yang digunakan adalah:

#quote(block: true, attribution: [Prompt pengguna])[
  Bantu saya mengerjakan TASK.local.md, keluaran berupa laporan main.typ dengan referensi/bibliography references.yaml. Cari 4–6 artikel ilmiah (open access, full text tersedia) tentang tantangan, benefit, atau critical success factors implementasi Scrum. Utamakan systematic literature review atau studi empiris. Untuk setiap artikel beri: judul, penulis, tahun, venue, URL/DOI. Untuk setiap temuan beri: kategori, parafrase singkat, dan nomor halaman + nama bagian tempat temuan itu ada. Jangan mengarang. Kalau tidak yakin, tulis “tidak terverifikasi”. Alternatifnya pakai yang sudah saya dapatkan dan saya simpan ke papers.
]

AI membantu memilih kandidat dari koleksi PDF, mengekstrak metadata, membaca bagian hasil, dan menyusun draf awal. Keputusan akhir tentang artikel yang dipakai, kutipan halaman, dan rumusan temuan diperiksa ulang terhadap PDF.

== Proses validasi

Validasi dilakukan dalam lima langkah. Pertama, setiap DOI diperiksa melalui OpenAlex untuk memastikan judul, penulis, tahun, venue, dan status akses terbuka. Kedua, setiap klaim dicocokkan dengan halaman dan bagian pada PDF lengkap; nomor halaman yang dikutip adalah halaman tercetak, bukan indeks halaman PDF. Ketiga, potongan gambar di Lampiran B diambil langsung dari halaman PDF yang bersangkutan. Keempat, metadata pada tabel dan daftar pustaka dibandingkan dengan header artikel dan catatan DOI. Kelima, klaim yang tidak dapat dilacak ke sumber primer tidak dipakai. Tidak ada temuan yang dibiarkan berstatus “tidak terverifikasi”; klaim yang tidak dapat dilacak ke halaman tertentu tidak dimasukkan ke Tabel 2.

#figure(
  table(
    columns: (0.7cm, 5.1cm, 5.4cm, 5.0cm),
    inset: 3.5pt,
    align: (center, left, left, left),
    table.header([*No*], [*Klaim yang diperiksa*], [*Lokasi bukti*], [*Hasil*]),
    table.hline(stroke: 0.8pt),
    [1],
    [_Cultural issues_ disebut 11 kali],
    [Putrianasari dkk. (2024), hlm. 501, Tabel 8],
    [Cocok],
    [2],
    [Scrum Master hanya tersedia 50% waktu],
    [Ozierańska dkk. (2016), hlm. 89, bagian 3.2.3],
    [Cocok],
    [3],
    [Produktivitas meningkat 68%],
    [Wan dkk. (2013), hlm. 62, Tabel 1],
    [Cocok; persepsi responden, bukan pengukuran objektif],
    [4],
    [Scrum dirancang untuk tim kecil dan _co-located_],
    [Hron dan Obwegeser (2022), hlm. 2, bagian 3],
    [Cocok],
    [5],
    [Tahun terbit Hron dan Obwegeser],
    [Header jurnal, vol. 183 (2022); OpenAlex mencatat 2021],
    [Dikoreksi menjadi 2022],
    [6],
    [Angka kegagalan adopsi 84%],
    [Putrianasari dkk. (2024), hlm. 1, mengutip Skala (2019)],
    [Tidak dipakai karena sumber sekunder],
    table.hline(stroke: 0.5pt),
  ),
  caption: [Contoh klaim yang diperiksa dan hasil validasinya.],
) <tab:validasi>

== Koreksi dan hal yang tidak dipakai

Beberapa hal dikoreksi sebelum masuk ke laporan. Tahun Hron dan Obwegeser pada awalnya terbaca 2021 dari metadata _online first_; header jurnal menunjukkan volume 183 (2022), sehingga sitasi memakai 2022. Nama penulis pada artikel Putrianasari dkk. di halaman pertama memuat gelar dan afiliasi; daftar pustaka memakai nama sesuai metadata DOI, yaitu Teguh Raharjo. Angka kegagalan 84% pada halaman 1 Putrianasari dkk. tidak dipakai sebagai fakta utama karena merupakan kutipan sekunder dari Skala (2019) dan tidak dilacak ke sumber primernya dalam tugas ini.

Satu klaim _benefit_ juga dibatasi. Wan dkk. melaporkan peningkatan produktivitas 68%, tetapi angka itu berasal dari persepsi 40 responden, tanpa kelompok pembanding. Laporan ini tidak mengubahnya menjadi klaim kausal; angka tersebut disajikan sebagai persepsi praktisi.

#pagebreak()
== Keterbatasan dokumentasi

Tangkapan layar percakapan AI tidak dapat dihasilkan dari lingkungan penulisan dokumen ini. Blok berikut disediakan sebagai tempat untuk menempelkannya. Sebelum PDF dikumpulkan, ganti blok ini dengan tangkapan layar percakapan yang memperlihatkan prompt dan jawaban AI.

#block(
  width: 100%,
  height: 6.2cm,
  stroke: 0.6pt + luma(150),
  radius: 3pt,
  inset: 1em,
  align(center + horizon)[
    #text(size: 9pt, fill: luma(100))[
      *Tempat tangkapan layar percakapan AI.* \
      Tempel _screenshot_ dari antarmuka Freebuff di sini, lalu hapus kotak ini.
    ]
  ],
)
