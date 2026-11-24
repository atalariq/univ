#import "@atalariq/lab-report:4.0.0": *
#import "diagrams.typ": alur-uji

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
  figma: "https://www.figma.com/proto/xaHoBOzDl35WygmbbNBmeS/PAD?node-id=315-1305&canvas-id=163-738&starting-point-node-id=315%3A1305",
  maze: "ISI-TAUTAN-MAZE",
  tanggal: "24 November 2026",
  responden: 5,
  metode: "goal",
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

// Ganti "--" dengan angka dari dashboard Maze.
#let metrik = (
  (
    nama: [Menemukan samir],
    n: [--],
    direct: [--],
    indirect: [--],
    misclick: [--],
    durasi: [--],
  ),
  (
    nama: [Mencari plakat],
    n: [--],
    direct: [--],
    indirect: [--],
    misclick: [--],
    durasi: [--],
  ),
  (
    nama: [Menjawab waktu pengerjaan],
    n: [--],
    direct: [--],
    indirect: [--],
    misclick: [--],
    durasi: [--],
  ),
  (
    nama: [Menghubungi Citra Productions],
    n: [--],
    direct: [--],
    indirect: [--],
    misclick: [--],
    durasi: [--],
  ),
)

#let skor = (
  (no: [1], pertanyaan: [Kemudahan menemukan produk], rata: [--], sebaran: [--], n: [--]),
  (no: [2], pertanyaan: [Kejelasan harga, spesifikasi, dan kemasan], rata: [--], sebaran: [--], n: [--]),
  (no: [3], pertanyaan: [Kemudahan mengetahui cara menghubungi], rata: [--], sebaran: [--], n: [--]),
)

#let pilihan = (
  (pilihan: [Kategori], jumlah: [--], persen: [--]),
  (pilihan: [Pencarian], jumlah: [--], persen: [--]),
  (pilihan: [Detail produk], jumlah: [--], persen: [--]),
  (pilihan: [FAQ], jumlah: [--], persen: [--]),
  (pilihan: [Tombol WhatsApp], jumlah: [--], persen: [--]),
  (pilihan: [Tidak ada], jumlah: [--], persen: [--]),
)

#let terbuka = (
  (no: [4], pertanyaan: [Bagian membingungkan], tema: [--], jumlah: [--], kutipan: [--]),
  (no: [5], pertanyaan: [Alasan ragu memesan], tema: [--], jumlah: [--], kutipan: [--]),
  (no: [6], pertanyaan: [Informasi yang kurang], tema: [--], jumlah: [--], kutipan: [--]),
  (no: [7], pertanyaan: [Usulan perbaikan], tema: [--], jumlah: [--], kutipan: [--]),
)

#let rekomendasi = (
  (prioritas: [Tinggi], temuan: isi[Belum diisi], tindakan: isi[Belum diisi], layar: [--]),
  (prioritas: [Sedang], temuan: isi[Belum diisi], tindakan: isi[Belum diisi], layar: [--]),
  (prioritas: [Rendah], temuan: isi[Belum diisi], tindakan: isi[Belum diisi], layar: [--]),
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
    [Kamu panitia wisuda dan butuh samir untuk peserta. Cari satu samir yang
      tersedia, lalu buka halamannya untuk melihat kisaran harga dan pilihan
      kemasannya.],
    [2],
    [Kamu perlu plakat untuk hadiah lomba dan pernah melihat Citra Productions
      membuat plakat akrilik. Temukan plakat akrilik itu dan lihat kisaran
      harganya.],
    [3],
    [Kamu ingin memesan 30 medali untuk lomba minggu depan dan perlu tahu apakah
      pesanan sebesar itu masih bisa selesai tepat waktu. Temukan jawabannya di
      situs ini.],
    [4],
    [Kamu sudah menemukan produk yang cocok dan ingin menanyakan ketersediaan
      warna lain sebelum memesan. Hubungi Citra Productions untuk menanyakannya.],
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

  - Prototipe Figma:
    #if meta.figma.starts-with("http") [
      #link(meta.figma)[#meta.figma]
    ] else {
      isi[Belum diisi]
    }
  - Studi Maze:
    #if meta.maze.starts-with("http") [
      #link(meta.maze)[#meta.maze]
    ] else {
      isi[Belum diisi]
    }

  == Data Mentah

  Ekspor CSV Maze dan tangkapan layar disimpan di `maze/data/`. Ringkasan
  angka dihitung ulang dengan `maze/analisis.py` agar dapat diperiksa.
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
  [Mengukur tingkat keberhasilan responden dalam menyelesaikan empat alur
    utama katalog publik.],
  [Mengidentifikasi layar dan elemen yang menimbulkan klik salah atau
    memperpanjang waktu penyelesaian.],
  [Mengetahui tingkat kepuasan responden terhadap kemudahan navigasi,
    kejelasan informasi produk, dan akses ke jalur kontak.],
  [Merumuskan rekomendasi perbaikan antarmuka yang dapat langsung diterapkan
    pada prototipe.],
)

