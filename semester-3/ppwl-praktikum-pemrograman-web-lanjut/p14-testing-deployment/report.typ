#import "@atalariq/lab-report:0.5.0": *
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
    Tests:    116 passed (482 assertions)
    Duration: 18.36s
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
    file: "terminal",
  )

  == Batas rate limit API

  Enam puluh dua request berurutan ke `/api/projects` dalam satu menit:

  #codeblock(
    ```text
    59 200
     3 429
    ```,
    file: "terminal",
  )

  == Audit dependensi sebelum pembaruan

  #codeblock(
    ```text
    high   laravel/framework      >=13.0.0,<13.38.0   DoS via crafted JSON request body
    medium laravel/framework      >=13.0.0,<13.43.0   Empty array key validation bypass
    low    laravel/framework      >=13.0.0,<13.40.0   Task output injection
    high   league/commonmark      >=2.0.0,<=2.10.1    Quadratic-time DoS
    medium league/commonmark      >=1.3.0,<=2.10.1    DisallowedRawHtml bypass
    medium symfony/mime           >=7.3.0,<8.1.x      Email header injection
    medium symfony/routing        >=4.1.0             Host placeholder matching
    ```,
    file: "composer audit",
    numbering: false,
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
pada branch `pertemuan14`, commit `aa9c836` @repo_p14.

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

Pekerjaan dilakukan pada repository `ppwl-portfolio`, branch `pertemuan14`.
Pengujian memakai PHP 8.5.8 (build statis), Laravel 13.45.0, Node.js 24.21.0,
dan SQLite in-memory. Image production berjalan dengan PHP 8.5.13 dari
`php:8.5-fpm-alpine`. Docker yang tersedia adalah Docker 29.9.3 dengan Compose
5.7.1.

`mise` tidak lagi mengompilasi PHP. `.mise.toml` hanya mem-pin Node; PHP dan
Composer diunduh sebagai build statis oleh `scripts/install-php.sh` dan dipin
versi serta sha256-nya. Perintah reproduksi menjadi:

#codeblock(
  ```bash
  git clone https://github.com/atalariq/ppwl-portfolio.git
  cd ppwl-portfolio
  mise install          # hanya Node
  mise run setup        # memanggil php:install lebih dulu
  mise run doctor       # cek PHP, ekstensi, GD/JPEG
  mise run test
  ```,
  file: "terminal",
)

#codeblock(
  ```text
  PHP             8.5.8 (cli)
  gd              ok
  intl            ok
  zip             ok
  pdo:mysql       ok
  pdo:sqlite      ok
  gd: JPEG        ok
  gd: imagejpeg   ok
  node            v24.21.0 (tidak wajib untuk test)
  Semua pemeriksaan lulus.
  ```,
  file: "mise run doctor",
  numbering: false,
)

== Suite feature test

Suite berisi 116 test dan 482 assertion. Perintah `php artisan test` selesai
dalam 18,36 detik. Sebaran test per area:

#tab(
  caption: [Sebaran feature test per area.],
  columns: (1.3fr, 2.9fr, 0.6fr),
  header: ([Area], [Berkas], [Test]),
  [Autentikasi dan profil], [`AuthTest`, `PasswordResetTest`, `PasswordUpdateTest`, `ProfileTest`], [25],
  [Proyek], [`ProjectCrudTest`, `ProjectSearchFilterTest`, `ProjectAdminActionsTest`, `ProjectUploadTest`, `ProjectGalleryTest`, `UploadErrorTest`], [36],
  [Taksonomi], [`TaxonomyCrudTest`, `TaxonomyActionsTest`], [13],
  [Publik, cache, kontak], [`PublicPageTest`, `PortfolioCacheTest`, `ContactMessageTest`, `ContactQueueTest`, `AboutContactTest`, `DashboardTest`, `AdminMessageTest`], [34],
  [API], [`ProjectApiTest`, `CategoryApiTest`, `ApiRateLimitTest`], [7],
  [Unit], [`ExampleTest`], [1],
  align: (left, left, center),
  size: 9pt,
)

#codeblock(
  ```text
  Tests:    116 passed (482 assertions)
  Duration: 18.36s
  ```,
  file: "test output",
)

