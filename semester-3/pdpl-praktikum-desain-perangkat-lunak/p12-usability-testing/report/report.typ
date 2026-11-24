#import "@atalariq/lab-report:4.0.0": *

#let labels = (
  cover-title: "LAPORAN PERTEMUAN",
  meeting: "Pertemuan",
  prepared-by: "Disusun Oleh:",
  name: "Nama",
  id: "NIM",
  class: "Kelas",
  lecturer: "Dosen Pengampu",
  toc: "Daftar Isi",
  tof: "Daftar Gambar",
  tot: "Daftar Tabel",
  figure: "Gambar",
  table: "Tabel",
  bibliography: "Daftar Pustaka",
  appendix: "Lampiran",
)

#let fig = img.with(supplement: [Gambar])
#let tab = tbl.with(supplement: [Tabel])

// Isi bagian ini setelah ekspor Maze. Teks bertanda merah adalah placeholder.
#let meta = (
  figma: "https://www.figma.com/proto/xaHoBOzDl35WygmbbNBmeS/PAD?node-id=784-5896&canvas-id=163-738&starting-point-node-id=784%3A5896",
  figma_admin: "https://www.figma.com/proto/xaHoBOzDl35WygmbbNBmeS/PAD?node-id=756-3336&canvas-id=163-738&starting-point-node-id=756%3A3336",
  maze: "https://t.maze.co/612470075",
  tanggal: "24 November 2026",
  responden: 5,
  metode: "hybrid",
)

#let isi(body) = text(fill: rgb("#b00020"), body)

#let shot(caption, path: none, height: 7cm) = figure(
  kind: image,
  supplement: [Gambar],
  caption: caption,
  if path == none {
    block(
      width: 100%,
      height: height,
      fill: luma(245),
      stroke: 0.5pt + luma(150),
      radius: 2pt,
      align(center + horizon, text(size: 9pt, fill: luma(110))[Screenshot menyusul]),
    )
  } else {
    image(path, width: 100%)
  },
)

// Angka diambil dari ekspor Maze 24 November 2026.
#let metrik = (
  (
    nama: [Melihat detail produk],
    n: [5],
    direct: [--],
    indirect: [--],
    first: [100%],
    klik: [--],
    durasi: [2,6 s],
  ),
  (
    nama: [Mengajukan pertanyaan],
    n: [5],
    direct: [3 (60%)],
    indirect: [0],
    first: [--],
    klik: [3,2],
    durasi: [15,3 s],
  ),
  (
    nama: [Membuat testimoni baru],
    n: [5],
    direct: [3 (60%)],
    indirect: [0],
    first: [--],
    klik: [4,0],
    durasi: [12,8 s],
  ),
  (
    nama: [Admin: tambah produk],
    n: [5],
    direct: [2 (40%)],
    indirect: [0],
    first: [--],
    klik: [5,4],
    durasi: [19,7 s],
  ),
  (
    nama: [Admin: hapus portofolio],
    n: [5],
    direct: [3 (60%)],
    indirect: [0],
    first: [--],
    klik: [3,4],
    durasi: [17,1 s],
  ),
)

#let first = (
  (nama: [Titik masuk katalog], sukses: [4 (80%)], gagal: [1 (20%)], rata: [28,6 s], median: [11,9 s]),
  (nama: [Melihat detail produk], sukses: [5 (100%)], gagal: [0], rata: [2,6 s], median: [1,8 s]),
)

#let skor = (
  (no: [1], pertanyaan: [Kemudahan menemukan produk], rata: [4,4], sebaran: [4: 3, 5: 2], n: [5]),
  (no: [2], pertanyaan: [Kejelasan harga, spesifikasi, dan kemasan], rata: [3,8], sebaran: [3: 1, 4: 4], n: [5]),
  (no: [3], pertanyaan: [Kemudahan mengetahui cara menghubungi], rata: [3,5], sebaran: [3: 2, 4: 2], n: [4]),
)