== Ruang Lingkup

Pengujian mencakup aktor pengunjung tanpa akun pada empat alur: menemukan
produk lewat kategori, mencari produk lewat kata kunci, menjawab pertanyaan
waktu pengerjaan lewat FAQ, dan menghubungi Citra Productions dari halaman
detail produk. Alur admin, checkout, dan pembayaran tidak diuji karena berada
di luar cakupan situs publik dan membutuhkan responden yang berbeda.

Prototipe yang diuji adalah berkas Figma PAD. Tautan prototipe dan studi Maze
dicantumkan pada Lampiran. Situs produksi di
#link("https://cp.atalariq.dev")[cp.atalariq.dev] dipakai sebagai pembanding
implementasi, bukan objek pengujian.

= Metode Pengujian

== Objek dan Alat

Objek pengujian adalah prototipe Figma PAD.

#if meta.metode == "goal" [
  Prototipe dipecah menjadi layar Beranda, Katalog, Pencarian, Detail Produk,
  FAQ Terbuka, dan Konfirmasi WhatsApp. Setiap layar dihubungkan dengan
  hotspot agar Maze dapat mencatat perpindahan layar. Layar tanpa hotspot tidak
  akan muncul pada studi dan misi yang melewatinya akan tercatat gagal.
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
] else [
  Tugas dijalankan sebagai Free Explore karena prototipe hanya menyediakan satu
  layar sehingga path-based success tidak dapat ditetapkan. Free Explore tidak
  menghasilkan success rate, misclick rate, maupun usability score resmi
  @maze_results. Outcome per responden dikodekan manual dari urutan layar pada
  dashboard: direct bila urutan layar sama dengan jalur yang diharapkan,
  indirect bila layar tujuan tercapai lewat jalur lain, dan unfinished bila
  layar tujuan tidak tercapai atau sesi dihentikan. Klik di luar hotspot
  dilaporkan sebagai jumlah klik per layar dari heatmap.
]

== Tautan Pengujian

Prototipe Figma tersedia pada
#if meta.figma.starts-with("http") [
  #link(meta.figma)[tautan prototipe PAD]
] else {
  isi[tautan prototipe belum diisi]
}. Berkas diatur ke *Anyone with the link can view* agar dapat dibuka tanpa
akun. Studi Maze tersedia pada
#if meta.maze.starts-with("http") [
  #link(meta.maze)[tautan studi Maze]
] else {
  isi[tautan studi Maze belum diisi]
}. Kedua tautan diperiksa ulang dalam jendela incognito sebelum laporan
dikumpulkan.

== Partisipan

Responden berjumlah #meta.responden orang dan direkrut dari lingkungan
mahasiswa yang pernah berbelanja daring. Tidak ada syarat pernah memakai situs
Citra Productions agar hambatan yang muncul mencerminkan pengguna baru.
Prototipe berukuran mobile, sehingga responden diarahkan membuka tautan pada
ponsel masing-masing. Responden mengikuti sesi tanpa pendamping. Identitas
responden disamarkan sebagai R1 sampai R5; data yang disimpan hanya perangkat,
tanggal, dan jawaban.