Test menangkap perilaku yang tidak terlihat dari pengecekan manual: route API
yang mengembalikan 404 untuk draft, rate limit yang menghasilkan 429 pada request
ke-61, validasi kontak yang kembali ke form, dan cache yang tidak menjalankan
query proyek pada muatan kedua. Test juga menjadi jaring pengaman saat cache dan
queue ditambahkan pada pertemuan sebelumnya.

== Lingkungan uji yang reproducible

Lima test membuat gambar palsu dengan `UploadedFile::fake()->image('*.jpg')`:
tiga di `ProjectGalleryTest` dan dua di `ProfileTest`. Helper itu memanggil GD di
memori, lalu menulis hasilnya ke `tmpfile()`. Tidak ada berkas gambar di disk
yang dibaca, dan `app/` sendiri tidak pernah memanggil GD: gallery dan avatar
hanya memindahkan unggahan, sedangkan aturan `dimensions` memakai
`getimagesize()` dari PHP inti.

Karena itu kegagalan gambar tidak ada hubungannya dengan aset yang hilang.
Laravel memeriksa dua hal berurutan di `FileFactory`: `imagecreatetruecolor`,
lalu `image{$extension}`. Pesan galat hanya muncul kalau pemeriksaan pertama
lolos, dan namanya menyebut fungsi yang tidak ada:

#codeblock(
  ```text
  LogicException: imagejpeg function is not defined and image cannot be generated.
  ```,
  file: "php artisan test pada PHP tanpa codec JPEG",
  numbering: false,
)

Artinya ekstensi GD terpasang, tetapi di-build tanpa codec JPEG.

Kondisi itu muncul di mesin praktikum karena `mise` mengompilasi PHP dari source
lewat vfox-php. Hasil kompilasinya bergantung pada header library yang tersedia
saat itu, sehingga GD bisa ada tanpa JPEG. Di mesin NixOS, jalur yang sama gagal
lebih awal: `make`, `autoconf`, `bison`, dan `re2c` tidak tersedia, dan tidak ada
`/usr/include` maupun `/usr/lib` tempat `configure` mencari header.

Perbaikannya mengganti sumber PHP, bukan menambal test. `scripts/install-php.sh`
mengunduh build statis `static-php-cli` (PHP 8.5.8, bundle `bulk`) dan Composer
2.11.3, memverifikasi keduanya dengan sha256 yang dipin, lalu mengekstraknya ke
`.php/` @static_php. `.mise.toml` menambahkan `.php/bin` ke `PATH` lewat
`[env] _.path`, sehingga `mise run`, `mise x -- php`, `composer`, dan
`vendor/bin/*` memakai interpreter yang sama. Bundle `bulk` membawa `gd` dengan
JPEG, PNG, dan FreeType, `intl`, `zip`, `pdo_mysql`, serta `pdo_sqlite`. Himpunan
ini sama dengan yang dikompilasi image production.

Agar kegagalan yang sama tidak lagi muncul sebagai `LogicException` di tengah
suite, `scripts/doctor.php` memeriksa versi PHP, ekstensi, driver PDO, dan
`function_exists('imagejpeg')`. `tests/bootstrap.php` menjalankan pemeriksaan itu
sebelum PHPUnit mulai, dan `composer test` memanggilnya lebih dulu. Efeknya bisa
dilihat dengan mematikan fungsinya secara sengaja:

#codeblock(
  ```text
  $ mise x -- php -d disable_functions=imagejpeg vendor/bin/phpunit \
        --filter=ProjectGalleryTest
  Error in bootstrap script: RuntimeException:
  Environment test belum siap:
   - Fungsi imagejpeg tidak tersedia, padahal test membuat gambar palsu.
  Jalankan: mise run php:install && mise run doctor
  ```,
  file: "terminal",
)

Pesan itu menyebut satu fungsi yang hilang dan satu perintah perbaikan.
Sebelumnya, dua dari lima test di `ProjectGalleryTest` gagal dengan
`LogicException` yang menunjuk ke dalam `vendor/`.

Menjalankan suite di clone baru memunculkan dua ketergantungan lain yang tidak
terlihat di mesin pengembangan. Tanpa `.env`, Laravel berhenti dengan
`MissingAppKeyException`. Tanpa `public/build`, 28 test gagal dengan
`ViteManifestNotFoundException` karena view memakai `@vite`. Keduanya bukan
bagian dari modul, tetapi keduanya membuat hasil test bergantung pada sisa
pekerjaan lokal.

