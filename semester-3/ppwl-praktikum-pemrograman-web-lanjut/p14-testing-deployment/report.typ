#import "@atalariq/lab-report:5.0.0": *
#import "diagrams.typ": deploy-flow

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
  == Keluaran pengujian

  #codeblock(
    ```text
    Tests:    115 passed (477 assertions)
    Duration: 15.83s
    ```,
    file: "test output",
  )

  == Service Compose

  #codeblock(
    ```text
    db
    queue
    app
    ```,
    file: "docker compose config --services",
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
  title: [Testing dan Deployment],
  author: [Atalariq Barra Hadinugraha],
  id: [25/557554/SV/26192],
  class: [B2],
  course: [Praktikum Pemrograman Web Lanjutan],
  course-code: [PPWL],
  lecturer: [Achmad Choirudin Emcha, S.Kom., M.Eng.],
  meeting: [14],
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

Aplikasi portofolio sudah melewati tiga belas pertemuan. Di dalamnya ada halaman
publik, panel admin, REST API, rate limiting, cache, dan antrean notifikasi.
Fitur bertambah, tetapi cara membuktikan bahwa semuanya masih bekerja belum
pernah dibahas sebagai satu prosedur. Satu perubahan pada komponen bersama dapat
merusak halaman lain tanpa terlihat saat aplikasi dibuka manual.

Masalah kedua muncul saat aplikasi dipindahkan dari laptop ke server. Di laptop,
`php artisan serve`, database lokal, dan worker di terminal sudah cukup. Di
server, aplikasi harus berjalan di container, document root harus `public/`,
`APP_DEBUG` harus mati, aset dibangun saat image dibuat, dan worker antrean harus
hidup sebagai proses terpisah. Tanpa prosedur yang sama, hasil di server mudah
berbeda dari hasil di laptop.

Pertemuan ini menyatukan dua pekerjaan itu: feature test sebagai bukti perilaku
dan Docker Compose sebagai cara memindahkan aplikasi. Laporan ini memakai kode
pada branch `pertemuan14`, commit `9cb20d99` @repo_p14.

== Rumusan Masalah

+ Bagaimana feature test membuktikan bahwa halaman publik, autentikasi, form
  kontak, API, dan antrean masih bekerja setelah perubahan?
+ Bagaimana factory dan `phpunit.xml` menyiapkan data uji tanpa menyentuh
  database pengembangan?
+ Bagaimana Dockerfile multi-stage dan Docker Compose memindahkan aplikasi ke
  lingkungan production?
+ Bagaimana deployment diverifikasi, dan bagian mana yang belum dapat
  diselesaikan pada lingkungan praktikum ini?

== Tujuan Praktikum

+ Menjalankan suite feature test dan membaca jumlah test, assertion, serta
  durasinya.
+ Menjelaskan peran `phpunit.xml`, `RefreshDatabase`, dan factory dalam test.
+ Meninjau Dockerfile multi-stage serta service `app`, `queue`, dan `db` pada
  Docker Compose.
+ Menjalankan verifikasi deployment dan mencatat hasil yang benar-benar
  diperoleh.

#pagebreak()

= Dasar Teori

== Feature test dan batasnya

Feature test mengirim request HTTP ke aplikasi, menjalankan middleware, controller,
validasi, dan view, lalu memeriksa response. Test jenis ini berbeda dari unit
test yang memanggil satu method secara langsung. Feature test menangkap kesalahan
integrasi: route yang salah, middleware yang terlewat, validasi yang tidak
berjalan, atau view yang memakai data yang tidak ada @laravel_testing.

Konsekuensinya, feature test lebih lambat daripada unit test. Satu request
melewati seluruh kernel Laravel. Karena itu test dijalankan pada database
sementara dan cache sementara, bukan database pengembangan. Laravel menyediakan
trait `RefreshDatabase` untuk menjalankan migration sekali lalu membungkus setiap
test dalam transaksi, sehingga data test tidak tertinggal.

== PHPUnit dan `phpunit.xml`

PHPUnit adalah runner yang menjalankan test PHP; `php artisan test` memanggilnya
dengan output yang lebih ringkas @phpunit. Konfigurasi berada di `phpunit.xml`.
Bagian `<testsuites>` menentukan folder test, sedangkan `<php>` menimpa nilai
`.env` selama test berjalan.

