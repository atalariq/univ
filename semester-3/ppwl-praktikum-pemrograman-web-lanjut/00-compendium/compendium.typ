#import "@atalariq/lab-report:3.0.0": *

#set par(justify: false)
#show: report.with(bib: bibliography("references.yaml", style: "ieee"))
#set heading(numbering: "1.1.1")

// Cover
#align(center)[
  #v(2cm)
  #text(size: 1.5em, weight: "bold")[KOMPENDIUM PRAKTIKUM]
  #v(0.4cm)
  #text(size: 1.2em)[PEMROGRAMAN WEB LANJUTAN]
  #v(0.4cm)
  #text(size: 1.4em, weight: "bold")[WEBSITE PORTFOLIO]
  #v(1.2cm)
  #image("assets/logo.png", width: 6cm)
  #v(1.2cm)
  #text(size: 1.05em)[
    Atalariq Barra Hadinugraha \
    25/557554/SV/26192 \
    Kelas B2
  ]
  #v(0.8cm)
  #text(size: 0.95em)[
    Achmad Choirudin Emcha, S.Kom., M.Eng. \
    Praktikum Pemrograman Web Lanjutan
  ]
  #v(1.5cm)
  #text(size: 0.9em)[
    PROGRAM STUDI D-IV TEKNOLOGI REKAYASA PERANGKAT LUNAK \
    DEPARTEMEN TEKNIK ELEKTRO DAN INFORMATIKA \
    SEKOLAH VOKASI \
    UNIVERSITAS GADJAH MADA \
    YOGYAKARTA \
    2026
  ]
]

#pagebreak()
#toc(break-page: false)
#pagebreak()

= Kata Pengantar

Kompendium ini merangkum seluruh instruksi praktikum yang membentuk website
portofolio, dari pertemuan 4 sampai pertemuan terakhir yang tersedia. Setiap bab
memetakan tiga hal: apa yang diminta modul, apa yang diimplementasikan pada repository,
dan bagaimana keduanya dibandingkan. Dokumen ini diperbarui setiap Kamis setelah
praktikum; laporan per pertemuan tetap menjadi bukti rinci untuk pertemuan tersebut.

Cara membaca:

- *Modul* adalah instruksi resmi dengan nomor halaman.
- *Implementasi* adalah kode pada repository beserta commit acuan.
- *Laprak* adalah laporan praktikum pertemuan terkait.
- *Status* menandai selesai, dilewati, atau akan datang.

= Gambaran Project

Website portofolio adalah aplikasi Laravel 13 dengan PHP 8.5, Tailwind 4, dan
MariaDB 11. Aplikasi memiliki halaman publik (home, about, experience, education,
projects), area admin `/admin` (dashboard, projects, categories, technologies,
skills, about, contacts, messages, profile, cache), dan API publik `/api`.

== Arsitektur

- `routes/web.php` memisahkan route publik, form kontak, dan area `/admin`.
- `routes/api.php` mengekspos proyek, kategori, dan teknologi.
- `routes/auth.php` menangani login, logout, dan reset password.
- Controller publik: `PortfolioController`, `ProjectController`,
  `ContactMessageController`.
- Controller admin: `DashboardController`, `ProjectController`,
  `ProjectGalleryController`, `CategoryController`, `TechnologyController`,
  `SkillController`, `AboutController`, `ContactController`,
  `AdminContactMessageController`, `ProfileController`.
- Controller API: `Api\ProjectController`, `Api\CategoryController`,
  `Api\TechnologyController`.
- Model: `Project`, `Category`, `Technology`, `Skill`, `ProjectImage`,
  `Experience`, `Education`, `AboutProfile`, `Contact`, `ContactMessage`, `User`.
- View publik, admin, dan auth memakai layout dan komponen UI yang sama.

== Skema data

#tbl(
  caption: [Tabel utama dan relasinya.],
  columns: (1.1fr, 1.8fr, 1.6fr),
  [Tabel], [Kolom penting], [Relasi],
  [`projects`], [`title`, `slug`, `status`, `is_featured`, `project_date`, `thumbnail`, `category_id`], [belongsTo category, hasMany images, belongsToMany technologies],
  [`categories`], [`name`, `slug`], [hasMany projects],
  [`technologies`], [`name`, `slug`], [belongsToMany projects],
  [`skills`], [`name`, `category`, `sort_order`], [mandiri],
  [`project_images`], [`project_id`, `image`, `caption`, `sort_order`], [belongsTo project],
  [`experiences`], [`role`, `organization`, `period`, `sort_order`], [mandiri],
  [`educations`], [`institution`, `program`, `period`, `details`, `sort_order`], [mandiri],
  [`about_profiles`], [`name`, `headline`, `bio`, `email`], [mandiri],
  [`contacts`], [`label`, `url`, `sort_order`], [mandiri],
  [`contact_messages`], [`name`, `email`, `subject`, `message`, `is_read`], [mandiri],
)

