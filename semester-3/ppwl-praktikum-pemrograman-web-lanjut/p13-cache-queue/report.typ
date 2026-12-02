#import "@atalariq/lab-report:5.0.0": *
#import "diagrams.typ": cache-flow, queue-flow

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
#let tab(..args) = {
  set par(justify: false)
  tbl(supplement: [Tabel], ..args)
}

#let appendix-content = appendix(title: [Lampiran])[
  == Keluaran pengukuran query

  Pengukuran dijalankan pada commit `17fe485b5aed62831295f75bce88051bf986370b`,
  sebelum perbaikan invalidasi teknologi, dengan `CACHE_STORE=database`,
  `QUEUE_CONNECTION=database`, dan `SESSION_DRIVER=file`. Skrip:
  `database/scripts/measure-queries.php`. Setiap halaman dimuat dua kali setelah
  `cache()->flush()`. Kolom `total` menghitung semua query, kolom `domain`
  menghitung query di luar tabel `cache`.

  #codeblock(
    ```text
    home         total 7/2  domain 5/1
    about        total 5/3  domain 3/2
    experience   total 3/1  domain 1/0
    education    total 3/1  domain 1/0
    projects     total 9/7  domain 7/6
    ```,
    file: "terminal",
  )

  == Route yang ditambahkan

  #tab(
    caption: [Route baru pada pertemuan ini.],
    columns: (1.6fr, 0.7fr, 2.4fr),
    header: ([Route], [Method], [Handler]),
    [`/admin/cache/clear`], [POST], [`DashboardController@clearCache`],
    align: (left, center, left),
    size: 9pt,
  )
]

#show: report.with(
  font: ("Times New Roman",),
  mono-font: ("DejaVu Sans Mono", "Fira Code", "Courier New"),
  font-size: 11pt,
  leading: 0.9em,
  lang: "id",
  region: "id",
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  justify: true,
  first-line-indent: 17pt,
  par-spacing: 0.65em,
  heading-numbering: "bab",
  heading-align: center,
  heading-size: 20pt,
  code-size: 8.5pt,
  code-padding: 4pt,
  code-numbering: "",
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  appendix: appendix-content,
  appendix-position: "before",
  labels: labels,
)

#cover(
  title: [Cache dan Queue],
  author: [Atalariq Barra Hadinugraha],
  id: [25/557554/SV/26192],
  class: [B2],
  course: [Praktikum Pemrograman Web Lanjutan],
  course-code: [PPWL],
  lecturer: [Achmad Choirudin Emcha, S.Kom., M.Eng.],
  meeting: [13],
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

= Pendahuluan

== Latar Belakang

Aplikasi portofolio sudah memiliki halaman publik, panel admin, pencarian,
filter, sorting, pagination, REST API, rate limiting, dan form kontak. Sebagian
besar halaman publik membaca tabel yang sama pada setiap kunjungan: proyek
unggulan untuk beranda, kategori untuk dropdown di `/projects`, skill untuk
`/about`, serta experience dan education untuk dua halaman riwayat. Isi tabel
itu hanya berubah ketika admin menyimpan data, tetapi query-nya dijalankan ulang
untuk setiap pengunjung.

Form kontak menambah beban lain. Setelah pesan divalidasi dan disimpan,
notifikasi dijalankan di dalam request yang sama. Pengunjung menunggu pekerjaan
yang tidak memengaruhi jawaban form. Jika notifikasi lambat atau gagal, seluruh
request ikut tertahan, padahal pesan sudah tersimpan di database.

Pertemuan ini memindahkan dua beban tersebut. Hasil query yang jarang berubah
disimpan sebagai salinan sementara di cache, sedangkan notifikasi dikerjakan
oleh worker di belakang layar. Keduanya menimbulkan pertanyaan baru: salinan
cache bisa basi setelah admin mengubah data, dan job yang gagal harus terlihat
serta bisa diulang. Laporan ini membahas implementasi tersebut pada commit
`ebb1a5a091366724e84d669ce4be855611f2000c` @repo_p13.

== Rumusan Masalah

Berdasarkan latar belakang tersebut, masalah yang dirumuskan adalah:

+ Data mana yang layak di-cache, dan bagaimana pengurangan query dibuktikan
  dengan angka, bukan dengan klaim?
+ Kapan cache harus dihapus agar perubahan dari panel admin langsung terlihat
  pada kunjungan berikutnya?
+ Bagaimana notifikasi pesan kontak dipindahkan ke antrean, lalu dipantau dan
  diulang ketika gagal?

== Tujuan Praktikum

+ Menentukan data yang cocok dan tidak cocok disimpan di cache.
+ Memakai `Cache::remember()` untuk membaca dan `Cache::forget()` untuk
  invalidasi.
+ Membuktikan cache bekerja melalui jumlah query sebelum dan sesudah
  implementasi.