#codeblock(
  ```xml
  <testsuites>
      <testsuite name="Unit">
          <directory>tests/Unit</directory>
      </testsuite>
      <testsuite name="Feature">
          <directory>tests/Feature</directory>
      </testsuite>
  </testsuites>

  <php>
      <env name="APP_ENV" value="testing"/>
      <env name="CACHE_STORE" value="array"/>
      <env name="DB_CONNECTION" value="sqlite"/>
      <env name="DB_DATABASE" value=":memory:"/>
      <env name="QUEUE_CONNECTION" value="sync"/>
      <env name="SESSION_DRIVER" value="array"/>
  </php>
  ```,
  file: "phpunit.xml",
)

Database `:memory:` hilang setelah proses test selesai. `CACHE_STORE=array`
membuat setiap test mulai tanpa cache, dan `QUEUE_CONNECTION=sync` membuat job
langsung berjalan. Job yang tidak ingin dijalankan di test tetap dibungkus
`Queue::fake()`.

== Factory dan data uji

Factory adalah resep data untuk satu model. Test memanggil
`Project::factory()->create()` untuk mendapatkan satu baris dengan nilai default,
lalu menimpa kolom yang ingin diuji. Seeder berbeda: seeder mengisi data awal
aplikasi, sedangkan factory membuat data untuk satu test @laravel_testing.

Proyek ini sudah memiliki `UserFactory` untuk akun test. Model domain lain
belum memakai factory karena test lama menulis data melalui helper privat
(`project()`, `admin()`) dan `Model::create()`. Pola itu tetap sah: yang penting
setiap test menyiapkan datanya sendiri dan tidak bergantung pada data seeder.
Laporan ini mencatat perbedaan tersebut sebagai adaptasi, bukan sebagai
kekurangan cakupan.

== Development dan production

#tab(
  caption: [Perbedaan lingkungan development dan production.],
  columns: (1.2fr, 1.6fr, 1.7fr),
  header: ([Aspek], [Development], [Production]),
  [`APP_ENV` / `APP_DEBUG`], [local / true], [production / false],
  [Web server], [`php artisan serve`], [nginx + php-fpm di container],
  [Database], [MariaDB lokal], [MariaDB 11 di service `db`],
  [Composer dan Vite], [`composer install`, `npm run dev`], [`--no-dev`, aset dibangun saat image],
  [Queue worker], [terminal manual], [service `queue` yang hidup],
  align: (left, left, left),
  size: 9pt,
)

`APP_DEBUG=true` menampilkan stack trace, path server, query SQL, dan potongan
`.env` di halaman error. Di server yang dapat diakses publik, informasi itu
bocor. Karena itu production memakai `APP_DEBUG=false` dan membaca error dari
`storage/logs/laravel.log`. Document root juga harus `public/`, bukan root
proyek, supaya `.env` tidak dapat diunduh.

== Docker, image, dan volume

Image adalah paket berisi sistem minimal, PHP, ekstensi, dan kode aplikasi.
Container adalah image yang sedang berjalan. Volume adalah penyimpanan yang
bertahan ketika container dihapus. Docker Compose menjalankan beberapa container
sekaligus dan menghubungkannya lewat nama service; aplikasi menghubungi database
di host `db`, bukan `127.0.0.1` @docker_compose.

Dockerfile proyek memakai multi-stage build. Tahap `vendor` memasang dependensi
Composer tanpa paket development. Tahap `assets` menjalankan `npm ci` dan
`npm run build`. Tahap `runtime` memakai `php:8.5-fpm-alpine`, memasang nginx,
supervisor, dan ekstensi PHP, lalu menyalin hasil dua tahap sebelumnya. Node dan
Composer tidak ikut ke image akhir @docker_multistage.

#fig(
  deploy-flow(),
  caption: [Alur container: browser ke app, app ke db, dan queue mengambil job dari db.],
)

== Deployment dan verifikasi

Deployment manual berjalan dari laptop ke server: build image, jalankan
container, jalankan migration, lalu `optimize`. Deploy ulang memakai image baru,
`migrate --force`, dan `optimize`; container `queue` diganti sehingga worker
memakai kode baru. Verifikasi tidak berhenti pada status container `Up`: homepage,
login, CRUD, API, rate limit, queue, `.env`, dan log harus diperiksa
@laravel_deployment.

#pagebreak()