`phpunit.xml` sekarang menetapkan `APP_KEY`, dan `tests/TestCase.php` memanggil
`withoutVite()`. Pipeline GitLab menyalin `.env.example` menjadi `.env` sebelum
test, karena phpdotenv membaca berkas itu saat boot dan PHPUnit mengubah
peringatan berkas hilang menjadi warning.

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

  ARG PHP_EXT_JOBS=2

  RUN apk add --no-cache nginx supervisor icu-dev libzip-dev \
          libpng-dev libjpeg-turbo-dev freetype-dev oniguruma-dev \
      && docker-php-ext-configure gd --with-freetype --with-jpeg \
      && docker-php-ext-install -j"${PHP_EXT_JOBS}" pdo_mysql zip intl gd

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
berjalan sebagai `www-data` dan menjalankan
`php artisan queue:work --sleep=3 --tries=3 --max-time=3600`. Kedua service
memakai satu image bernama `ppwl-prod:local`, jadi Compose tidak membangun dua
image dari source yang sama. `db` memakai MariaDB 11 dengan healthcheck dan
volume `db-data`; upload disimpan di volume `app-storage`.

#codeblock(
  ```yaml
  x-app: &app
    build: .
    image: ppwl-prod:local
    env_file: [.env.prod]
    depends_on:
      db:
        condition: service_healthy
    volumes:
      - app-storage:/var/www/html/storage/app/public

  services:
    app:
      <<: *app
      ports: ["8080:80"]

    queue:
      <<: *app
      user: www-data
      command: ["php", "artisan", "queue:work", "--sleep=3", "--tries=3"]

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
  file: "terminal",
)

== Build image

Build normal dijalankan lewat script yang memeriksa mesin lebih dulu:

#codeblock(
  ```bash
  ./scripts/build-prod.sh
  ```,
  file: "terminal",
)

Script menolak build bila RAM tersedia di bawah 4 GiB, menarik base image lebih
dulu, lalu menjalankan `docker compose build` dengan `COMPOSE_PARALLEL_LIMIT=1`.
Dockerfile membatasi kompilasi ekstensi lewat `ARG PHP_EXT_JOBS=2`.

Pada percobaan pertama di mesin 14 GiB, build berhenti di tahap `runtime` saat
`docker-php-ext-install` mengompilasi ekstensi. Daemon Docker rootless kehilangan
koneksi dan mengembalikan:

#codeblock(
  ```text
  target app: failed to receive status: rpc error:
  code = Unavailable desc = error reading from server: EOF
  ```,
  file: "terminal",
)

Mesin itu memakai 10 GiB RAM dan 8,8 GiB swap. Menggabungkan empat ekstensi ke
satu pemanggilan dengan `-j"$(nproc)"` masih menjalankan satu kompilasi per
core, jadi percobaan ulang tetap kehabisan memori. Perbaikannya bukan menambah
mesin, melainkan menurunkan jumlah job dan memakai satu image untuk `app` dan
`queue`.

Build tanpa cache untuk memastikan resepnya benar:

#codeblock(
  ```bash
  docker compose --env-file .env.prod -p ppwl-prod \
    -f compose.prod.yaml build --no-cache app
  ```,
  file: "terminal",
)

#codeblock(
  ```text
  ...
  Image ppwl-prod:local Built
  exit=0
  ```,
  file: "terminal",
)

Kompilasi ekstensi `intl` selesai dalam 1887 detik, jadi cold build sekitar 31
menit. Build ulang dengan cache jauh lebih cepat. Kalau mesin sedang lega,
`PHP_EXT_JOBS=4 ./scripts/build-prod.sh` memangkas waktu dengan risiko memori
yang lebih tinggi. Image akhir memakai PHP 8.5.13 dan Laravel 13.45.0.

== Menjalankan dan memverifikasi stack

Urutan yang dijalankan mengikuti modul, dengan nama project dan port milik
proyek ini:

#codeblock(
  ```bash
  cp .env.prod.example .env.prod
  # isi APP_KEY, DB_PASSWORD, DB_ROOT_PASSWORD, dan APP_URL
  ./scripts/build-prod.sh
  docker compose --env-file .env.prod -p ppwl-prod -f compose.prod.yaml up -d
  docker compose --env-file .env.prod -p ppwl-prod -f compose.prod.yaml \
    run --rm app php artisan migrate --seed --force
  ```,
  file: "terminal",
)

Container `queue` sempat restart sebelum migration pertama karena tabel `cache`
belum ada. Setelah `migrate`, ketiga container stabil:

#codeblock(
  ```text
  SERVICE   STATUS
  app       Up
  db        Up (healthy)
  queue     Up
  ```,
  file: "docker compose ps",
  numbering: false,
)

#fig(
  image("assets/prod-home.png", width: 100%),
  caption: [Homepage dari container production di 127.0.0.1:8080, dengan CSS dan data hasil seeder.],
)

#fig(
  image("assets/prod-admin-dashboard.png", width: 100%),
  caption: [Dashboard admin pada stack production: 12 proyek, 24 gambar gallery, 1 pesan kontak, 0 job tertunda, dan 0 job gagal.],
)

Dashboard itu sekaligus membuktikan worker antrean bekerja. Pesan kontak yang
dikirim lewat form publik masuk ke tabel `contact_messages`, job
`SendContactNotification` dijalankan, dan penanda `pending jobs` kembali ke nol:

#codeblock(
  ```text
  queue-1  |   App\Jobs\SendContactNotification ............... RUNNING
  queue-1  |   App\Jobs\SendContactNotification ............... 3s DONE
  ```,
  file: "docker compose logs queue",
  numbering: false,
)

Log aplikasi dikirim ke `stderr` (`LOG_CHANNEL=stderr`), jadi bukti antrean
dibaca dari `docker compose logs queue`, bukan dari `storage/logs/laravel.log`
seperti pada modul yang memakai Apache.

== Bug yang ditemukan saat verifikasi

Menambah satu proyek lewat panel admin mengembalikan halaman 500. Log container
menunjukkan:

#codeblock(
  ```text
  prod.ERROR: SQLSTATE[23000]: Integrity constraint violation: 1048
  Column 'repository_url' cannot be null
  ```,
  file: "docker compose logs app",
  numbering: false,
)

`ProjectController::validateProject()` sudah menandai `repository_url` sebagai
`nullable` sejak pertemuan 11, dan `Project::repositoryLabel()` sudah menangani
nilai kosong. Kolomnya di database tetap `NOT NULL` karena migrasi pertemuan 11
hanya mengganti nama `repo` menjadi `repository_url` tanpa mengubah nullability.

Suite test tidak menangkapnya karena setiap test proyek selalu mengirim
`repository_url`. Yang menemukannya adalah verifikasi production.

Perbaikannya satu migrasi:

#codeblock(
  ```php
  Schema::table('projects', function (Blueprint $table) {
      $table->string('repository_url', 200)->nullable()->change();
  });
  ```,
  file: "database/migrations/2026_12_03_000001_make_repository_url_nullable_on_projects_table.php",
)

Regression test ditambahkan di `ProjectCrudTest`: proyek tanpa URL repositori
harus tersimpan, dan `repositoryLabel()` harus mengembalikan `null`. Setelah
migrasi dijalankan, proyek yang sama tersimpan dengan `repository_url` bernilai
`NULL` dan tampil di daftar admin maupun API.

Pemeriksaan yang sama juga membuka `composer audit`: 18 advisory pada 7 paket,
termasuk dua bertingkat tinggi di `laravel/framework` dan `league/commonmark`.
Versi `laravel/framework` saat itu, 13.32.0, berada di rentang terdampak. Setelah
`composer update` terbatas pada paket yang terdampak, framework naik ke 13.45.0,
CommonMark ke 2.10.11, dan Symfony ke 8.2. `composer audit` tidak lagi melaporkan
advisory, dan 116 test tetap lulus. Daftar lengkapnya ada di Lampiran.

== Pipeline GitLab

Repository punya dua remote: `origin` di GitHub dan `gitlab` di gitlab.com.
`.gitlab-ci.yml` menjalankan dua job pada shared runner @gitlab_ci.

#fig(
  flow(
    dnode((0, 0), [git push], sub: [pertemuan14]),
    edge((0, 0), (0, 1), "-|>"),
    dnode((0, 1), [test], sub: [doctor, pint, phpunit]),
    edge((0, 1), (1, 1), "-|>"),
    dnode((1, 1), [compose:validate], sub: [config --quiet]),
  ),
  caption: [Dua job pipeline GitLab: test lebih dulu, lalu validasi compose.],
)

Job `test` memakai `php:8.5-cli` dan memasang `gd`, `intl`, `zip`, serta
`pdo_mysql` dengan perintah yang sama seperti `Dockerfile`. Pipeline karena itu ikut membuktikan
resep ekstensi yang dipakai image production, bukan hanya menjalankan ulang test
di lingkungan lain. `scripts/doctor.php` dijalankan sebelum PHPUnit, sehingga
kegagalan GD/JPEG muncul sebagai satu pesan.

Job `compose:validate` menyalin `.env.prod.example` menjadi `.env.prod` lebih
dulu. Tanpa berkas itu, interpolasi `${DB_DATABASE}` menghasilkan peringatan dan
hasil validasi bergantung pada lingkungan runner.

Pipeline pertama gagal. `scripts/doctor.php` berhenti pada `pdo:mysql` karena
job `test` hanya memasang `gd`, `intl`, dan `zip`.
Resep ekstensi di `Dockerfile` memang memuat `pdo_mysql`, tetapi daftar di
`.gitlab-ci.yml` tidak. Setelah `pdo_mysql` ditambahkan, dua job lulus.

#codeblock(
  ```text
  (success) • 02m 01s  test              test
  (success) • 00m 10s  validate          compose:validate
  Pipeline state: success
  ```,
  file: "terminal",
)

Tidak ada job deploy. Modul menjalankan deployment dari server lewat SSH,
sedangkan repo ini memverifikasi stack production di mesin lokal; menambahkan job
deploy tanpa server tujuan hanya akan menjadi langkah yang tidak dapat diuji.

== Verifikasi

#tab(
  caption: [Status verifikasi P14.],
  columns: (1.7fr, 2.5fr, 0.9fr),
  header: ([Pemeriksaan], [Cara], [Status]),
  [Suite test], [`mise run test` (116/482)], [Lulus],
  [Preflight lingkungan], [`mise run doctor`], [Lulus],
  [Konfigurasi Compose], [`docker compose config --services`], [Lulus],
  [Build image], [`./scripts/build-prod.sh` (cold 31 menit)], [Lulus],
  [Homepage production], [`curl -I http://127.0.0.1:8080`], [200],
  [Login dan CRUD], [Browser: tambah proyek], [Lulus],
  [API], [`curl /api/projects`], [JSON],
  [Rate limit kontak], [Form kontak ke-4], [429],
  [Queue worker], [`docker compose logs queue`], [DONE],
  [Gambar tersimpan], [`/storage/projects/...`], [200],
  [Pencarian], [`/projects?search=`], [200],
  [URL salah], [`/halaman-yang-tidak-ada`], [404],
  [Berkas `.env`], [`curl /.env`], [403],
  [Log aplikasi], [`docker compose logs app`], [Bersih],
  align: (left, left, center),
  size: 9pt,
)