+ Membedakan proses synchronous dan asynchronous beserta konsekuensinya pada
  response.
+ Membuat job, melakukan dispatch, dan menjalankan worker.
+ Menangani failed job, membaca daftarnya, dan mengulanginya setelah kode
  diperbaiki.
+ Menambahkan widget admin untuk status cache dan jumlah job.

#pagebreak()

= Dasar Teori

== Cache dan pola cache-aside

Cache adalah salinan hasil kerja yang disimpan sementara agar pembacaan
berikutnya tidak mengulang pekerjaan yang sama. Cache bukan database. Isinya
bisa hilang, kedaluwarsa, atau tertinggal dari sumber aslinya. Pola yang dipakai
aplikasi ini adalah cache-aside: aplikasi membaca cache lebih dulu; jika nilainya
tidak ada, aplikasi mengambil dari database, menyimpan hasilnya ke cache, lalu
memakainya. Ketika data berubah, aplikasi menulis ke database dan menghapus
salinan di cache @azure_cache_aside.

Laravel membungkus urutan itu dalam `Cache::remember($key, $seconds, $closure)`.
Jika key ada, closure tidak dijalankan. Jika key tidak ada, closure dijalankan
sekali, hasilnya disimpan selama `$seconds`, lalu dikembalikan
@laravel_cache. Pada aplikasi ini closure berisi query Eloquent yang sudah
memuat relasi, sehingga hasil yang disimpan adalah koleksi model lengkap dengan
relasinya.

Data yang cocok di-cache memiliki tiga sifat: sering dibaca, jarang berubah, dan
sama untuk semua pengunjung. Data yang tidak cocok adalah hasil pencarian dan
filter karena kombinasi parameternya tidak terbatas, serta data per pengguna
karena setiap orang melihat isi yang berbeda. Beranda, kategori, skill,
experience, dan education memenuhi tiga sifat pertama. Daftar proyek di
`/projects` justru tidak di-cache karena isinya bergantung pada `search`,
`category`, `technology`, `sort`, dan halaman.

#fig(
  cache-flow(),
  caption: [Alur cache-aside pada halaman publik. Cabang ke kanan adalah cache miss.],
)

== Time to live dan data basi

Angka detik pada `remember()` adalah time to live (TTL). TTL membatasi berapa
lama salinan boleh dipakai sebelum dianggap kedaluwarsa. TTL bukan jaminan
konsistensi. Perhatikan urutan berikut pada cache beranda dengan TTL 30 menit:

+ Pukul 10.00 beranda dibuka. Cache kosong, query berjalan, lima proyek unggulan
  disimpan sampai pukul 10.30.
+ Pukul 10.05 admin menandai proyek keenam sebagai unggulan. Database berisi
  enam proyek.
+ Pukul 10.10 pengunjung membuka beranda. Cache masih berlaku, sehingga yang
  tampil tetap lima proyek lama.
+ Pukul 10.30 cache kedaluwarsa. Query berjalan lagi dan enam proyek muncul.

Selisih antara pukul 10.05 dan 10.30 adalah jendela data basi. Semakin panjang
TTL, semakin lama jendela itu. Semakin pendek TTL, semakin sering query diulang
dan semakin kecil manfaat cache. Karena itu TTL hanya berfungsi sebagai jaring
pengaman, bukan sebagai mekanisme utama menjaga kesesuaian data.

== Invalidation

Invalidation adalah tindakan menjaga salinan cache agar sesuai dengan database.
Ada tiga cara yang umum, dengan konsekuensi berbeda.

#tab(
  caption: [Tiga cara menjaga cache tetap sesuai database.],
  columns: (1.3fr, 2.4fr, 2.2fr),
  header: ([Cara], [Mekanisme], [Catatan]),
  [Kedaluwarsa otomatis], [Angka detik pada `remember()`], [Basi selama TTL, tetapi tidak perlu kode tambahan],
  [Hapus saat data berubah], [`Cache::forget()` setelah menyimpan], [Langsung segar; satu jalur tulis yang terlewat membuat data basi],
  [Hapus semua], [`php artisan cache:clear`], [Untuk debugging, bukan untuk alur aplikasi],
  align: (left, left, left),
  size: 9pt,
)

Cara kedua menuntut pemetaan yang eksplisit. Untuk setiap key, pertanyaannya:
tabel apa saja yang memengaruhi isinya, dan method mana yang mengubah tabel itu?
Proyek unggulan memuat nama kategori karena relasinya ikut dimuat. Mengganti
nama kategori karena itu harus menghapus dua key: daftar kategori untuk dropdown
dan daftar proyek unggulan. Urutan operasinya juga penting: simpan ke database
lebih dulu, baru hapus cache. Membalik urutan itu membuka celah ketika pembaca
lain mengisi ulang cache dengan data lama sebelum database selesai diperbarui
@azure_cache_aside.

== Mengukur cache dengan jumlah query