Tabel infrastruktur: `cache` (driver database), `jobs`, dan `failed_jobs`.

== Route map

#tbl(
  caption: [Route publik dan admin utama.],
  columns: (0.6fr, 1.7fr, 1.7fr),
  [Akses], [URI], [Fungsi],
  [Publik], [`/`, `/about`, `/experience`, `/education`], [Halaman informasi],
  [Publik], [`/projects`, `/projects/{project:slug}`], [Daftar dan detail project published],
  [Publik], [`/contact`], [Form kontak dan throttle 3/menit],
  [API], [`/api/projects`, `/api/projects/{project:slug}`, `/api/categories`, `/api/technologies`], [JSON, throttle 60/menit],
  [Auth], [`/login`, `/logout`], [Masuk dan keluar],
  [Admin], [`/admin/dashboard`], [Agregat, cache, dan antrean],
  [Admin], [`/admin/projects`, `/admin/categories`, `/admin/technologies`, `/admin/skills`], [CRUD],
  [Admin], [`/admin/about`, `/admin/contacts`, `/admin/messages`, `/admin/profile`], [Konten dan pesan],
  [Admin], [`POST /admin/cache/clear`], [Bersihkan lima key portofolio],
)

= Lingkungan dan Workflow

== Tooling

- `mise` mengelola PHP 8.5 dan Node 24.
- Podman/Docker Compose menjalankan MariaDB 11 pada `127.0.0.1:3306`.
- `mise run setup`, `mise run dev`, `mise run test`, `mise run build`.
- `.env` untuk local; `.env.prod` untuk deploy. Tidak ada `.env.local`.
- Host kanonik `http://127.0.0.1:8000`; Vite `127.0.0.1:5173`.

== Alur kerja per pertemuan

1. Baca modul pertemuan dan `TASK.md`.
2. Implementasikan pada branch `pertemuan<x>` dengan commit atomic.
3. Jalankan test, build, dan screenshot.
4. Tulis laporan pertemuan.
5. Perbarui `CHANGELOG.md` dan bab kompendium ini.
6. Push branch dan sinkronkan `main`.

= Design System

Aplikasi memakai token Tailwind 4 dan komponen Blade sendiri.

- Warna: brand, surface, border, text, muted, success, warning, danger.
- Komponen: `x-ui.button`, `x-ui.card`, `x-ui.field`, `x-ui.alert`,
  `x-ui.badge`, `x-ui.page-header`, `x-ui.empty-state`, `x-ui.stat`,
  `x-ui.avatar`, `x-ui.nav-link`, `x-ui.sidebar-link`.
- Layout: publik, admin, auth.
- Tidak ada library komponen, Alpine, atau JavaScript framework.
- Route styleguide sudah dihapus; komponen dipakai langsung di halaman.

= Peta Konsep

Peta ini merangkum konsep yang dipakai dari pertemuan 4 sampai 14. Setiap baris
menjawab empat hal: apa definisinya, masalah apa yang diselesaikan, kapan dan
kenapa dipakai, serta bagaimana cara memakainya di proyek ini. Sumber utamanya
modul P4–P14; rujukan lengkap ada di Daftar Pustaka. Versi ringkas untuk review
cepat ada di `RINGKASAN.md` dan `ringkasan.pdf`.

#let mcell(body) = block[
  #set par(justify: false)
  #body
]

#let maptbl(caption: none, columns: auto, ..rows) = {
  set text(size: 9pt)
  let cells = rows.pos()
  let wrapped = cells.enumerate().map(((i, cell)) => {
    if calc.rem(i, 2) == 1 { mcell(cell) } else { cell }
  })
  tbl(caption: caption, columns: columns, ..wrapped)
}

== Dasar HTTP dan Laravel