== Skenario Pengujian

Empat misi disusun dari alur utama katalog publik. Instruksi misi menyebut
tujuan yang ingin dicapai, bukan langkah klik, agar keputusan navigasi tetap
milik responden.

#tab(
  caption: [Misi, layar awal, layar tujuan, dan jalur yang diharapkan.],
  columns: (0.4fr, 2.4fr, 1fr, 1fr, 2fr),
  header: ([No.], [Misi], [Start], [Goal], [Jalur utama]),
  [1], [Menemukan samir untuk acara wisuda], [Beranda], [Detail Produk], [Beranda → Katalog → Detail Produk],
  [2], [Mencari plakat lewat kata kunci], [Beranda], [Detail Produk], [Beranda → Pencarian → Detail Produk],
  [3], [Menjawab pertanyaan waktu pengerjaan], [Beranda], [FAQ Terbuka], [Beranda → FAQ Terbuka],
  [4], [Menghubungi Citra Productions], [Detail Produk], [Konfirmasi WhatsApp], [Detail Produk → Konfirmasi WhatsApp],
  align: (center, left, left, left, left),
)

Misi pertama menguji penemuan produk lewat kategori. Misi kedua menguji
pencarian ketika nama produk tidak diketahui persis. Misi ketiga menguji
keterbacaan label FAQ dan kemampuan pengunjung menjawab pertanyaan operasional
tanpa menghubungi admin. Misi keempat menguji visibilitas jalur kontak setelah
pengunjung melihat detail produk.

#alur-uji()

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
Dengan lima responden, hasil disajikan secara deskriptif; laporan tidak
mengklaim signifikansi statistik.

= Hasil

== Profil Responden

#tab(
  caption: [Profil singkat responden.],
  columns: (0.6fr, 1fr, 1.2fr, 1.2fr),
  header: ([Kode], [Perangkat], [Tanggal], [Catatan]),
  [R1], isi[--], isi[--], isi[--],
  [R2], isi[--], isi[--], isi[--],
  [R3], isi[--], isi[--], isi[--],
  [R4], isi[--], isi[--], isi[--],
  [R5], isi[--], isi[--], isi[--],
  align: (center, left, left, left),
)

== Metrik per Misi

#tab(
  caption: [Metrik hasil pengujian per misi.],
  columns: (2.4fr, 0.7fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr),
  header: ([Misi], [n], [Direct], [Indirect], [Misclick], [Durasi]),
  align: (left, center, center, center, center, center),
  ..metrik
    .map(m => (
      [#m.nama],
      [#m.n],
      [#m.direct],
      [#m.indirect],
      [#m.misclick],
      [#m.durasi],
    ))
    .flatten(),
)

#if meta.metode != "goal" [
  #text(size: 9pt)[*Catatan:* mode Free Explore tidak menyediakan misclick
    rate. Kolom Misclick diisi jumlah klik di luar hotspot dari heatmap, dan
    angka Direct serta Indirect berasal dari coding manual urutan layar.]
]

#isi[Paragraf ini merangkum misi dengan keberhasilan tertinggi dan terendah,
selisih Direct dan Indirect Success, serta misi dengan durasi terpanjang.
Sebutkan angkanya, bukan hanya arahnya.]

#shot([Tangkapan layar dashboard Maze yang memuat metrik dan jalur tiap misi.], height: 6cm)

== Jalur dan Titik Kendala

#shot([Layar awal, layar tujuan, dan ringkasan jalur Misi 1.], height: 6cm)

#isi[Jelaskan jalur yang diambil responden pada Misi 1, jumlah responden yang
mengikuti jalur utama, dan klik salah yang paling sering muncul.]

#shot([Layar awal, layar tujuan, dan ringkasan jalur Misi 2.], height: 6cm)

#isi[Jelaskan apakah responden memakai pencarian, kategori, atau menggulir
katalog. Sebutkan klik salah yang muncul pada kolom pencarian atau filter.]