Cache yang tidak diukur hanya menambah lapisan yang sulit dipertanggungjawabkan.
Alat ukurnya sederhana: catat jumlah query sebelum implementasi, lalu bandingkan
pada muatan pertama dan muatan kedua setelah implementasi. Muatan pertama
memperlihatkan biaya mengisi cache, muatan kedua memperlihatkan manfaatnya.

Driver cache menentukan arti angka itu. Dengan `CACHE_STORE=database`, setiap
pembacaan cache adalah satu query `select` ke tabel `cache`. Karena itu jumlah
query total bisa tetap sama meskipun query ke tabel domain hilang. Laporan ini
memisahkan dua angka: total query dan query domain, yaitu query yang tidak
menyentuh tabel `cache`. Angka domain menunjukkan pekerjaan yang benar-benar
dihilangkan dari database aplikasi.

== Sinkron dan asinkron

Pada alur sinkron, seluruh pekerjaan selesai sebelum response dikirim:
validasi, simpan pesan, notifikasi, lalu redirect. Waktu notifikasi masuk ke
waktu tunggu pengunjung. Pada alur asinkron, request hanya melakukan validasi,
menyimpan pesan, dan meletakkan job di antrean. Response dikirim lebih dulu,
sedangkan worker mengambil job dan menjalankan notifikasi di proses terpisah
@laravel_queues.

Antrean pada aplikasi ini memakai driver `database`. Job disimpan sebagai baris
pada tabel `jobs`, sehingga tidak perlu Redis. Worker adalah proses PHP yang
dijalankan dengan `php artisan queue:work` dan hidup terpisah dari
`php artisan serve`. Jika worker berhenti, baris pada `jobs` bertambah dan tidak
ada yang memprosesnya. Karena itu jumlah baris `jobs` dapat dipakai sebagai
indikator bahwa worker sedang mati.

#fig(
  queue-flow(),
  caption: [Alur job dari request sampai worker. Cabang gagal menuju failed_jobs.],
)

== Worker, retry, dan failed job

Job yang gagal tidak hilang tanpa jejak. Properti `$tries` menentukan berapa kali
job dicoba sebelum menyerah. Setelah batas itu tercapai, Laravel memindahkan job
ke tabel `failed_jobs` dan memanggil method `failed()` jika ada. Method itu
tempat yang tepat untuk menulis log yang menyebut identitas data, misalnya
`contact_message_id`, agar kegagalan bisa ditelusuri @laravel_queues.

Tiga perintah dipakai untuk mengelola kegagalan. `php artisan queue:failed`
menampilkan daftar beserta UUID, `php artisan queue:retry all` mengembalikan
semua job ke antrean, dan `php artisan queue:flush` menghapus catatan gagal.
Mengulang job hanya aman jika pekerjaannya idempoten. Job notifikasi pada
aplikasi ini hanya menulis log, sehingga menjalankannya dua kali tidak
menggandakan pesan atau mengubah data.

== Driver database dan kelas yang boleh di-unserialize

Cache driver `database` menyimpan nilai dalam bentuk terserialisasi. Saat
dibaca, nilai itu di-unserialize menjadi objek. PHP menyediakan opsi
`allowed_classes` untuk membatasi kelas yang boleh dibentuk; kelas yang tidak
diizinkan menjadi `__PHP_Incomplete_Class` dan propertinya tidak bisa diakses
@php_unserialize. Laravel 13 memakai mekanisme itu dan menetapkan
`serializable_classes` bernilai `false` pada `config/cache.php`, artinya tidak
ada kelas yang diizinkan secara default. Nilai itu perlu diisi secara eksplisit
ketika cache menyimpan model Eloquent.

Konsekuensinya penting untuk dipahami sebelum menulis kode cache. Koleksi model
yang disimpan ke cache akan kembali sebagai objek tidak lengkap jika kelasnya
tidak terdaftar, dan gejalanya muncul jauh dari sumber masalah: view melaporkan
properti yang tidak ada, bukan pesan konfigurasi. Bagian hasil membahas temuan
ini pada implementasi sebenarnya.

#pagebreak()

= Hasil dan Pembahasan

== Lingkungan dan reproduksi

Pekerjaan dilakukan pada repository `ppwl-portfolio` di branch `pertemuan13`,
dengan commit acuan `ebb1a5a091366724e84d669ce4be855611f2000c`. Lingkungan
pengujian memakai PHP 8.4.26, Laravel 13.32.0, Node.js 24.22.3, dan SQLite dari
lingkungan Nix. Repositori mem-pin PHP 8.5.12 dan Node.js 24.21.0 melalui
`.mise.toml`; selisih versi patch ini tidak mengubah API yang dipakai. Berkas
konfigurasi proyek tetap memakai MariaDB 11 melalui `compose.yaml`; verifikasi
manual di mesin ini memakai SQLite karena socket Docker tidak dapat diakses oleh
pengguna. Pengukuran query memakai `SESSION_DRIVER=file` agar query sesi tidak
masuk hitungan; skripnya ada di `database/scripts/measure-queries.php`.
Pengujian otomatis juga memakai SQLite in-memory sesuai `phpunit.xml`.