Halaman `/.env` dijawab nginx dengan 403, bukan 404 seperti di modul, karena
konfigurasi nginx menolak berkas titik sebelum request mencapai PHP. Yang
penting sama: isi `.env` tidak dapat diunduh.

== Deploy ulang dan troubleshooting

Deploy ulang pada server mengikuti urutan: `git pull`,
`./scripts/build-prod.sh`, `up -d`, `migrate --force`, `optimize`, lalu cek
log. Container `queue` ikut diganti sehingga worker memakai kode terbaru.
`docker compose down -v` tidak dipakai karena menghapus volume database dan
upload.

#tab(
  caption: [Gejala deployment dan penanganannya.],
  columns: (1.3fr, 1.6fr, 1.9fr),
  header: ([Gejala], [Penyebab], [Penanganan]),
  [`db` unhealthy], [`DB_ROOT_PASSWORD` kosong], [Isi `.env.prod`],
  [`Connection refused`], [`DB_HOST=127.0.0.1` di container], [Set `DB_HOST=db`, lalu `optimize`],
  [`Access denied`], [Password berubah setelah volume dibuat], [Kembalikan password lama],
  [Storage permission], [`artisan` dijalankan sebagai root], [`chown` ke `www-data`],
  [Job menumpuk], [Container `queue` mati], [`docker compose ps queue`],
  align: (left, left, left),
  size: 8.5pt,
)