= Hasil dan Pembahasan

== Lingkungan dan reproduksi

Pekerjaan dilakukan pada repository `ppwl-portfolio`, branch `pertemuan14`,
dengan commit acuan `9cb20d9910e1f99505a58d5b5ed47a344796c1f7`. Pengujian
memakai PHP 8.4.26, Laravel 13.32.0, Node.js 24.22.3, dan SQLite in-memory.
Docker yang tersedia adalah Docker 29.9.3 dengan Compose 5.7.1. Repositori
mem-pin PHP 8.5.12 dan Node.js 24.21.0 melalui `.mise.toml`; selisih versi patch
ini tidak mengubah API yang dipakai.

#codeblock(
  ```bash
  git clone https://github.com/atalariq/ppwl-portfolio.git
  cd ppwl-portfolio
  git checkout 9cb20d9910e1f99505a58d5b5ed47a344796c1f7
  mise run setup
  php artisan test
  ```,
  file: "terminal",
)

== Suite feature test

Suite berisi 115 test dan 477 assertion. Perintah `php artisan test` selesai
dalam 15,83 detik. Sebaran test per area:

#tab(
  caption: [Sebaran feature test per area.],
  columns: (1.7fr, 2.2fr, 0.7fr),
  header: ([Area], [Berkas], [Test]),
  [Autentikasi dan profil], [`AuthTest`, `PasswordResetTest`, `PasswordUpdateTest`, `ProfileTest`], [25],
  [Proyek], [`ProjectCrudTest`, `ProjectSearchFilterTest`, `ProjectAdminActionsTest`, `ProjectUploadTest`, `ProjectGalleryTest`, `UploadErrorTest`], [35],
  [Taksonomi], [`TaxonomyCrudTest`, `TaxonomyActionsTest`], [13],
  [Publik, cache, kontak], [`PublicPageTest`, `PortfolioCacheTest`, `ContactMessageTest`, `ContactQueueTest`, `AboutContactTest`, `DashboardTest`, `AdminMessageTest`], [34],
  [API], [`ProjectApiTest`, `CategoryApiTest`, `ApiRateLimitTest`], [7],
  [Unit], [`ExampleTest`], [1],
  align: (left, left, center),
  size: 9pt,
)

#codeblock(
  ```text
  Tests:    115 passed (477 assertions)
  Duration: 15.83s
  ```,
  file: "test output",
)

Test menangkap perilaku yang tidak terlihat dari pengecekan manual: route API
yang mengembalikan 404 untuk draft, rate limit yang menghasilkan 429 pada request
ke-61, validasi kontak yang kembali ke form, dan cache yang tidak menjalankan
query proyek pada muatan kedua. Test juga menjadi jaring pengaman saat cache dan
queue ditambahkan pada pertemuan sebelumnya.

== Factory dan helper

Proyek memakai `UserFactory` untuk akun admin dan non-admin. Model proyek,
kategori, dan skill dibuat lewat helper privat di test. Helper `project()` di
`PortfolioCacheTest`, misalnya, membuat satu proyek published dengan kategori,
status, dan tanggal yang dibutuhkan test. Pola ini membuat test lebih pendek
daripada menyiapkan factory lengkap untuk setiap model.

#codeblock(
  ```php
  private function project(array $attributes = []): Project
  {
      return Project::create(array_merge([
          'title' => 'Featured Project',
          'description' => 'A project used by the home page cache test.',
          'repository_url' => 'https://github.com/atalariq/ppwl-portfolio',
          'status' => 'published',
          'is_featured' => true,
          'project_date' => '2026-11-01',
      ], $attributes));
  }
  ```,
  file: "tests/Feature/PortfolioCacheTest.php",
)

`RefreshDatabase` tetap menjadi dasar isolasi. Setiap test mulai dari database
kosong, helper membuat data yang diperlukan, dan transaksi dibatalkan setelah
test. Factory domain dapat ditambahkan kemudian tanpa mengubah perilaku test.

== Dockerfile multi-stage

#tab(
  caption: [Tahap pada Dockerfile proyek.],
  columns: (0.9fr, 1.5fr, 2.4fr),
  header: ([Tahap], [Base], [Isi]),
  [`vendor`], [`composer:2`], [`composer install --no-dev`, `dump-autoload --optimize`],
  [`assets`], [`node:24-alpine`], [`npm ci`, `npm run build`, hasil `public/build`],
  [`runtime`], [`php:8.5-fpm-alpine`], [nginx, supervisor, ekstensi `pdo_mysql`, `zip`, `intl`, `gd`],
  align: (left, left, left),
  size: 9pt,
)