Perintah `mise run setup` pada commit ini sudah menjalankan `composer install`
sebelum `php artisan key:generate`, sehingga clone bersih tidak berhenti pada
`vendor/autoload.php` yang belum ada.

#codeblock(
  ```bash
  git clone https://github.com/atalariq/ppwl-portfolio.git
  cd ppwl-portfolio
  git checkout ebb1a5a091366724e84d669ce4be855611f2000c
  mise run setup
  php artisan serve
  ```,
  file: "terminal",
)

Untuk pekerjaan antrean, terminal kedua menjalankan worker:

#codeblock(
  ```bash
  php artisan queue:work
  ```,
  file: "terminal",
)

== Baseline jumlah query

Baseline diambil dari commit `93d0833`, yaitu versi sebelum cache ditambahkan.
Skrip pengukuran mendaftarkan `DB::listen()` sekali, mengosongkan cache, lalu
meminta setiap halaman dua kali melalui HTTP kernel. Jumlah query dihitung untuk
setiap permintaan, dengan pencatatan terpisah untuk query ke tabel `cache`.

#codeblock(
  ```php
  $GLOBALS['total'] = 0;
  DB::listen(function ($query) {
      $GLOBALS['total']++;
      if (! str_contains($query->sql, '"cache"')) {
          $GLOBALS['domain']++;
      }
  });

  foreach (['/' => 'home', '/about' => 'about'] as $path => $label) {
      cache()->flush();
      $kernel->handle(Request::create($path, 'GET'));
      // muatan kedua dihitung dengan pola yang sama
  }
  ```,
  file: "measure-baseline.php",
)

Hasil baseline pada halaman yang akan di-cache:

#tab(
  caption: [Jumlah query pada commit 93d0833, sebelum cache.],
  columns: (1.5fr, 1.1fr, 1.1fr),
  header: ([Halaman], [Query], [Keterangan]),
  [Beranda], [5], [Profil, proyek unggulan, kategori, teknologi, gambar],
  [#raw("/about")], [3], [Profil, kontak, skill],
  [#raw("/experience")], [1], [Daftar experience],
  [#raw("/education")], [1], [Daftar education],
  [#raw("/projects")], [7], [Filter, kategori, teknologi, pagination],
  align: (left, center, left),
  size: 9pt,
)

== Menerapkan cache pada halaman publik

Lima key didefinisikan pada satu kelas agar penulisan key tidak tersebar dan
tidak salah ketik. Kelas itu juga menyediakan satu method untuk menghapus
beberapa key sekaligus, karena beberapa operasi admin memengaruhi lebih dari satu
key.

#codeblock(
  ```php
  final class PortfolioCache
  {
      public const FEATURED = 'portfolio.featured';
      public const CATEGORIES = 'portfolio.categories';
      public const SKILLS = 'portfolio.skills';
      public const EXPERIENCES = 'portfolio.experiences';
      public const EDUCATIONS = 'portfolio.educations';

      public static function forget(string ...$keys): void
      {
          foreach ($keys as $key) {
              Cache::forget($key);
          }
      }
  }
  ```,
  file: "app/Support/PortfolioCache.php",
)

Beranda memakai `remember()` dengan TTL 30 menit. Query yang disimpan sudah
memuat kategori, teknologi, dan gambar, sehingga view tidak perlu mengambil
relasi tambahan saat cache hit.

#codeblock(
  ```php
  public function home(): View
  {
      $featuredProjects = Cache::remember(PortfolioCache::FEATURED, 1800, fn () =>
          Project::query()
              ->published()
              ->featured()
              ->with(['category', 'technologies', 'images'])
              ->orderByDesc('project_date')
              ->orderByDesc('id')
              ->take(5)
              ->get());

      return view('home', [
          'profile' => AboutProfile::current(),
          'featuredProjects' => $featuredProjects,
      ]);
  }
  ```,
  file: "app/Http/Controllers/PortfolioController.php",
)

Halaman lain mengikuti pola yang sama dengan TTL 60 menit. Pada `/projects`,
hanya daftar kategori untuk dropdown yang di-cache; query proyek tetap berjalan
karena bergantung pada filter.

#tab(
  caption: [Key cache, isi, dan time to live.],
  columns: (1.7fr, 1.4fr, 0.5fr, 1.4fr),
  header: ([Key], [Isi], [TTL], [Sumber]),
  [`portfolio.featured`], [5 proyek unggulan + relasi], [30 mnt], [`projects`],
  [`portfolio.categories`], [Kategori untuk dropdown], [60 mnt], [`categories`],
  [`portfolio.skills`], [Skill untuk halaman about], [60 mnt], [`skills`],
  [`portfolio.experiences`], [Riwayat organisasi], [60 mnt], [`experiences`],
  [`portfolio.educations`], [Riwayat pendidikan], [60 mnt], [`educations`],
  align: (left, left, center, left),
  size: 9pt,
)