#let pilihan = (
  (pilihan: [Kategori], jumlah: [0], persen: [0%]),
  (pilihan: [Pencarian], jumlah: [2], persen: [40%]),
  (pilihan: [Detail produk], jumlah: [0], persen: [0%]),
  (pilihan: [FAQ], jumlah: [0], persen: [0%]),
  (pilihan: [Tombol WhatsApp], jumlah: [2], persen: [40%]),
  (pilihan: [Tidak ada], jumlah: [1], persen: [20%]),
)

#let rekomendasi = (
  (prioritas: [Tinggi], temuan: [Tiga dari lima sesi tidak mencapai daftar produk setelah mengisi form.], tindakan: [Sederhanakan form, tandai kolom wajib, dan arahkan kembali ke daftar setelah simpan.], layar: [Tambah Produk]),
  (prioritas: [Tinggi], temuan: [Dua sesi berhenti di dialog hapus portofolio.], tindakan: [Perjelas konsekuensi hapus dan tampilkan konfirmasi setelah aksi berhasil.], layar: [Portofolio]),
  (prioritas: [Sedang], temuan: [Kemudahan menghubungi 3,5 dan dua sesi memilih tombol WhatsApp sebagai bagian membingungkan.], tindakan: [Perjelas label tombol WhatsApp dan sediakan kontak alternatif di footer.], layar: [Detail Produk]),
)

#let appendix-content = appendix(title: [Lampiran])[
  == Instrumen Misi

  Teks misi yang ditampilkan di Maze. Instruksi sengaja tidak menyebut langkah
  klik agar responden menemukan jalurnya sendiri.

  #tab(
    caption: [Teks misi pada studi Maze.],
    columns: (0.5fr, 3fr),
    header: ([No.], [Instruksi]),
    [1],
    [Kamu ingin membeli suvenir wisuda dan sedang mempertimbangkan salah satu
      produk. Buka detail produk yang paling menarik dan lihat informasi harga
      serta kemasannya.],
    [2],
    [Kamu ingin menanyakan ketersediaan warna lain sebelum memesan. Kirim
      pertanyaan kepada Citra Productions melalui situs ini.],
    [3],
    [Kamu sudah pernah memesan dan puas dengan hasilnya. Bagikan pengalamanmu
      dengan menulis testimoni baru.],
    [4],
    [Kamu admin toko dan baru menerima produk baru. Tambahkan produk itu ke
      katalog beserta informasi yang dibutuhkan.],
    [5],
    [Kamu admin toko dan ingin menghapus satu portofolio yang sudah tidak
      relevan. Hapus portofolio tersebut dari daftar.],
    align: (center, left),
  )

  == Kuesioner Post-Test

  #tab(
    caption: [Pertanyaan yang diberikan setelah seluruh misi selesai.],
    columns: (0.5fr, 3fr, 1.2fr),
    header: ([No.], [Pertanyaan], [Jenis]),
    [1], [Seberapa mudah kamu menemukan produk yang kamu cari di situs ini? (1 sangat sulit, 5 sangat mudah)], [Skala 1--5],
    [2], [Seberapa jelas informasi harga, spesifikasi, dan kemasan pada halaman produk? (1 sangat tidak jelas, 5 sangat jelas)], [Skala 1--5],
    [3], [Seberapa mudah kamu mengetahui cara menghubungi Citra Productions? (1 sangat sulit, 5 sangat mudah)], [Skala 1--5],
    [4], [Bagian mana yang paling membingungkan saat kamu memakai situs ini?], [Pilihan ganda],
    [5], [Apa yang membuat kamu ragu untuk menghubungi atau memesan setelah melihat produk?], [Terbuka],
    [6], [Informasi apa yang masih kurang di halaman produk?], [Terbuka],
    [7], [Satu hal apa yang paling ingin kamu perbaiki dari tampilan situs ini?], [Terbuka],
    align: (center, left, left),
  )

  == Tautan

  - Prototipe Figma customer:
    #if meta.figma.starts-with("http") [
      #link(meta.figma)[#meta.figma]
    ] else {
      isi[Belum diisi]
    }
  - Prototipe Figma admin:
    #if meta.figma_admin.starts-with("http") [
      #link(meta.figma_admin)[#meta.figma_admin]
    ] else {
      isi[Belum diisi]
    }
  - Studi Maze:
    #if meta.maze.starts-with("http") [
      #link(meta.maze)[#meta.maze]
    ] else {
      isi[Belum diisi]
    }
]