== Adaptasi terhadap kondisi proyek

Modul memakai Apache, PHP 8.3, port 8012, dan satu repo GitLab. Proyek memakai
nginx + php-fpm, PHP 8.5, port 8080, dan dua remote: GitHub untuk pengembangan,
GitLab untuk alur praktikum. Perbedaan ini tidak mengubah urutan kerja: image
dibangun, container dijalankan, migration dijalankan, lalu verifikasi.

Modul memisahkan container `queue`; proyek menambahkan service yang sama pada
P14. Modul memakai `.env` sebagai volume; proyek memakai `env_file` agar nilai
production tidak disalin ke dalam image. Modul menulis log ke
`storage/logs/laravel.log`; proyek memakai `LOG_CHANNEL=stderr` sehingga log
dibaca lewat `docker compose logs`. Modul memasang ekstensi PHP satu per satu;
proyek mengompilasinya dalam satu pass paralel.

Factory domain belum dipakai. Test memakai `UserFactory` untuk akun dan helper
privat untuk model lain, sehingga `HasFactory` belum ditambahkan ke `Project`,
`Category`, `Profile`, dan `Skill`. Setiap test tetap menyiapkan datanya sendiri
seperti yang diminta modul, tetapi polanya berbeda dari contoh di modul.

`SESSION_SECURE_COOKIE=true` pada `.env.prod` membuat cookie login hanya dikirim
lewat HTTPS. Untuk verifikasi lokal di `http://127.0.0.1:8080`, nilai itu
dimatikan sementara. Ini bukan perubahan kode, hanya konfigurasi lingkungan.