== Hasil pengukuran

Pengukuran dijalankan pada commit `17fe485b5aed62831295f75bce88051bf986370b`,
sebelum perbaikan invalidasi teknologi, dengan prosedur yang sama seperti
baseline, ditambah `CACHE_STORE=database`, `QUEUE_CONNECTION=database`, dan
`SESSION_DRIVER=file`. Kolom "pertama" adalah muatan yang mengisi cache,
sedangkan "kedua" adalah muatan yang seharusnya memakai cache.

#tab(
  caption: [Jumlah query sebelum dan sesudah cache, dipisahkan antara total dan query domain.],
  columns: (1.3fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr),
  header: ([Halaman], [Sebelum], [Pertama], [Kedua], [Domain 1], [Domain 2]),
  [Beranda], [5], [7], [2], [5], [1],
  [#raw("/about")], [3], [5], [3], [3], [2],
  [#raw("/experience")], [1], [3], [1], [1], [0],
  [#raw("/education")], [1], [3], [1], [1], [0],
  [#raw("/projects")], [7], [9], [7], [7], [6],
  align: (left, center, center, center, center, center),
  size: 9pt,
)

Angka pada muatan pertama lebih tinggi daripada baseline karena dua query
tambahan: satu `insert` untuk mengisi cache dan satu `select` untuk membaca
kembali nilai yang baru disimpan. Muatan kedua menunjukkan manfaat sebenarnya.
Beranda turun dari lima query domain menjadi satu, karena query proyek beserta
tiga eager load-nya digantikan satu pembacaan cache. Experience dan education
turun dari satu query domain menjadi nol, meskipun total query tetap satu karena
pembacaan cache juga query.

Halaman `/about` hanya turun dari tiga menjadi dua query domain. Skill memang hilang dari
query domain, tetapi profil dan kontak tidak di-cache, sehingga keduanya tetap
berjalan. `/projects` hanya turun satu query domain karena daftar proyek sengaja
tidak di-cache. Kedua angka ini menunjukkan batas manfaat cache pada halaman yang
masih memuat data dinamis.

== Invalidation pada controller dan model

Pemetaan key mengikuti tabel yang memengaruhi isinya. Proyek mengubah
`portfolio.featured`. Kategori mengubah dua key, `portfolio.categories` dan
`portfolio.featured`, karena card proyek unggulan memuat nama kategori. Skill
mengubah `portfolio.skills`. Teknologi mengubah `portfolio.featured` karena card
yang sama juga memuat nama teknologi. Experience dan Education mengubah key
masing-masing. Baris `featured` pada hasil bulk juga harus menghapus key, karena
aksi itu mengubah proyek tanpa melewati form edit.

#tab(
  caption: [Matriks invalidasi per tabel dan aksi.],
  columns: (1.4fr, 2.2fr, 1.8fr),
  header: ([Tabel], [Aksi], [Key yang dihapus]),
  [`projects`], [store, update, quickUpdate, bulk, destroy], [`featured`],
  [`project_images`], [store, update, destroy], [`featured`],
  [`categories`], [store, update, quickUpdate, \ bulk, bulkStore, destroy], [`categories`, `featured`],
  [`skills`], [store, update, quickUpdate, \ bulk, bulkStore, destroy], [`skills`],
  [`technologies`], [update, quickUpdate, bulk, destroy], [`featured`],
  [`experiences`], [save, delete], [`experiences`],
  [`educations`], [save, delete], [`educations`],
  align: (left, left, left),
  size: 9pt,
)

#codeblock(
  ```php
  public function update(Request $request, Project $project): RedirectResponse
  {
      $validated = $this->validateProject($request);

      // ... simpan thumbnail dan sinkronisasi teknologi

      $project->update($validated);
      $project->technologies()->sync($technologyIds);

      PortfolioCache::forget(PortfolioCache::FEATURED);

      return redirect()->route('admin.projects.index')
          ->with('success', 'Project updated.');
  }
  ```,
  file: "app/Http/Controllers/ProjectController.php",
)

Kategori memakai dua key karena card proyek unggulan memuat nama kategori.
Mengganti nama kategori mengubah dropdown dan card sekaligus.

#codeblock(
  ```php
  $category->update($request->only('name'));

  PortfolioCache::forget(PortfolioCache::CATEGORIES, PortfolioCache::FEATURED);

  return redirect()->route('admin.categories.index')
      ->with('success', 'Category updated.');
  ```,
  file: "app/Http/Controllers/CategoryController.php",
)

