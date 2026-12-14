# Pertemuan 14: Testing dan Deployment

Modul membagi pekerjaan menjadi dua bagian. Bagian A membuktikan fitur dengan
feature test: request HTTP dikirim ke aplikasi, response diperiksa, dan database
test memakai SQLite in-memory. Bagian B memindahkan aplikasi dari laptop ke
container production: image dibangun dari Dockerfile, app/queue/db dijalankan
dengan Docker Compose, lalu verifikasi dilakukan lewat browser, API, log, dan
tabel antrean.

## Bagian A: Testing

`phpunit.xml` menimpa environment saat test: `DB_CONNECTION=sqlite`,
`DB_DATABASE=:memory:`, `CACHE_STORE=array`, `QUEUE_CONNECTION=sync`, dan
`SESSION_DRIVER=array`. Database production tidak tersentuh. Feature test
memakai `RefreshDatabase`, sehingga setiap test mulai dari database kosong.
Factory menyediakan data uji; `fake()` mengisi nilai acak yang realistis.
Factory berbeda dari seeder: seeder mengisi data awal aplikasi, factory membuat
data untuk satu test.

Proyek ini sudah memiliki suite feature test lintas pertemuan. Pada P14 suite
berisi 116 test dan 482 assertion, berjalan sekitar 18,4 detik dengan PHP 8.5.8
statis. Sebagian besar test memakai helper privat (`project()`, `admin()`) dan
`UserFactory`; factory domain lain belum diperlukan karena test menulis data
secara eksplisit. Perbedaan ini dicatat sebagai adaptasi, bukan sebagai
kekurangan cakupan.

Lima test membuat gambar palsu dengan `UploadedFile::fake()->image('*.jpg')`.
Helper itu memanggil GD di memori, jadi tidak ada berkas gambar yang dibaca.
PHP yang dipakai `mise` sebelumnya dikompilasi dari source dan GD-nya tidak
selalu membawa codec JPEG. Sekarang PHP datang dari build statis
`static-php-cli` 8.5.8 yang dipin, dan `scripts/doctor.php` memeriksa
`function_exists('imagejpeg')` sebelum PHPUnit mulai.

## Bagian B: Deployment

Development dan production berbeda pada empat hal: `APP_DEBUG` harus `false`,
document root harus `public/`, aset dibangun saat image dibuat, dan queue worker
harus hidup di proses terpisah. Dockerfile proyek memakai tiga tahap: composer
untuk `vendor` tanpa paket dev, Node untuk aset Vite, lalu `php:8.5-fpm-alpine`
sebagai runtime dengan nginx dan supervisor. `compose.prod.yaml` menjalankan
`app`, `queue`, dan `db`; MariaDB memakai healthcheck, sedangkan upload disimpan
di volume `app-storage`. Service `queue` menjalankan
`php artisan queue:work --sleep=3 --tries=3 --max-time=3600` sebagai
`www-data`.

Deployment manual: build image, `up -d`, `migrate --force`, `optimize`, lalu
verifikasi homepage, login/CRUD, API, rate limit, queue, `APP_DEBUG=false`,
`.env` yang tidak dapat diunduh, dan log tanpa error baru. Deploy ulang memakai
`up -d --build`, `migrate --force`, dan `optimize`; worker otomatis memakai kode
baru setelah container diganti.

## Adaptasi proyek

- Modul memakai Apache, PHP 8.3, port 8012, dan GitLab. Proyek memakai
  nginx + php-fpm, PHP 8.5, port 8080, dan GitHub. Perbedaan ini tidak mengubah
  alur deploy.
- Modul memisahkan container `queue`; proyek menambahkan service `queue` yang
  memakai image yang sama. Sebelumnya queue hanya dijalankan manual di terminal.
- `APP_URL` production proyek adalah `http://127.0.0.1:8080` untuk verifikasi
  lokal. `SESSION_SECURE_COOKIE=true` harus dimatikan atau diganti HTTPS saat
  login diuji lewat HTTP.
- Repo punya dua remote: GitHub untuk pengembangan dan GitLab untuk alur
  praktikum. `.gitlab-ci.yml` menjalankan `test` dan `compose:validate`, tanpa
  job deploy. Modul B1–B13 juga tidak membangun pipeline, hanya alur Docker
  Compose.

## Poin kunci

- Feature test menguji perilaku lewat HTTP, bukan method internal.
- `RefreshDatabase` + SQLite in-memory membuat test cepat dan tidak merusak data.
- Factory adalah resep data per test; seeder adalah data awal aplikasi.
- `APP_DEBUG=false` dan document root `public/` adalah syarat keamanan production.
- Image multi-stage memisahkan build tool dari runtime.
- Container saling memanggil dengan nama service (`db`), bukan `127.0.0.1`.
- Queue worker harus menjadi proses yang hidup; container `queue` menggantikan
  terminal manual.
- Deploy ulang = build image baru, migrate, optimize, lalu verifikasi.

## Istilah

- Feature test: test yang mengirim request HTTP dan memeriksa response.
- Factory: kelas pembuat data uji dengan nilai default dan override.
- Multi-stage build: beberapa `FROM` dalam satu Dockerfile; hasil tahap akhir
  hanya membawa artifact yang diperlukan.
- Volume: penyimpanan yang bertahan saat container dihapus.
- Healthcheck: perintah yang menentukan apakah service siap dipakai.
- Queue worker: proses yang mengambil job dari tabel `jobs` dan menjalankannya.

## Sumber

- `module.local.pdf`, Bagian A (Testing) dan Bagian B (Production, B1–B13).
- `report.typ` dan `report.pdf`, laporan praktikum pertemuan 14.
- Kode: `code/` branch `pertemuan14`, commit `47171ba`.