#maptbl(
  caption: [Konsep dasar request dan komponen Laravel.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Request lifecycle`], [*Definisi.* Alur request dari `public/index.php` ke HTTP kernel, middleware, router, controller, lalu response. \
  *Masalah.* Tanpa alur yang jelas, sulit tahu di mana bug terjadi. \
  *Kapan.* Saat debugging middleware, route, atau response. \
  *Cara.* \
Ikuti urutan `index.php → Kernel → middleware → route → controller → response`.],
  [`Routing`], [*Definisi.* Memetakan URL dan method HTTP ke handler. \
  *Masalah.* URL tersebar dan sulit diubah. \
  *Kapan.* Setiap halaman atau endpoint baru. \
  *Cara.* \
  `Route::get('/projects', [ProjectController::class, 'index'])->name('projects.index');`],
  [`Controller`], [*Definisi.* Kelas yang menerima request dan mengembalikan view, redirect, atau JSON. \
  *Masalah.* Logika request bercampur dengan template. \
  *Kapan.* Semua aksi halaman dan API. \
  *Cara.* \
`public function index(): View { return view('portfolio.projects'); }`],
  [`Middleware`], [*Definisi.* Lapisan yang memeriksa request sebelum/sesudah controller. \
  *Masalah.* Pemeriksaan auth/role ditulis ulang di setiap route. \
  *Kapan.* Proteksi admin, rate limit, atau redirect tamu. \
  *Cara.* \
`->middleware(['auth', 'admin'])` atau `throttle:contact`.],
  [`Blade, layout, komponen`], [*Definisi.* Template server-side dengan directive dan komponen. \
  *Masalah.* HTML berulang di banyak halaman. \
  *Kapan.* Semua view; komponen untuk tombol, card, field, alert. \
  *Cara.* \
`@extends('layouts.app')`, `@section('content')`, `<x-ui.button>`.],
  [`CSRF, session, flash`], [*Definisi.* Token CSRF melindungi form; session menyimpan state; flash bertahan satu redirect. \
  *Masalah.* Form palsu dan pesan sukses yang hilang setelah redirect. \
  *Kapan.* Form POST/PUT/DELETE dan pesan setelah aksi. \
  *Cara.* \
`@csrf`, `session()->regenerate()`, `return back()->with('success', '...')`.],
  [`Validasi`], [*Definisi.* Aturan yang memeriksa input sebelum disimpan. \
  *Masalah.* Data kosong, email salah, atau file terlalu besar masuk ke database. \
  *Kapan.* Semua input dari pengguna. \
  *Cara.* \
`$validated = $request->validate(['email' => 'required|email|max:100']);`],
)

== Data dan Eloquent

#maptbl(
  caption: [Konsep penyimpanan data dan Eloquent.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Migration`], [*Definisi.* Skema database sebagai kode yang bisa dijalankan dan dibatalkan. \
  *Masalah.* Perubahan kolom tidak tercatat dan sulit disamakan antar mesin. \
  *Kapan.* Setiap tabel atau kolom baru. \
  *Cara.* \
`php artisan make:migration`, lalu `$table->string('title');` dan `php artisan migrate`.],
  [`Model dan Eloquent`], [*Definisi.* ORM yang memetakan baris tabel ke objek PHP. \
  *Masalah.* Query SQL manual berulang dan rawan salah. \
  *Kapan.* Semua akses data aplikasi. \
  *Cara.* \
`Project::query()->where('status', 'published')->get();`],
  [`Mass assignment`], [*Definisi.* Pengisian banyak kolom dari array sekaligus. \
  *Masalah.* Input pengguna bisa mengisi kolom yang tidak boleh diubah. \
  *Kapan.* `create()` dan `update()` dari request. \
  *Cara.* \
Daftarkan `$fillable` di model, lalu `$project->update($validated);`.],
  [`Relasi`], [*Definisi.* Hubungan antar tabel: `belongsTo`, `hasMany`, `belongsToMany`. \
  *Masalah.* Join manual dan data relasi yang tidak konsisten. \
  *Kapan.* Proyek–kategori, proyek–gambar, proyek–teknologi. \
  *Cara.* \
`return $this->belongsTo(Category::class);` lalu `$project->category->name`.],
  [`Eager loading dan N+1`], [*Definisi.* Memuat relasi dalam satu query tambahan, bukan satu query per baris. \
  *Masalah.* N+1 query membuat halaman lambat tanpa terlihat di data kecil. \
  *Kapan.* Daftar yang menampilkan relasi, misalnya card proyek. \
  *Cara.* \
`Project::with(['category', 'technologies', 'images'])->get();`],
  [`Query scope`], [*Definisi.* Method model yang membungkus kondisi query yang sering dipakai. \
  *Masalah.* Kondisi `published` atau `search` ditulis berulang. \
  *Kapan.* Filter yang dipakai di beberapa halaman. \
  *Cara.* \
`public function scopePublished(Builder $q): Builder { return $q->where('status', 'published'); }`],
  [`Pagination`], [*Definisi.* Memecah hasil query menjadi halaman. \
  *Masalah.* Semua baris dimuat sekaligus dan halaman menjadi berat. \
  *Kapan.* Daftar proyek, pesan, atau data admin. \
  *Cara.* \
`Project::paginate(9)->withQueryString();` lalu `{{ $projects->links() }}`.],
  [`Seeder dan factory`], [*Definisi.* Seeder mengisi data awal; factory membuat data untuk test. \
  *Masalah.* Database kosong saat demo dan test sulit disiapkan. \
  *Kapan.* Setup aplikasi dan setiap feature test. \
  *Cara.* \
`php artisan db:seed`; `Project::factory()->create()` di test.],
)

== Autentikasi dan keamanan