Experience dan Education belum memiliki CRUD admin. Keduanya hanya diisi melalui
seeder, sehingga invalidasi dipasang di model, bukan di controller. Pola ini
tetap menangkap perubahan dari seeder, tinker, maupun kode yang akan datang.

#codeblock(
  ```php
  protected static function booted(): void
  {
      static::saved(fn () => PortfolioCache::forget(PortfolioCache::EXPERIENCES));
      static::deleted(fn () => PortfolioCache::forget(PortfolioCache::EXPERIENCES));
  }
  ```,
  file: "app/Models/Experience.php",
)

== Demonstrasi data basi

Untuk membuktikan bahwa cache benar-benar bisa tertinggal, satu proyek unggulan
diubah langsung melalui query database, melewati controller dan invalidasi.
Setelah beranda dimuat, cache berisi lima proyek sedangkan database berisi empat.

#codeblock(
  ```text
  DB::table('projects')->where('is_featured', true)->count()  // 4
  Cache::get('portfolio.featured')->count()                    // 5
  ```,
  file: "tinker",
)

Beranda masih menampilkan lima card karena memakai salinan cache. Setelah
`Cache::forget('portfolio.featured')`, permintaan berikutnya menjalankan query
baru dan menampilkan empat card. Demonstrasi ini memperlihatkan dua hal
sekaligus: cache bekerja, dan tanpa invalidasi data lama tetap terlihat sampai
TTL habis.

== Widget status cache

Dashboard admin mendapat kartu yang menampilkan status lima key melalui
`Cache::has()`, beserta tombol yang mengirim `POST /admin/cache/clear`. Route
berada di grup admin yang dilindungi middleware `auth` dan `admin`, dan form
memakai token CSRF. Method `clearCache()` menghapus kelima key lalu kembali ke
dashboard dengan pesan sukses.

#fig(
  image("assets/admin-dashboard.png", width: 80%),
  caption: [Dashboard dengan widget cache dan antrean. Kelima key berstatus Tersimpan.],
)

#v(0.8em)

#fig(
  image("assets/admin-dashboard-cache-cleared.png", width: 80%),
  caption: [Setelah tombol ditekan, kelima key berstatus Kosong dan konfirmasi tampil.],
)

Widget ini bukan hiasan. Sebelum tombol ada, pembersihan cache hanya bisa
dilakukan lewat tinker atau `php artisan cache:clear` yang menghapus seluruh isi
cache, termasuk counter rate limit. Tombol ini menghapus lima key portofolio
tanpa menyentuh data lain.

== Job notifikasi kontak

Job dibuat dengan `php artisan make:job SendContactNotification`. Model yang
dipakai adalah `ContactMessage`, bukan `Contact`, karena `Contact` sudah dipakai
untuk tautan kontak pada halaman About. Job mengimplementasikan `ShouldQueue`,
membatasi percobaan menjadi dua, dan menulis log yang memuat ID pesan.

#codeblock(
  ```php
  class SendContactNotification implements ShouldQueue
  {
      use Queueable;

      public int $tries = 2;

      public function __construct(public ContactMessage $contactMessage) {}

      public function handle(): void
      {
          sleep(3);

          Log::info('Notifikasi pesan kontak dikirim.', [
              'contact_message_id' => $this->contactMessage->id,
              'name' => $this->contactMessage->name,
              'email' => $this->contactMessage->email,
          ]);
      }

      public function failed(Throwable $exception): void
      {
          Log::error('Notifikasi pesan kontak gagal dikirim.', [
              'contact_message_id' => $this->contactMessage->id,
              'error' => $exception->getMessage(),
          ]);
      }
  }
  ```,
  file: "app/Jobs/SendContactNotification.php",
)

`sleep(3)` adalah simulasi pekerjaan lambat agar perbedaan sinkron dan asinkron
terlihat pada pengukuran. Controller hanya menambah satu baris dispatch setelah
pesan tersimpan.

#codeblock(
  ```php
  $contactMessage = ContactMessage::create($validated);

  SendContactNotification::dispatch($contactMessage);

  return back()->with('success', 'Pesan berhasil dikirim. Terima kasih!');
  ```,
  file: "app/Http/Controllers/ContactMessageController.php",
)

Dengan worker dimatikan, satu pesan dikirim melalui form. Response kembali
tanpa menunggu job, sedangkan tabel `jobs` berisi satu baris. Setelah worker
dijalankan, job selesai dalam tiga detik dan baris `jobs` kembali kosong.

#codeblock(
  ```text
  2026-11-28 18:36:54 App\Jobs\SendContactNotification ............... RUNNING
  2026-11-28 18:36:57 App\Jobs\SendContactNotification ............... 3s DONE
  ```,
  file: "terminal",
)

#codeblock(
  ```text
  [2026-11-28 18:36:57] local.INFO: Notifikasi pesan kontak dikirim. {"contact_message_id":1,"name":"Atalariq","email":"atalariq.dev@outlook.com"}
  ```,
  file: "terminal",
)