#shot([Layar awal, layar tujuan, dan ringkasan jalur Misi 3.], height: 6cm)

#isi[Jelaskan bagaimana responden menemukan jawaban waktu pengerjaan dan apakah
label FAQ terbaca sebagai tempat menjawab pertanyaan operasional.]

#shot([Layar awal, layar tujuan, dan ringkasan jalur Misi 4.], height: 6cm)

#isi[Jelaskan apakah tombol WhatsApp ditemukan tanpa bantuan dan bagian detail
produk yang menarik perhatian sebelum tombol itu diklik.]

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

#tab(
  caption: [Tema jawaban terbuka dan kutipan representatif.],
  columns: (0.4fr, 2.2fr, 1.7fr, 0.7fr, 2.2fr),
  size: 9pt,
  header: ([No.], [Pertanyaan], [Tema], [Jumlah], [Kutipan]),
  align: (center, left, left, center, left),
  ..terbuka
    .map(t => (
      [#t.no],
      [#t.pertanyaan],
      [#t.tema],
      [#t.jumlah],
      [#t.kutipan],
    ))
    .flatten(),
)

#shot([Rekap jawaban post-test pada dashboard Maze.], height: 6cm)

== Ringkasan Temuan

#isi[Tulis tiga sampai empat temuan utama. Setiap temuan memuat layar yang
terdampak, angka pendukung, dan perilaku responden yang teramati.]

= Pembahasan

== Kejelasan Navigasi dan Kategori

#isi[Bahas hubungan antara label navigasi, struktur kategori, dan hasil Misi 1.
Sertakan angka Direct Success, misclick, atau durasi yang mendukung. Bedakan
masalah label dengan masalah susunan kartu produk.]

== Temuan Produk lewat Pencarian

#isi[Bahas Misi 2. Jelaskan apakah responden memilih pencarian lebih dulu,
apakah hasil pencarian langsung menuju produk yang dimaksud, dan bagian mana
yang memicu klik salah.]

== Keterbacaan FAQ

#isi[Bahas Misi 3. Nilai apakah label FAQ cukup jelas, apakah jawaban waktu
pengerjaan mudah ditemukan, dan apakah responden sempat membuka bagian lain
sebelum menemukannya.]

== Visibilitas Jalur Kontak

#isi[Bahas Misi 4 dan pertanyaan skala nomor 3. Bandingkan keberhasilan
menemukan tombol WhatsApp dengan jawaban responden tentang kemudahan
menghubungi. Bila berbeda, jelaskan kemungkinan penyebabnya.]

== Keterbatasan

#enum(
  [Jumlah responden lima orang. Hasil bersifat deskriptif dan tidak mewakili
    seluruh pengunjung Citra Productions.],
  [Sesi tanpa pendamping sehingga peneliti tidak dapat menanyakan alasan
    responden saat kebingungan. Kuesioner terbuka hanya menangkap alasan yang
    disadari responden.],
  [Prototipe Figma tidak selalu mempertahankan perilaku komponen interaktif
    seperti accordion atau menu. Perbedaan ini dapat menambah klik salah.],
  [Prototipe semula berupa satu halaman. Pemecahan menjadi beberapa layar uji
    mengubah sebagian perilaku gulir, sehingga durasi tidak sepenuhnya sama
    dengan penggunaan situs sebenarnya.],
)

= Kesimpulan dan Rekomendasi

== Kesimpulan

#enum(
  [Tingkat keberhasilan tiap misi dan misi yang paling banyak gagal adalah
    #isi[--].],
  [Layar yang paling sering memicu klik salah adalah #isi[--].],
  [Rata-rata kepuasan responden terhadap kemudahan, kejelasan informasi, dan
    akses kontak adalah #isi[--].],
  [Perbaikan yang paling mendesak menurut data adalah #isi[--].],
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

#isi[Tutup dengan urutan verifikasi: perbaiki temuan prioritas tinggi, jalankan
ulang misi yang gagal dengan minimal tiga responden baru, lalu bandingkan
Direct Success dan durasi sebelum dan sesudah perbaikan.]