#maptbl(
  caption: [Konsep autentikasi, otorisasi, dan keamanan input.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Authentication`], [*Definisi.* Membuktikan identitas pengguna lewat login dan session. \
  *Masalah.* Halaman admin dapat dibuka siapa saja. \
  *Kapan.* Area admin dan profil. \
  *Cara.* \
Breeze login, `Auth::attempt($credentials)`, `auth()->user()`.],
  [`RBAC dan authorization`], [*Definisi.* Membatasi aksi berdasarkan peran atau izin. \
  *Masalah.* User biasa bisa mengubah data admin. \
  *Kapan.* Route admin, tombol edit/hapus, API tertentu. \
  *Cara.* \
Kolom `role`, middleware `EnsureAdmin`, `abort(403)` untuk non-admin.],
  [`Password hashing`], [*Definisi.* Menyimpan password sebagai hash satu arah. \
  *Masalah.* Password plain text bocor saat database dibuka. \
  *Kapan.* Registrasi, reset password, seeder akun. \
  *Cara.* \
`Hash::make($password)`; verifikasi dengan `Hash::check()`.],
  [`Upload dan storage`], [*Definisi.* Menyimpan file di disk dan mencatat path di database. \
  *Masalah.* File besar, tipe salah, atau file lama menumpuk. \
  *Kapan.* Thumbnail, avatar, gallery proyek. \
  *Cara.* \
`$path = $request->file('thumbnail')->store('projects/thumbnails', 'public');` dan validasi `image|max:4096`.],
  [`Rate limiting`], [*Definisi.* Membatasi jumlah request per IP dalam jendela waktu. \
  *Masalah.* Bot membanjiri form atau endpoint API. \
  *Kapan.* Form kontak, API publik, login. \
  *Cara.* \
`RateLimiter::for('contact', fn ($request) => Limit::perMinute(3)->by($request->ip()));` lalu `throttle:contact`.],
)

== Pencarian, API, dan rate limit

#maptbl(
  caption: [Konsep discovery dan REST API.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Search, filter, sorting`], [*Definisi.* Menyaring dan mengurutkan data berdasarkan parameter request. \
  *Masalah.* Pengguna tidak menemukan data di daftar panjang. \
  *Kapan.* Halaman proyek dan admin. \
  *Cara.* \
`->when($search, fn ($q) => $q->where('title', 'like', "%{$search}%"))` dan `->orderBy('project_date', 'desc')`.],
  [`REST API`], [*Definisi.* Endpoint JSON yang memakai resource dan method HTTP. \
  *Masalah.* Data hanya bisa dipakai halaman server-side. \
  *Kapan.* Klien mobile, dashboard eksternal, integrasi. \
  *Cara.* \
`Route::get('/projects', [Api\ProjectController::class, 'index']);` di `routes/api.php`.],
  [`API Resource`], [*Definisi.* Lapisan transformasi model menjadi bentuk JSON yang stabil. \
  *Masalah.* Field database bocor atau berubah tanpa sengaja. \
  *Kapan.* Semua respons API yang memuat model. \
  *Cara.* \
`return ProjectResource::collection($projects);` dan `whenLoaded('category')`.],
  [`Status code dan JSON`], [*Definisi.* Kode HTTP dan body JSON yang menyatakan hasil request. \
  *Masalah.* Klien tidak bisa membedakan sukses, validasi gagal, dan tidak ditemukan. \
  *Kapan.* Semua endpoint API dan error handler. \
  *Cara.* \
200 sukses, 201 dibuat, 404 tidak ada, 422 validasi, 429 rate limit.],
)

== Cache dan queue