#show: report.with(
  font: ("Times New Roman", "Liberation Serif"),
  mono-font: ("DejaVu Sans Mono", "Fira Code", "Courier New"),
  font-size: 11pt,
  leading: 0.9em,
  lang: "id",
  region: "id",
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  justify: true,
  first-line-indent: 1.27cm,
  heading-numbering: "bab",
  heading-align: center,
  heading-size: 18pt,
  code-theme: "thesis",
  code-size: 9pt,
  code-padding: 4pt,
  code-numbering: "",
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  appendix: appendix-content,
  labels: labels,
)

#cover(
  title: [Usability Testing Prototipe PAD dengan Maze],
  author: [Atalariq Barra Hadinugraha],
  id: [25/557554/SV/26192],
  class: [B2],
  course: [Praktikum Desain Perangkat Lunak],
  course-code: [PDPL],
  lecturer: [Divi Galih Prasetyo Putri, S.Kom., M.Kom., Ph.D.],
  meeting: [12],
  logo: image("assets/logo.png", width: 6cm),
  institution: (
    "D-IV Teknologi Rekayasa Perangkat Lunak",
    "Departemen Teknik Elektro dan Informatika",
    "Sekolah Vokasi",
    "Universitas Gadjah Mada",
    "Yogyakarta",
  ),
  year: 2026,
  labels: labels,
)

#toc(title: labels.toc)
#tof(title: labels.tof)
#tot(title: labels.tot)

= Pendahuluan

== Latar Belakang

Citra Productions memakai situs katalog souvenir untuk menampilkan produk,
portofolio, testimoni, dan informasi kontak. Pengunjung diarahkan memilih
produk sendiri, lalu menghubungi pemilik usaha melalui WhatsApp untuk
konsultasi. Alur itu bergantung pada kejelasan navigasi: pengunjung harus bisa
menemukan produk, memahami informasi harga dan kemasan, menjawab pertanyaan
operasional, dan menemukan jalur kontak tanpa bertanya kepada admin.

Desain antarmuka sudah tersedia sebagai prototipe Figma. Sebelum desain
dipakai sebagai acuan implementasi, kemudahan dan efektivitasnya perlu diuji
dengan pengguna. Usability testing memberi bukti perilaku yang tidak terlihat
dari penilaian desainer, terutama pada titik masuk seperti kategori, pencarian,
dan tombol kontak @nng_usability.

Pengujian pada laporan ini memakai Maze dengan tipe Prototype Test. Maze
mengukur keberhasilan misi, jalur yang diambil responden, klik di luar area
yang disediakan, dan durasi pengerjaan @maze_results. Hasil kuantitatif itu
dilengkapi kuesioner setelah seluruh misi selesai untuk menangkap kepuasan
dan alasan di balik perilaku responden.

== Tujuan

#enum(
  [Mengukur tingkat keberhasilan lima skenario pada alur customer dan admin.],
  [Mengidentifikasi layar dan elemen yang menimbulkan klik salah atau
    memperpanjang waktu penyelesaian.],
  [Mengetahui tingkat kepuasan responden terhadap kemudahan navigasi,
    kejelasan informasi produk, dan akses ke jalur kontak.],
  [Merumuskan rekomendasi perbaikan antarmuka yang dapat langsung diterapkan
    pada prototipe.],
)

== Ruang Lingkup