#codeblock(
  ```dockerfile
  FROM docker.io/library/php:8.5-fpm-alpine AS runtime

  RUN apk add --no-cache nginx supervisor icu-dev libzip-dev \
          libpng-dev libjpeg-turbo-dev freetype-dev oniguruma-dev \
      && docker-php-ext-install pdo_mysql zip intl \
      && docker-php-ext-configure gd --with-freetype --with-jpeg \
      && docker-php-ext-install gd

  COPY --from=vendor /app /var/www/html
  COPY --from=assets /app/public/build /var/www/html/public/build
  COPY docker/nginx.conf /etc/nginx/http.d/default.conf
  COPY docker/supervisord.conf /etc/supervisord.conf
  ```
  ,
  file: "Dockerfile",
)

Image akhir tidak membawa Node atau Composer. `docker/entrypoint.sh` menjalankan
`storage:link`, `package:discover`, `config:cache`, `route:cache`, dan
`view:cache` sebelum supervisor menyalakan nginx dan php-fpm.

== Compose production

`compose.prod.yaml` menjalankan tiga service: `app`, `queue`, dan `db`.
`app` membuka port 8080, memakai `.env.prod`, dan menunggu `db` sehat. `queue`
memakai image yang sama, berjalan sebagai `www-data`, dan menjalankan
`php artisan queue:work --sleep=3 --tries=3 --max-time=3600`. `db` memakai
MariaDB 11 dengan healthcheck dan volume `db-data`; upload disimpan di volume
`app-storage`.

#codeblock(
  ```yaml
  services:
    app:
      build: .
      env_file: [.env.prod]
      ports: ["8080:80"]
      depends_on:
        db:
          condition: service_healthy
      volumes:
        - app-storage:/var/www/html/storage/app/public

    queue:
      build: .
      user: www-data
      env_file: [.env.prod]
      command: ["php", "artisan", "queue:work", "--sleep=3", "--tries=3"]
      depends_on:
        db:
          condition: service_healthy

    db:
      image: docker.io/library/mariadb:11
      healthcheck:
        test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
  ```,
  file: "compose.prod.yaml",
)

Service `queue` ditambahkan pada pertemuan ini. Sebelumnya worker hanya
dijalankan manual di terminal, sehingga job pada deployment akan menumpuk.
Dengan service terpisah, worker hidup kembali setelah container berhenti dan
memakai kode baru setiap kali image diganti.

Perintah Compose membaca konfigurasi tanpa menjalankan container:

#codeblock(
  ```text
  db
  queue
  app
  ```,
  file: "docker compose config --services",
)

== Build dan batas lingkungan

Build dijalankan dengan:

#codeblock(
  ```bash
  docker compose -f compose.prod.yaml up -d --build
  ```,
  file: "terminal",
)

Build berhenti pada tahap `runtime`, saat `docker-php-ext-install` memasang
`gcc`, `autoconf`, dan dependensi kompilasi. Docker rootless kehilangan koneksi
ke daemon dan mengembalikan:

#codeblock(
  ```text
  target app: failed to receive status: rpc error:
  code = Unavailable desc = error reading from server: EOF
  ```,
  file: "terminal",
)

Daemon rootless hidup kembali, tetapi image dan container hilang. Mesin
praktikum memiliki 14 GiB RAM dengan 10 GiB terpakai dan 8,8 GiB swap terpakai; kompilasi
ekstensi PHP di dalam build tidak selesai pada kondisi itu. Karena itu
verifikasi browser terhadap stack production belum dapat diselesaikan pada
mesin ini. Konfigurasi Compose tetap tervalidasi, dan suite test berjalan penuh.

== Verifikasi

#tab(
  caption: [Status verifikasi P14.],
  columns: (1.9fr, 2.3fr, 0.8fr),
  header: ([Pemeriksaan], [Cara], [Status]),
  [Suite test], [`php artisan test`, 115/477], [Lulus],
  [Konfigurasi Compose], [`docker compose config --services`], [Lulus],
  [Dockerfile], [Tinjau tahap dan perintah build], [Lulus],
  [Build image], [`up -d --build`], [Gagal: daemon],
  [Homepage production], [`curl http://127.0.0.1:8080`], [Belum],
  [Login dan CRUD production], [Browser], [Belum],
  [API production], [`curl /api/projects`], [Belum],
  [Queue worker], [`docker compose ps queue`], [Belum],
  align: (left, left, center),
  size: 9pt,
)