#maptbl(
  caption: [Konsep performa dan pekerjaan asinkron.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Cache-aside`], [*Definisi.* Baca cache dulu; jika kosong, query database lalu simpan. \
  *Masalah.* Query yang sama diulang pada setiap kunjungan. \
  *Kapan.* Data sering dibaca, jarang berubah, sama untuk semua pengunjung. \
  *Cara.* \
`Cache::remember('portfolio.featured', 1800, fn () => Project::...->get());`],
  [`TTL dan invalidation`], [*Definisi.* TTL membatasi umur cache; invalidation menghapus cache saat data berubah. \
  *Masalah.* Data basi setelah admin mengubah data. \
  *Kapan.* Semua cache yang menampilkan data admin. \
  *Cara.* \
`Cache::forget('portfolio.featured')` setelah `update()`, `create()`, atau `delete()`.],
  [`Pengukuran query`], [*Definisi.* Menghitung query sebelum/sesudah cache, dipisah total dan domain. \
  *Masalah.* Cache terasa cepat tetapi tidak terbukti mengurangi query. \
  *Kapan.* Saat menambah cache atau mengukur performa. \
  *Cara.* \
`DB::listen(...)`, muat halaman dua kali, bandingkan query domain.],
  [`Queue, job, worker`], [*Definisi.* Job disimpan di antrean dan dijalankan worker di luar request. \
  *Masalah.* Notifikasi lambat menahan response form. \
  *Kapan.* Pekerjaan lambat atau gagal yang tidak harus selesai saat request. \
  *Cara.* \
`SendContactNotification::dispatch($message);` lalu `php artisan queue:work`.],
  [`Failed job dan retry`], [*Definisi.* Job yang melewati batas percobaan dicatat di `failed_jobs`. \
  *Masalah.* Job gagal hilang tanpa jejak dan tidak bisa diulang. \
  *Kapan.* Job eksternal, email, atau notifikasi. \
  *Cara.* \
`$tries = 2`, `failed()`, `php artisan queue:failed`, `queue:retry all`.],
  [`Idempotency`], [*Definisi.* Menjalankan pekerjaan yang sama berulang tanpa efek ganda. \
  *Masalah.* Retry bisa mengirim notifikasi dua kali. \
  *Kapan.* Job yang mungkin diulang setelah gagal. \
  *Cara.* \
Cek status/ID unik sebelum mengirim; jangan mengandalkan retry untuk efek samping.],
)

== Testing dan deployment

#maptbl(
  caption: [Konsep kualitas dan operasi.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Feature test`], [*Definisi.* Test yang mengirim request HTTP dan memeriksa response/database. \
  *Masalah.* Perubahan satu fitur merusak fitur lain tanpa terlihat. \
  *Kapan.* Setiap fitur yang punya route dan perilaku. \
  *Cara.* \
`$this->get('/projects')->assertOk()->assertSee('...');`],
  [`Test database dan phpunit`], [*Definisi.* Environment test terpisah dengan SQLite in-memory dan cache array. \
  *Masalah.* Test mengotori database pengembangan. \
  *Kapan.* Semua test otomatis. \
  *Cara.* \
`RefreshDatabase`, `phpunit.xml`, `php artisan test`.],
  [`Docker image, container, volume`], [*Definisi.* Image adalah paket; container adalah proses; volume adalah data persisten. \
  *Masalah.* “Berjalan di laptop” tetapi tidak di server. \
  *Kapan.* Deployment dan reproduksi environment. \
  *Cara.* \
`docker compose up -d --build`; volume `db-data` dan `app-storage`.],
  [`Multi-stage build`], [*Definisi.* Beberapa tahap build; hanya artifact yang dibutuhkan masuk ke image akhir. \
  *Masalah.* Image besar karena Node/Composer dan dev dependency ikut. \
  *Kapan.* Build production. \
  *Cara.* \
Tahap `vendor`, `assets`, lalu `runtime`; `COPY --from=...`.],
  [`Docker Compose`], [*Definisi.* Menjalankan beberapa service dan network dengan satu file. \
  *Masalah.* Menjalankan app, queue, dan db secara manual tidak konsisten. \
  *Kapan.* Development dan production kecil. \
  *Cara.* \
Service `app`, `queue`, `db`; host database `db`, bukan `127.0.0.1`.],
  [`Production environment`], [*Definisi.* Konfigurasi server: debug mati, aset build, cache config/route/view. \
  *Masalah.* Stack trace dan `.env` bocor; aplikasi lambat karena config dibaca ulang. \
  *Kapan.* Sebelum deploy. \
  *Cara.* \
`APP_DEBUG=false`, `php artisan config:cache`, `route:cache`, `view:cache`, `optimize`.],
  [`Deployment dan rollback`], [*Definisi.* Proses memindahkan image baru ke server dan mengembalikan versi lama bila gagal. \
  *Masalah.* Deploy tanpa rencana rollback memperpanjang downtime. \
  *Kapan.* Setiap rilis. \
  *Cara.* \
Build → up → migrate → optimize → verifikasi; simpan image sebelumnya untuk rollback.],
)

== Frontend dan aset

#maptbl(
  caption: [Konsep UI, aksesibilitas, dan aset.],
  columns: (0.8fr, 4.2fr),
  [Konsep], [Definisi, masalah, kapan, cara pakai],
  [`Tailwind dan komponen`], [*Definisi.* Utility CSS dan komponen Blade yang dipakai ulang. \
  *Masalah.* CSS dan markup duplikat di banyak halaman. \
  *Kapan.* Semua halaman. \
  *Cara.* \
Token di `app.css`, komponen `x-ui.button`, `x-ui.card`, `x-ui.field`.],
  [`Responsive layout`], [*Definisi.* Layout yang berubah sesuai lebar layar. \
  *Masalah.* Tabel/form rusak di ponsel. \
  *Kapan.* Halaman publik dan admin. \
  *Cara.* \
`grid`, `md:grid-cols-3`, `overflow-x-auto`, `container-page`.],
  [`Dialog aksesibel`], [*Definisi.* Dialog native dengan fokus terkelola dan label yang jelas. \
  *Masalah.* Konfirmasi hapus tidak terbaca screen reader atau fokus keluar dialog. \
  *Kapan.* Konfirmasi aksi destruktif dan form tambahan. \
  *Cara.* \
`<dialog>`, `showModal()`, `aria-labelledby`, tombol cancel/confirm.],
  [`Vite dan aset`], [*Definisi.* Build tool yang mengelola CSS/JS dan cache busting. \
  *Masalah.* Aset lama masih dipakai browser setelah deploy. \
  *Kapan.* Development dan build production. \
  *Cara.* \
`@vite([...])`, `npm run build`, manifest di `public/build`.],
)