#fig(
  image("assets/contact-success.png", width: 78%),
  caption: [Form kontak setelah pesan tersimpan. Notifikasi belum tentu selesai saat halaman ini tampil.],
)

== Failed job dan retry

Kegagalan disimulasikan dengan melempar `RuntimeException` dari `handle()`,
kemudian satu pesan dikirim dan worker dijalankan dua kali. Kedua percobaan
berakhir `FAIL`, sesuai `$tries = 2`. Job lalu tercatat pada `failed_jobs` dengan
UUID, dan method `failed()` menulis log yang menyebut ID pesan.

#codeblock(
  ```text
  2026-11-28 18:37:16 App\Jobs\SendContactNotification ............... RUNNING
  2026-11-28 18:37:16 App\Jobs\SendContactNotification .......... 12.91ms FAIL
  2026-11-28 18:37:20 App\Jobs\SendContactNotification ............... RUNNING
  2026-11-28 18:37:20 App\Jobs\SendContactNotification .......... 27.67ms FAIL

  $ php artisan queue:failed
  2026-11-28 18:37:20 1ca854ca-d302-4020-8e04-298bbf46a415  database@default App\Jobs\SendContactNotification

  [2026-11-28 18:37:20] local.ERROR: Notifikasi pesan kontak gagal dikirim. {"contact_message_id":2,"error":"Simulasi gagal"}
  ```,
  file: "terminal",
)

Setelah penyebab kegagalan dihapus, job diulang dengan `queue:retry all`. Worker
memproses tiga job yang menunggu, termasuk job gagal tadi, dan log mencatat
`contact_message_id` 2 sebagai berhasil. Tabel `failed_jobs` kembali kosong.

#codeblock(
  ```text
  $ php artisan queue:retry all
  1ca854ca-d302-4020-8e04-298bbf46a415 .......................... 26.85ms DONE

  $ php artisan queue:work --stop-when-empty
  App\Jobs\SendContactNotification ............... 3s DONE
  App\Jobs\SendContactNotification ............... 3s DONE
  App\Jobs\SendContactNotification ............... 3s DONE
  Worker STOPPED Queue empty

  [2026-11-28 18:38:57] local.INFO: Notifikasi pesan kontak dikirim. {"contact_message_id":2,"name":"Atalariq","email":"atalariq.dev@outlook.com"}
  ```,
  file: "terminal",
)

Karena job hanya menulis log, pengulangan tidak menggandakan pesan pada
`contact_messages`. Jika job kelak mengirim email, sifat idempoten itu harus
dijaga, misalnya dengan memeriksa apakah notifikasi untuk ID tersebut sudah
pernah dikirim.

== Serializable classes pada driver database

Implementasi pertama menghasilkan gejala yang tidak menunjuk ke konfigurasi.
Halaman proyek memunculkan peringatan bahwa properti `slug` dibaca dari string,
lalu dari array, lalu dari `false`. Pemeriksaan nilai cache menunjukkan objek
`__PHP_Incomplete_Class`, bukan koleksi model. Penyebabnya
`serializable_classes` bernilai `false` pada `config/cache.php`: Laravel membaca
nilai cache dengan `allowed_classes` terbatas, sehingga kelas yang tidak
terdaftar tidak dibentuk kembali @php_unserialize.

Perbaikannya adalah mendaftarkan kelas yang memang disimpan: lima model domain,
model gambar, koleksi Eloquent, pivot untuk relasi banyak-ke-banyak, dan Carbon
untuk kolom tanggal.

#codeblock(
  ```php
  'serializable_classes' => [
      Category::class,
      Education::class,
      Experience::class,
      Project::class,
      ProjectImage::class,
      Skill::class,
      Technology::class,
      Carbon\Carbon::class,
      Collection::class,
      Pivot::class,
      Illuminate\Support\Carbon::class,
  ],
  ```,
  file: "config/cache.php",
)

Setelah daftar itu diisi, peringatan hilang dan pengukuran query pada bagian
sebelumnya menjadi sah. Daftar ini sengaja eksplisit, bukan `true`. Mengizinkan
semua kelas mengembalikan risiko gadget chain yang justru ingin dicegah oleh
nilai default Laravel.

== Widget antrean

Dashboard menambahkan dua angka: `Queue::size()` untuk job yang menunggu dan
hitungan baris `failed_jobs` untuk job yang gagal. Keduanya dihitung saat
dashboard dibuka, sehingga angka berubah tanpa perlu halaman terpisah.

#codeblock(
  ```php
  'pendingJobs' => Queue::size(),
  'failedJobs' => DB::table('failed_jobs')->count(),
  ```,
  file: "app/Http/Controllers/DashboardController.php",
)