#pagebreak()

= Penutup

== Kesimpulan

Suite feature test proyek berisi 116 test dan 482 assertion, lulus dalam 18,36
detik dengan PHP 8.5.8 dan SQLite in-memory. `phpunit.xml` menimpa database,
cache, queue, dan session selama test; `RefreshDatabase` menjaga isolasi; factory
dan helper menyiapkan data per test. Pemeriksaan lingkungan dijalankan sebelum
PHPUnit, sehingga kegagalan GD/JPEG muncul sebagai satu pesan yang menunjuk ke
perintah perbaikan, bukan sebagai `LogicException` di dalam `vendor/`.

PHP tidak lagi dikompilasi dari source. Build statis yang dipin versi dan
sha256-nya membuat mesin NixOS dan WSL2 memakai interpreter yang sama, lengkap
dengan GD ber-JPEG, `intl`, `zip`, `pdo_mysql`, dan `pdo_sqlite`.

Dockerfile memisahkan tahap `vendor`, `assets`, dan `runtime`, sehingga Node dan
Composer tidak ikut ke image akhir, dan mengompilasi ekstensi PHP dengan dua job
paralel. `compose.prod.yaml` menjalankan `app`, `queue`, dan `db` dengan satu
image untuk `app` dan `queue`. Cold build selesai sekitar 31 menit; build ulang
dengan cache jauh lebih cepat. Ketiga container berstatus Up, dan seluruh
checklist verifikasi terpenuhi: homepage 200, login dan CRUD berjalan, API
mengembalikan JSON, form kontak ke-4 menghasilkan 429, worker antrean
menyelesaikan job, gambar tersimpan dapat diakses, URL salah menghasilkan 404
tanpa stack trace, dan `.env` tidak dapat diunduh.

Verifikasi production menemukan satu bug yang tidak tertangkap suite test:
`projects.repository_url` masih `NOT NULL` meski validasinya sudah `nullable`,
sehingga menyimpan proyek tanpa URL repositori menghasilkan error 500. Bug itu
diperbaiki lewat migrasi dan dijaga regression test.

== Saran

Verifikasi production sebaiknya menjadi bagian rutin setiap kali schema atau
konfigurasi berubah, bukan hanya pada pertemuan deployment. Satu bug nullability
yang lolos 116 test menunjukkan bahwa SQLite in-memory dan MySQL production tidak
selalu sepakat soal constraint.

Test dapat dipindahkan ke MySQL selain SQLite untuk menangkap perbedaan sejenis.
Pipeline GitLab saat ini menjalankan test dan validasi Compose; menambahkan
service MySQL pada job test akan menutup celah itu.

Untuk production sungguhan, `SESSION_SECURE_COOKIE` tetap `true` dan aplikasi
diakses lewat HTTPS. `storage/logs` tidak berada di volume, jadi log hilang saat
container diganti; `LOG_CHANNEL=stderr` sudah menutup kebutuhan itu lewat
`docker compose logs`, tetapi peninjauan log sebaiknya masuk checklist deploy.