= Pertemuan 4 — Routing dan View

== Kontrak modul

Modul memperkenalkan route, view Blade, dan layout dasar. Halaman yang dibentuk:
home, about, education, dan projects @module_p4.

== Implementasi

- Route dan view publik di `routes/web.php` dan `resources/views/`.
- Commit `6d4bdbd`.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 4: modul dan implementasi.],
  columns: (1.6fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Route dasar dan view], [Home, about, education, projects], [Selesai],
  [Layout Blade], [`layouts.app` dan komponen UI], [Selesai],
  [Navigasi], [Navbar publik dan menu mobile CSS-only], [Selesai],
)

= Pertemuan 5 — Controller dan Model

== Kontrak modul

Modul memperkenalkan controller, model Eloquent, dan form insert @module_p5.

== Implementasi

- `ProjectController` dan model `Project`.
- Form create project.
- Commit `6fa9cb2`.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 5: modul dan implementasi.],
  columns: (1.6fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Controller resource], [`ProjectController`], [Selesai],
  [Model dan migration], [`Project`, tabel `projects`], [Selesai],
  [Form insert], [`post.projects.create`], [Selesai],
)

= Pertemuan 6 — CRUD

== Kontrak modul

Modul melengkapi create, read, update, delete, validasi, dan flash message
@module_p6.

== Implementasi

- CRUD project, validasi, konfirmasi hapus.
- Commit `38db3ed` @repo_p6.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 6: modul dan implementasi.],
  columns: (1.6fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Edit dan update], [`ProjectController@edit/update`], [Selesai],
  [Hapus], [`ProjectController@destroy`], [Selesai],
  [Validasi dan pesan], [Feature test dan flash message], [Selesai],
)

= Pertemuan 7 — Eloquent ORM

== Status

Pertemuan 7 tidak memiliki slot submisi terpisah. Branch `pertemuan7` menunjuk commit
environment yang sama dengan pertemuan 8. Materi Eloquent tetap dipakai pada fitur
relasi di pertemuan 10 @module_p7.

= Pertemuan 8 — Seeder dan Pagination

== Kontrak modul

Modul meminta seeder, data contoh, pagination, pencarian, dan kontrol jumlah data per
halaman @module_p8.

== Implementasi

- `ProjectSeeder`, `ProjectTableSeeder`, scope `search`, `paginate()`.
- Commit `3b0ed22` dan `74a4feb` @repo_p8.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 8: modul dan implementasi.],
  columns: (1.6fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Seeder], [Dua seeder idempoten], [Selesai],
  [Pagination], [`paginate()` dan `links()`], [Selesai],
  [Pencarian dan per-page], [Scope `search`, `withQueryString()`], [Selesai],
)

= Pertemuan 9 — Authentication dan Middleware

== Kontrak modul

Modul meminta Breeze, session authentication, grup route admin (`/post` saat itu),
middleware `EnsureAdmin`, dan latihan registrasi/profil/role @module_p9.

== Implementasi

- Breeze 2.4.2, role, `EnsureAdmin`, registrasi ditutup, profil.
- Commit `cc227ab`; laporan rinci ada di `../p9-authentication/report.pdf`
  @repo_p9.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 9: modul dan implementasi.],
  columns: (1.6fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Breeze], [Controller/request/view auth], [Selesai],
  [Login/logout], [Session regenerate, invalidate, CSRF], [Selesai],
  [`/post` + `auth`], [Grup route admin; pindah ke `/admin` pada P11], [Selesai],
  [`EnsureAdmin`], [Role `admin`, 403 non-admin], [Selesai],
  [Latihan], [Registrasi 404, navbar, profil, role], [Selesai],
)

= Pertemuan 10 — Dashboard, Upload, dan Gallery

== Kontrak modul

Modul meminta dashboard agregat, komponen card, layout admin, upload thumbnail/avatar,
hapus file lama, gallery multiple upload, disk public, dan penugasan lanjutan
@module_p10.

== Implementasi