Pengujian mencakup lima alur pada dua aktor. Pada sisi customer: melihat detail
produk, mengajukan pertanyaan, dan membuat testimoni baru. Pada sisi admin:
menambah produk baru dan menghapus portofolio. Alur checkout dan pembayaran
tidak diuji karena berada di luar cakupan situs.

Prototipe yang diuji adalah berkas Figma PAD. Tautan prototipe dan studi Maze
dicantumkan pada Lampiran. Situs produksi di
#link("https://cp.atalariq.dev")[cp.atalariq.dev] dipakai sebagai pembanding
implementasi, bukan objek pengujian.

#pagebreak()
= Metode Pengujian

== Objek dan Alat

Objek pengujian adalah prototipe Figma PAD.

#if meta.metode == "goal" [
  Prototipe dipecah menjadi layar Beranda, Katalog, Pencarian, Detail Produk,
  FAQ Terbuka, dan Konfirmasi WhatsApp. Setiap layar dihubungkan dengan
  hotspot agar Maze dapat mencatat perpindahan layar. Layar tanpa hotspot tidak
  akan muncul pada studi dan misi yang melewatinya akan tercatat gagal.
] else if meta.metode == "hybrid" [
  Prototipe memiliki alur customer dan alur admin yang terhubung dengan
  hotspot. Kedua alur diuji pada studi yang sama. Empat misi memakai Free
  Explore, sedangkan dua blok First Click mengukur titik masuk pada layar awal.
  Karena Free Explore tidak menetapkan goal otomatis, layar tujuan dan urutan
  layar yang diharapkan dicatat manual saat analisis.
] else [
  Prototipe masih berupa satu halaman. Konsekuensinya, Maze tidak dapat
  menetapkan path-based success dan pengujian dijalankan sebagai Free Explore.
  Layar yang sama dipakai di semua misi, sehingga perpindahan layar tidak dapat
  diukur dan analisis bertumpu pada urutan klik, heatmap, serta jawaban
  kuesioner.
]

Alat yang dipakai adalah Maze, khususnya blok Prototype Test. Tipe tugas dan
kriteria keberhasilan mengikuti kondisi prototipe yang diuji.

#if meta.metode == "goal" [
  Tugas dijalankan sebagai goal-based dengan kriteria path-based. Kriteria ini
  dipilih karena tugas meminta Direct Success dan Indirect Success. Direct
  Success terjadi bila responden mengikuti jalur layar yang diperkirakan,
  Indirect Success bila responden mencapai layar tujuan lewat jalur lain, dan
  misi dihitung belum selesai bila layar tujuan tidak tercapai atau responden
  berhenti @maze_success. Klik di luar hotspot dicatat sebagai misclick
  @maze_results.
] else if meta.metode == "hybrid" [
  Tugas dijalankan sebagai Free Explore untuk empat misi. Free Explore tidak
  menghasilkan success rate, misclick rate, maupun usability score resmi
  @maze_results. Outcome per sesi dikodekan manual dari urutan layar pada
  dashboard: direct bila urutan layar sama dengan jalur yang diharapkan,
  indirect bila layar tujuan tercapai lewat jalur lain, dan unfinished bila
  layar tujuan tidak tercapai atau sesi dihentikan. Dua blok First Click
  mengukur klik pertama pada layar awal untuk melihat apakah sesi memilih
  titik masuk yang benar @maze_firstclick.
]

== Tautan Pengujian

Prototipe Figma tersedia dalam dua tautan: customer pada
#if meta.figma.starts-with("http") [
  #link(meta.figma)[tautan customer]
] else {
  isi[tautan customer belum diisi]
} dan admin pada
#if meta.figma_admin.starts-with("http") [
  #link(meta.figma_admin)[tautan admin]
] else {
  isi[tautan admin belum diisi]
}. Berkas diatur ke *Anyone with the link can view* agar dapat dibuka tanpa
akun. Studi Maze tersedia pada
#if meta.maze.starts-with("http") [
  #link(meta.maze)[tautan studi Maze]
] else {
  isi[tautan studi Maze belum diisi]
}. Ketiga tautan diperiksa ulang dalam jendela incognito sebelum laporan
dikumpulkan.