Verifikasi yang belum dijalankan bukan karena fitur belum ada, tetapi karena
image tidak selesai dibangun. Langkah yang tersisa adalah mengulang build pada
mesin dengan memori cukup, lalu menjalankan checklist yang sama.

== Deploy ulang dan troubleshooting

Deploy ulang pada server mengikuti urutan: `git pull`, `up -d --build`,
`migrate --force`, `optimize`, lalu cek log. Container `queue` ikut diganti
sehingga worker memakai kode terbaru. `docker compose down -v` tidak dipakai
karena menghapus volume database dan upload.

#tab(
  caption: [Gejala deployment dan penanganannya.],
  columns: (1.7fr, 1.5fr, 1.6fr),
  header: ([Gejala], [Penyebab], [Penanganan]),
  [`db` unhealthy], [`DB_ROOT_PASSWORD` kosong atau user root], [Isi `.env.prod`, periksa healthcheck],
  [`Connection refused`], [`DB_HOST=127.0.0.1` di container], [Ganti `DB_HOST=db`, `optimize:clear`],
  [`Access denied`], [Password berubah setelah volume dibuat], [Kembalikan password atau buat volume baru],
  [Storage permission], [`artisan` dijalankan sebagai root], [`chown -R www-data:www-data storage bootstrap/cache`],
  [Job menumpuk], [Container `queue` mati], [`docker compose ps queue`, cek log],
  align: (left, left, left),
  size: 9pt,
)

== Adaptasi terhadap kondisi proyek

Modul memakai Apache, PHP 8.3, port 8012, dan GitLab. Proyek memakai nginx +
php-fpm, PHP 8.5, port 8080, dan GitHub. Perbedaan ini tidak mengubah alur:
image dibangun, container dijalankan, migration dijalankan, lalu verifikasi.
Modul memisahkan container `queue`; proyek menambahkan service yang sama pada
P14. Modul juga memakai `.env` sebagai volume; proyek memakai `env_file` agar
nilai production tidak disalin ke dalam image.

`SESSION_SECURE_COOKIE=true` pada `.env.prod` membuat cookie login hanya dikirim
lewat HTTPS. Untuk verifikasi lokal di `http://127.0.0.1:8080`, nilai itu harus
dimatikan sementara atau aplikasi diakses lewat HTTPS. Ini bukan perubahan kode,
hanya konfigurasi lingkungan.

#pagebreak()

= Penutup

== Kesimpulan

Suite feature test proyek berisi 115 test dan 477 assertion, lulus dalam 15,83
detik dengan PHP 8.4.26 dan SQLite in-memory. `phpunit.xml` menimpa database,
cache, queue, dan session selama test; `RefreshDatabase` menjaga isolasi;
factory dan helper menyiapkan data per test.

Dockerfile memisahkan tahap `vendor`, `assets`, dan `runtime`, sehingga Node dan
Composer tidak ikut ke image akhir. `compose.prod.yaml` menjalankan `app`,
`queue`, dan `db`; service `queue` ditambahkan agar worker tidak lagi bergantung
pada terminal manual. Konfigurasi Compose tervalidasi.

Build image pada mesin ini berhenti karena daemon Docker rootless kehilangan
koneksi saat kompilasi ekstensi. Verifikasi browser production belum
diselesaikan; langkah berikutnya adalah mengulang build pada mesin dengan memori
cukup dan menjalankan checklist yang sama.

== Saran

Build dapat diulang pada mesin dengan RAM lebih longgar atau dengan mengurangi
kompilasi ekstensi di image runtime, misalnya memakai paket PHP yang sudah
menyediakan `pdo_mysql`, `intl`, `zip`, dan `gd`. Pipeline CI dapat ditambahkan
untuk menjalankan `php artisan test` dan `docker compose config` sebelum deploy.
Untuk production, `SESSION_SECURE_COOKIE` sebaiknya tetap `true` dan aplikasi
diakses lewat HTTPS, bukan HTTP lokal.