- Dashboard, statistik, CRUD taxonomy, upload, gallery, slug detail,
  experience/education.
- Commit fitur `43a5291` … `17a64d1`; laporan rinci ada di
  `../p10-dashboard-upload-gallery/report.pdf` @repo_p10.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 10: modul dan implementasi.],
  columns: (1.7fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Dashboard agregat], [`DashboardController`, `x-ui.stat`], [Selesai],
  [Layout admin], [Sidebar CSS-only, topbar, menu aktif], [Selesai],
  [Upload thumbnail/avatar], [Disk public, validasi dimensi, hapus file lama], [Selesai],
  [Gallery], [`hasMany`, `images[]`, batas 10, caption PUT], [Selesai],
  [Detail publik], [`/projects/{slug}`, gallery grid, draft 404], [Selesai],
  [Pengayaan], [Published/Draft, Skill Teratas, `withCount`, experience/education], [Selesai],
)

= Pertemuan 11 — Search, Filter, dan Sorting

== Kontrak modul

Modul meminta pencarian, filter kategori dan teknologi, sorting, pagination,
halaman detail proyek, serta pengelolaan data yang lebih lengkap di admin
@module_p11.

== Implementasi

- Scope `search` dan `sorted`, filter kategori/teknologi, empat mode sorting,
  pagination dengan `withQueryString()`, dan detail berdasarkan slug.
- Admin pindah dari `/post` ke `/admin`, dengan quick edit, bulk action, dan bulk
  add untuk proyek, kategori, skill, dan teknologi.
- Commit `d78b48b`; laporan rinci ada di
  `../p11-search-filter-sorting/report.pdf` @repo_p11.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 11: modul dan implementasi.],
  columns: (1.7fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Pencarian], [`scopeSearch`, input `search`], [Selesai],
  [Filter], [Kategori dan teknologi, `withQueryString()`], [Selesai],
  [Sorting], [Terbaru, terlama, judul, tanggal proyek], [Selesai],
  [Pagination], [9/18/27 per halaman, tiga kolom desktop], [Selesai],
  [Detail proyek], [`/projects/{project:slug}`, draft 404], [Selesai],
  [Admin], [`/admin`, quick edit, bulk, bulk add], [Selesai],
)

= Pertemuan 12 — REST API dan Rate Limiting

== Kontrak modul

Modul meminta REST API untuk proyek, kategori, dan teknologi, API Resource,
rate limiting, form kontak, serta pengelolaan pesan di admin @module_p12.

== Implementasi

- `routes/api.php` dengan empat endpoint publik, `ProjectResource`, dan
  `CategoryResource`/`TechnologyResource` bergaya `whenCounted`.
- Named limiter `portfolio-api` 60/menit per IP dan `contact` 3/menit per IP.
- Tabel `contact_messages`, form `/contact`, daftar/detail pesan admin, dan
  hitungan pesan belum dibaca di dashboard.
- Commit `93d0833`; laporan rinci ada di
  `../p12-rest-api-rate-limit/report.pdf` @repo_p12.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 12: modul dan implementasi.],
  columns: (1.7fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [API proyek], [`/api/projects`, filter, sorting, pagination], [Selesai],
  [Detail proyek], [`/api/projects/{project:slug}`, draft 404], [Selesai],
  [Kategori dan teknologi], [Endpoint dengan `projects_count`], [Selesai],
  [Rate limit], [`portfolio-api` 60/menit, `contact` 3/menit], [Selesai],
  [Form kontak], [Validasi, simpan, throttle, CSRF], [Selesai],
  [Admin messages], [Daftar, detail, status baca, dashboard], [Selesai],
)

= Pertemuan 13 — Cache dan Queue

== Kontrak modul

Modul meminta cache halaman publik dengan `Cache::remember()` dan
`Cache::forget()`, pengukuran query, job notifikasi kontak, worker, failed job,
retry, dan widget status di admin @module_p13.

== Implementasi

- `PortfolioCache` dengan lima key: `portfolio.featured` (30 menit),
  `portfolio.categories`, `portfolio.skills`, `portfolio.experiences`, dan
  `portfolio.educations` (60 menit).
- Invalidasi pada jalur tulis proyek, kategori, skill, teknologi, experience,
  dan education.
- `SendContactNotification` dengan `$tries = 2`, `failed()` log, dan pengelolaan
  `failed_jobs`; dashboard menampilkan status cache, pending jobs, dan failed jobs.
- Skrip `database/scripts/measure-queries.php` mereproduksi angka query dengan
  `SESSION_DRIVER=file`; suite 115 test dan 477 assertion.