== Partisipan

Lima sesi pengujian dikumpulkan. Seluruh sesi dijalankan oleh satu operator
pada perangkat Linux yang sama. Karena itu data tidak mewakili lima responden
independen dan hanya dipakai sebagai uji coba terkendali. Prototipe berjalan
pada frame desktop. Identitas sesi disamarkan sebagai R1 sampai R5; data yang
disimpan hanya waktu, browser, dan jawaban.

== Skenario Pengujian

Lima misi disusun dari alur customer dan admin. Instruksi misi menyebut tujuan
yang ingin dicapai, bukan langkah klik, agar keputusan navigasi tetap milik
responden.

#tab(
  caption: [Misi, tipe tugas, layar awal, layar tujuan, dan jalur yang diharapkan.],
  columns: (0.4fr, 1.8fr, 0.9fr, 1fr, 1.3fr, 1.8fr),
  header: ([No.], [Misi], [Tipe], [Start], [Goal], [Jalur utama]),
  [1], [Customer: melihat detail produk], [First Click], [Beranda], [Kartu produk diklik], [--],
  [2], [Customer: mengajukan pertanyaan], [Free Explore], [Beranda], [Form pertanyaan], [Beranda → Form → Beranda],
  [3], [Customer: membuat testimoni], [Free Explore], [Beranda], [Form testimoni], [Beranda → Form → Beranda],
  [4], [Admin: menambah produk], [Free Explore], [Login admin], [Daftar produk], [Login → Home admin → Tambah produk → Produk],
  [5], [Admin: menghapus portofolio], [Free Explore], [Login admin], [Daftar portofolio], [Login → Home admin → Dialog → Home admin],
  align: (center, left, left, left, left, left),
)

Misi 1 mengukur klik pertama pada kartu produk. Misi 2 dan 3 menguji alur
customer sampai form pertanyaan dan testimoni. Misi 4 dan 5 menguji alur admin:
menambah produk dan menghapus portofolio. Layar tujuan Misi 2 dan 3 adalah form
yang terbuka, karena prototipe tidak memiliki layar konfirmasi terkirim.

== Post-Test Questionnaire

Kuesioner muncul setelah seluruh misi selesai. Tiga pertanyaan memakai skala
1 sampai 5, satu pertanyaan meminta bagian yang paling membingungkan, dan tiga
pertanyaan terbuka menggali alasan ragu, informasi yang kurang, serta usulan
perbaikan. Skala 1 berarti sangat sulit atau sangat tidak jelas, skala 5 berarti
sangat mudah atau sangat jelas. Daftar lengkap ada pada Lampiran.

== Prosedur

#enum(
  [Memisahkan prototipe menjadi layar uji dan menghubungkan hotspot antarlayar.],
  [Mengatur akses berkas Figma ke Anyone with the link can view.],
  [Membuat studi Maze, mengimpor prototipe, lalu menetapkan misi, layar awal,
    layar tujuan, dan jalur yang diharapkan.],
  [Menjalankan uji coba mandiri untuk memastikan setiap misi dapat diselesaikan
    dan tidak berhenti di layar buntu.],  [Membagikan satu tautan studi kepada responden dan mengumpulkan jawaban
    sampai jumlah minimal terpenuhi.],
  [Mengekspor hasil, menghitung ulang angka dengan `maze/analisis.py`, lalu
    menyalinnya ke laporan.],
)

== Analisis Data

Metrik kuantitatif diambil dari dashboard Maze: Direct Success, Indirect
Success, Misclick Rate, dan Average Duration per misi. Pada mode Free Explore,
Direct dan Indirect dihitung dari coding manual urutan layar, sedangkan
Misclick Rate diganti jumlah klik per layar. Jawaban skala diringkas sebagai
rata-rata dan sebaran frekuensi. Jawaban terbuka dikelompokkan ke tema yang
muncul berulang, lalu dihitung jumlah responden yang menyebut tema tersebut.
Dengan sampel kecil, hasil disajikan secara deskriptif; laporan tidak
mengklaim signifikansi statistik.