Pada Gambar 3 dan Gambar 4, angka Pending jobs bernilai 1 karena satu pesan
dikirim saat worker dimatikan, dan Failed jobs bernilai 1 karena simulasi
kegagalan belum diulang. Setelah retry pada bagian 3.9, kedua angka kembali nol.
Angka ini juga berfungsi sebagai indikator sederhana: jika Pending jobs terus
bertambah, worker tidak berjalan.

== Pengujian otomatis

Seluruh suite berisi 115 pengujian dengan 477 assertion dan lulus. Sebanyak 15
pengujian baru mencakup cache dan antrean. Pengujian cache memakai store `array`
agar hit dan miss bisa dibuat dalam satu proses, sedangkan pengujian antrean
memakai `Queue::fake()` sehingga job tidak benar-benar dijalankan dan `sleep(3)`
tidak memperlambat suite.

#tab(
  caption: [Berkas pengujian baru dan perilaku yang dicakup.],
  columns: (2.3fr, 3.2fr),
  header: ([Berkas], [Perilaku]),
  [`PortfolioCacheTest`], [Cache terisi, muatan kedua tanpa query proyek, invalidasi project/category/skill/technology, model event, tombol bersihkan, akses tamu],
  [`ContactQueueTest`], [Dispatch job, `$tries`, log `failed()`, angka widget antrean],
  align: (left, left),
  size: 9pt,
)

#codeblock(
  ```text
  Tests:    115 passed (477 assertions)
  Duration: 16.61s
  ```,
  file: "test output",
)

Pengujian query tidak hanya memeriksa `Cache::has()`. Ia menghapus query log,
meminta halaman kedua kalinya, lalu memastikan tidak ada query yang menyentuh
tabel `projects`. Pemeriksaan ini menangkap kesalahan yang tidak terlihat dari
assertion status 200, misalnya cache yang terisi tetapi tidak pernah dibaca.

== Adaptasi terhadap kondisi proyek

Proyek ini memakai Laravel 13 dan sudah memiliki `ContactMessage` dari
pertemuan 12. API cache dan queue yang dipakai sama dengan Laravel 12, sehingga
perbedaan versi tidak mengubah kode. Nama model disesuaikan agar tidak
bertabrakan dengan `Contact` yang menyimpan tautan kontak halaman About.

Experience dan Education belum punya CRUD admin, sehingga invalidasi dipasang
pada model event. Jika kelak keduanya mendapat CRUD, pemanggilan `forget()` dapat
dipindahkan ke controller tanpa mengubah key. Verifikasi manual memakai SQLite
karena socket Docker tidak dapat diakses; konfigurasi yang dibagikan tetap
MariaDB 11, dan seluruh pengujian otomatis memakai SQLite in-memory.

#pagebreak()

= Penutup

== Kesimpulan

Lima key cache dipakai untuk data yang sering dibaca dan jarang berubah:
`portfolio.featured` dengan TTL 30 menit, serta `portfolio.categories`,
`portfolio.skills`, `portfolio.experiences`, dan `portfolio.educations` dengan
TTL 60 menit. Query domain beranda turun dari lima menjadi satu pada muatan
kedua, sedangkan experience dan education turun dari satu menjadi nol. Halaman
`/projects` hanya turun satu query karena daftar proyeknya sengaja tetap
dinamis.

Invalidasi dipasang pada setiap jalur tulis. Proyek menghapus `featured`,
kategori menghapus `categories` dan `featured`, skill menghapus `skills`,
teknologi menghapus `featured`, dan perubahan experience atau education dihapus
melalui model event. Demonstrasi
data basi menunjukkan cache berisi lima proyek sementara database berisi empat,
lalu kembali sesuai setelah `Cache::forget()`.

Notifikasi kontak dipindahkan ke job `SendContactNotification` dengan dua
percobaan. Response form kembali tanpa menunggu notifikasi, job tercatat di
tabel `jobs`, dan kegagalan tercatat di `failed_jobs` beserta ID pesan pada log.
Setelah kode diperbaiki, `queue:retry all` mengembalikan job ke antrean dan
pekerjaan selesai. Seluruh alur diverifikasi oleh 115 pengujian dengan 477
assertion.

== Saran

Cache dapat ditingkatkan dengan driver Redis agar pembacaan tidak lagi menjadi
query tambahan, atau dengan `Cache::flexible()` untuk menyajikan data basi
sambil menyegarkan di belakang layar. Cache tag tidak tersedia pada driver
`database`, sehingga pemetaan key manual tetap diperlukan selama driver ini
dipakai.

Antrean dapat ditingkatkan dengan Supervisor agar worker hidup kembali setelah
berhenti, Horizon untuk pemantauan, dan job unik agar satu pesan tidak
menghasilkan notifikasi ganda. Dashboard dapat menambahkan tombol retry dan
tautan ke detail failed job, sedangkan pengujian end-to-end dapat memeriksa
perubahan status cache dari sisi browser.