- Commit `ebb1a5a`; laporan rinci ada di
  `../p13-cache-queue/report.pdf` @repo_p13.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 13: modul dan implementasi.],
  columns: (1.7fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Cache featured], [`portfolio.featured`, TTL 1800 detik], [Selesai],
  [Cache taxonomy], [Kategori, skill, experience, education, TTL 3600 detik], [Selesai],
  [Invalidasi], [Proyek, kategori, skill, teknologi, model event], [Selesai],
  [Pengukuran], [Skrip `DB::listen`, total dan domain query], [Selesai],
  [Queue], [`SendContactNotification`, driver database], [Selesai],
  [Failed job], [`$tries = 2`, `failed()`, `queue:retry`], [Selesai],
  [Widget admin], [Status cache, pending jobs, failed jobs], [Selesai],
)

= Pertemuan 14 — Testing dan Deployment

== Kontrak modul

Modul meminta feature test, `phpunit.xml`, factory, Dockerfile multi-stage,
Docker Compose untuk app/queue/db, deployment, dan verifikasi pasca-deploy
@module_p14.

== Implementasi

- Suite 115 test dan 477 assertion; `phpunit.xml` memakai SQLite in-memory,
  cache array, queue sync, dan session array.
- Dockerfile tiga tahap (vendor, assets, runtime); `compose.prod.yaml`
  menjalankan `app`, `queue`, dan `db`. Service `queue` ditambahkan agar worker
  hidup sebagai proses terpisah.
- Build image dicoba; daemon Docker rootless berhenti saat kompilasi ekstensi,
  sehingga verifikasi browser production belum selesai.
- Commit `9cb20d9`; laporan rinci ada di
  `../p14-testing-deployment/report.pdf` @repo_p14.

== Modul vs laprak

#tbl(
  caption: [Pertemuan 14: modul dan implementasi.],
  columns: (1.7fr, 2fr, 0.8fr),
  [Modul], [Implementasi], [Status],
  [Feature test], [115 test, 477 assertion], [Selesai],
  [`phpunit.xml`], [SQLite, array cache, sync queue], [Selesai],
  [Factory], [`UserFactory` dan helper test], [Adaptasi],
  [Dockerfile], [Tiga tahap, nginx + php-fpm + supervisor], [Selesai],
  [Compose], [`app`, `queue`, `db`, volume, healthcheck], [Selesai],
  [Deploy], [Build dicoba; daemon berhenti], [Sebagian],
)

= Roadmap Pertemuan Berikutnya

Bab ini diperbarui setiap Kamis setelah modul baru dibagikan.

#tbl(
  caption: [Rencana pertemuan berikutnya dan status kompendium.],
  columns: (0.7fr, 1.8fr, 1.2fr, 0.8fr),
  [Pertemuan], [Topik], [Rencana tanggal], [Status],
  [11], [Search, filter, dan sorting], [12 November 2026], [Selesai],
  [12], [REST API dan rate limiting], [18 November 2026], [Selesai],
  [13], [Cache dan queue], [26 November 2026], [Selesai],
  [14], [Testing dan deployment], [3 Desember 2026], [Selesai],
)

= Lampiran

== Commit map

#tbl(
  caption: [Commit acuan per pertemuan.],
  columns: (0.8fr, 1.6fr, 2fr),
  [Pertemuan], [Commit], [Isi],
  [4], [`6d4bdbd`], [Routing dan view],
  [5], [`6fa9cb2`], [Model dan controller],
  [6], [`38db3ed`], [CRUD],
  [8], [`3b0ed22`, `74a4feb`], [Seeder, pagination, environment],
  [9], [`cc227ab`], [Breeze, role, middleware],
  [10], [`43a5291` … `17a64d1`], [Dashboard, upload, gallery],
  [11], [`d78b48b`], [Search, filter, sorting, admin `/admin`],
  [12], [`93d0833`], [REST API, rate limit, contact messages],
  [13], [`ebb1a5a`], [Cache, queue, pengukuran query],
  [14], [`9cb20d9`], [Testing, deployment, queue service],
  [Final], [`d6cb24c`], [P14 branch dan changelog],
)

== Status laporan

- Laporan P9: `../p9-authentication/report.pdf`
- Laporan P10: `../p10-dashboard-upload-gallery/report.pdf`
- Laporan P11: `../p11-search-filter-sorting/report.pdf`
- Laporan P12: `../p12-rest-api-rate-limit/report.pdf`
- Laporan P13: `../p13-cache-queue/report.pdf`
- Laporan P14: `../p14-testing-deployment/report.pdf`
- Laporan P4–P8: folder `../p4-*` sampai `../p8-*`

#text(size: 1.1em, weight: "bold")[Cara memperbarui kompendium]

1. Baca modul pertemuan baru dan laporan yang sesuai.
2. Tambahkan bab dengan tabel modul vs implementasi.
3. Perbarui route map, skema, roadmap, dan commit map bila berubah.
4. Perbarui `CHANGELOG.md`, lalu compile `typst compile compendium.typ compendium.pdf`.