#pagebreak()
= Hasil

== Profil Responden

#tab(
  caption: [Profil singkat sesi pengujian.],
  columns: (0.6fr, 1.2fr, 1fr, 1.4fr),
  header: ([Kode], [Waktu], [Browser], [Catatan]),
  [R1], [24 Nov 2026, 17.26], [Chrome], [Linux, desktop],
  [R2], [24 Nov 2026, 17.38], [Brave], [Linux, desktop],
  [R3], [24 Nov 2026, 17.42], [Brave], [Linux, desktop],
  [R4], [24 Nov 2026, 17.47], [Brave], [Linux, desktop],
  [R5], [24 Nov 2026, 17.55], [Chrome], [Linux, desktop],
  align: (center, left, left, left),
)

#text(size: 9pt)[*Catatan:* seluruh sesi dijalankan oleh satu operator pada
perangkat Linux yang sama. Data karena itu tidak mewakili lima responden
independen dan hanya dipakai sebagai uji coba terkendali.]

== Metrik per Misi

#tab(
  caption: [Metrik hasil pengujian per misi.],
  columns: (2.1fr, 0.5fr, 0.8fr, 0.8fr, 0.8fr, 0.6fr, 0.8fr),
  header: ([Misi], [n], [Direct], [Indirect], [First Click], [Klik], [Durasi]),
  align: (left, center, center, center, center, center, center),
  ..metrik
    .map(m => (
      [#m.nama],
      [#m.n],
      [#m.direct],
      [#m.indirect],
      [#m.first],
      [#m.klik],
      [#m.durasi],
    ))
    .flatten(),
)

#tab(
  caption: [Hasil blok First Click.],
  columns: (2.4fr, 1fr, 1fr, 1fr, 1fr),
  header: ([Blok], [Sukses], [Gagal], [Rata-rata], [Median]),
  align: (left, center, center, center, center),
  ..first
    .map(f => (
      [#f.nama],
      [#f.sukses],
      [#f.gagal],
      [#f.rata],
      [#f.median],
    ))
    .flatten(),
)

#text(size: 9pt)[*Catatan:* Free Explore tidak menyediakan misclick rate.
Kolom Klik berisi rata-rata jumlah klik per sesi. Angka Direct dan Indirect
berasal dari coding manual urutan layar, bukan metrik otomatis Maze. First
Click hanya tersedia untuk Misi 1.]

#shot([Tangkapan layar Responses Maze yang memuat lima sesi dan durasi tiap misi.],
  path: "assets/maze-responses.png", height: 6cm)

== Jalur dan Titik Kendala

#shot([Layar detail produk dan dialog konfirmasi First Click Misi 1.],
  path: "assets/m1.png", height: 6cm)

Lima sesi berhasil mengklik kartu produk pada klik pertama. Durasi berkisar
1,2 sampai 4,8 detik dengan rata-rata 2,6 detik. Tidak ada klik gagal pada misi
ini. Titik masuk katalog yang diuji terpisah berhasil pada empat dari lima
sesi; satu sesi mengklik kolom pencarian dan tercatat gagal.

#shot([Form pertanyaan yang dibuka pada Misi 2.],
  path: "assets/m2.png", height: 6cm)

Semua sesi membuka form pertanyaan. Tiga sesi kembali ke beranda setelah form
ditutup, dua sesi berhenti di form. Durasi 6,9 sampai 24,8 detik dengan
rata-rata 15,3 detik dan 1 sampai 7 klik. Prototipe tidak memiliki layar
konfirmasi terkirim, sehingga pengiriman hanya dapat disimpulkan dari sesi yang
kembali ke beranda. Sesi yang kembali dihitung Direct, yang berhenti di form
dihitung unfinished.

#shot([Form testimoni yang dibuka pada Misi 3.],
  path: "assets/m3.png", height: 6cm)

Semua sesi membuka form testimoni. Tiga sesi kembali ke beranda, dua sesi
berhenti di form. Durasi 7,1 sampai 16,4 detik dengan rata-rata 12,8 detik.
Dua sesi memerlukan 8 klik, jumlah tertinggi pada alur customer. Sesi yang
kembali ke beranda dihitung Direct, yang berhenti di form dihitung unfinished.

#shot([Form tambah produk pada Misi 4.],
  path: "assets/m4.png", height: 6cm)

Hanya dua dari lima sesi mencapai daftar produk setelah mengisi form. Tiga sesi
berhenti di form atau bergerak bolak-balik antara form dan beranda. Durasi
12,1 sampai 39,1 detik dengan rata-rata 19,7 detik dan 3 sampai 9 klik. Satu
sesi mengulang form, beranda, dan halaman tambah produk sebanyak tiga kali.

#shot([Dialog hapus portofolio pada Misi 5.],
  path: "assets/m5.png", height: 6cm)

Tiga sesi kembali ke beranda setelah dialog hapus terbuka, dua sesi berhenti di
dialog. Durasi 9,2 sampai 27,6 detik dengan rata-rata 17,1 detik dan 2 sampai
6 klik. Tidak ada layar sukses khusus, sehingga penghapusan hanya dapat
disimpulkan dari sesi yang kembali ke daftar.

== Hasil Post-Test

#tab(
  caption: [Rekap jawaban skala 1 sampai 5.],
  columns: (0.5fr, 2.6fr, 0.9fr, 1.1fr, 0.7fr),
  header: ([No.], [Pertanyaan], [Rata-rata], [Sebaran], [n]),
  align: (center, left, center, center, center),
  ..skor
    .map(s => (
      [#s.no],
      [#s.pertanyaan],
      [#s.rata],
      [#s.sebaran],
      [#s.n],
    ))
    .flatten(),
)

#tab(
  caption: [Sebaran jawaban pertanyaan pilihan ganda tentang bagian yang paling membingungkan.],
  columns: (2fr, 0.8fr, 0.8fr),
  header: ([Pilihan], [Jumlah], [Persen]),
  align: (left, center, center),
  ..pilihan
    .map(p => (
      [#p.pilihan],
      [#p.jumlah],
      [#p.persen],
    ))
    .flatten(),
)

#text(size: 9pt)[Pertanyaan skala nomor 3 hanya memperoleh empat jawaban.
Jawaban terbuka tidak tersedia pada ekspor yang dikirim, sehingga analisis
kualitatif bertumpu pada pertanyaan pilihan ganda dan jalur sesi.]

== Ringkasan Temuan

#enum(
  [Titik masuk katalog berhasil pada empat dari lima sesi. Satu sesi memilih
    kolom pencarian dan gagal menyelesaikan klik pertama.],
  [Form pertanyaan dan testimoni mudah ditemukan, tetapi tidak ada layar
    konfirmasi. Dua sesi berhenti di form pada masing-masing alur.],
  [Alur tambah produk paling bermasalah. Hanya dua dari lima sesi mencapai
    daftar produk, dengan satu sesi berulang sampai 39,1 detik.],
  [Dialog hapus portofolio belum jelas. Dua sesi berhenti di dialog dan tidak
    kembali ke daftar.],
)

#pagebreak()
= Pembahasan

== Alur Customer: Detail Produk

Lima sesi mengklik kartu produk pada percobaan pertama dengan rata-rata 2,6
detik. Kartu produk dengan gambar dan harga terbaca sebagai titik masuk yang
jelas. Masalah muncul pada blok titik masuk katalog: satu sesi mengklik kolom
pencarian dan tercatat gagal. Ikon pencarian dan label kategori perlu dibedakan
agar pengunjung tidak memilih jalur yang salah.

== Form Pertanyaan dan Testimoni

Form pertanyaan dan testimoni mudah ditemukan. Semua sesi membuka form, tetapi
hanya tiga dari lima sesi kembali ke beranda setelah form ditutup. Prototipe
tidak memiliki layar konfirmasi, sehingga pengunjung tidak mendapat bukti bahwa
pertanyaan atau testimoni sudah terkirim. Dua sesi memerlukan 8 klik pada form
testimoni, jumlah tertinggi pada alur customer. Kolom wajib dan tombol submit
perlu diberi penanda yang lebih jelas, lalu diganti dengan layar sukses.

== Alur Admin: Tambah Produk

Hanya dua dari lima sesi mencapai daftar produk. Tiga sesi berhenti di form
atau bergerak bolak-balik antara form dan beranda. Satu sesi berulang sampai
39,1 detik. Form tambah produk memuat unggah foto, nama, harga, kategori,
packaging, dan deskripsi dalam satu layar. Beban itu membuat sesi kehilangan
arah, terutama karena tidak ada indikator langkah atau validasi per kolom.

== Alur Admin: Hapus Portofolio

Tiga sesi kembali ke daftar setelah dialog hapus terbuka, dua sesi berhenti di
dialog. Dialog menyebut portofolio akan dihapus permanen, tetapi tidak ada
konfirmasi setelah aksi. Sesi yang berhenti di dialog kemungkinan ragu apakah
tombol hapus sudah menyelesaikan pekerjaan. Umpan balik setelah hapus dan
penegasan item yang dipilih akan mengurangi keraguan itu.

== Keterbatasan

#enum(
  [Lima sesi dikerjakan oleh satu operator pada perangkat Linux yang sama.
    Data tidak mewakili lima responden independen dan tidak dapat dipakai
    untuk klaim statistik.],
  [Sesi tanpa pendamping sehingga peneliti tidak dapat menanyakan alasan
    sesi saat kebingungan. Jawaban terbuka juga tidak tersedia pada ekspor.],
  [Free Explore tidak menghasilkan misclick rate resmi. Jumlah klik dan
    durasi dipakai sebagai pengganti, sedangkan Direct dan Indirect dikodekan
    manual dari urutan layar.],
  [Prototipe tidak memiliki layar konfirmasi untuk pertanyaan, testimoni, dan
    hapus portofolio. Keberhasilan akhir sebagian disimpulkan dari sesi yang
    kembali ke beranda atau daftar.],
  [Prototipe berjalan pada frame desktop. Perilaku gulir dan ukuran layar
    ponsel dapat berbeda dari sesi ini.],
)

#pagebreak()
= Kesimpulan dan Rekomendasi

== Kesimpulan

#enum(
  [Misi melihat detail produk berhasil pada semua sesi. Misi yang paling
    banyak gagal adalah tambah produk, dengan dua dari lima sesi mencapai
    daftar produk.],
  [Titik masuk katalog berhasil pada empat dari lima sesi. Satu sesi memilih
    kolom pencarian dan gagal.],
  [Rata-rata kepuasan adalah 4,4 untuk kemudahan menemukan produk, 3,8 untuk
    kejelasan informasi produk, dan 3,5 untuk kemudahan menghubungi.],
  [Perbaikan paling mendesak adalah menyederhanakan form tambah produk,
    menambahkan layar konfirmasi untuk form customer, dan memperjelas dialog
    hapus portofolio.],
)

== Rekomendasi

#tab(
  caption: [Rekomendasi perbaikan berdasarkan temuan pengujian.],
  columns: (0.7fr, 1.8fr, 2.4fr, 1fr),
  size: 9pt,
  header: ([Prioritas], [Temuan], [Tindakan], [Layar]),
  align: (center, left, left, left),
  ..rekomendasi
    .map(r => (
      [#r.prioritas],
      [#r.temuan],
      [#r.tindakan],
      [#r.layar],
    ))
    .flatten(),
)
