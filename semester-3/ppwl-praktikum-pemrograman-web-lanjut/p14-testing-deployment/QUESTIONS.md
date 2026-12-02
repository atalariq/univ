# Pertanyaan untuk Pertemuan 14

Dipakai saat kelas/testing dan deployment. Tandai pertanyaan yang sudah
terjawab. Bagian 1 adalah prioritas kalau waktu terbatas.

## 1. Sepuluh pertanyaan prioritas

1. Untuk project sekecil portofolio ini, kapan Docker Compose lebih masuk akal
   daripada Laravel Cloud/Forge atau VPS biasa?
2. Bagaimana urutan deploy yang aman agar migration tidak memutus request:
   `migrate --force` dulu, `optimize` dulu, atau ada strategi zero-downtime?
3. Kalau migration sudah terlanjur jalan dan deploy gagal, bagaimana rollback
   yang benar tanpa menghapus data?
4. Bagaimana `queue:restart` dipakai setelah deploy supaya worker memakai kode
   baru, dan bagaimana memastikan tidak ada job yang hilang?
5. Secrets production (APP_KEY, DB_PASSWORD, API key AI) sebaiknya disimpan di
   `.env`, Docker secret, atau secret manager? Apa batas aman untuk praktikum?
6. Laravel Rust beta 1 Desember 2026: apakah ini pengganti Laravel PHP, dan
   kapan tim sebaiknya memilih Rust?
7. Klaim benchmark Laravel Rust 18x lebih cepat: workload apa yang diukur,
   dibanding PHP-FPM, Octane, atau FrankenPHP?
8. Fitur Laravel 13 mana yang paling relevan untuk project ini: AI SDK,
   passkeys, JSON:API resources, atau semantic search? Kenapa?
9. Dengan 90% developer memakai AI agent mingguan, skill apa yang justru makin
   penting dan tidak boleh diserahkan ke agent?
10. Untuk semester 4, mata kuliah mana yang paling dekat dengan PPWL, dan
    proyek apa yang sebaiknya saya siapkan dari sekarang?

## 2. Deployment dan production

- [ ] Kapan `APP_DEBUG=false` wajib, dan apa saja yang bocor kalau lupa?
- [ ] Bagaimana memastikan document root hanya `public/` di nginx/Apache?
- [ ] Bagaimana membuat healthcheck yang benar untuk app, queue, dan db?
- [ ] Apakah healthcheck cukup `curl /` atau perlu endpoint `/up`?
- [ ] Bagaimana menangani upload file saat app berjalan lebih dari satu
  container? Apakah volume bersama cukup?
- [ ] Bagaimana backup database MariaDB dan volume upload yang benar?
- [ ] Bagaimana strategi log: `stderr`, file, atau log aggregator?
- [ ] Bagaimana memantau failed job dan mengulanginya di production?
- [ ] Kapan `queue:flush` aman, dan kapan justru berbahaya?
- [ ] Bagaimana mengatur `restart: unless-stopped` dan `stop_grace_period`
  untuk queue worker?
- [ ] Bagaimana membatasi resource CPU/RAM container di server bersama?
- [ ] Bagaimana HTTPS/domain dipasang: reverse proxy, Cloudflare Tunnel, atau
  load balancer?
- [ ] Apakah `SESSION_SECURE_COOKIE=true` cukup untuk keamanan cookie?
- [ ] Bagaimana CI/CD minimal: test, build image, push registry, deploy?
- [ ] Bagaimana rollback image dan migration kalau deploy baru bermasalah?
- [ ] Berapa biaya kasar VPS + volume + object storage untuk project ini?
- [ ] Apakah Laravel Cloud lebih murah/cepat untuk project kampus?

## 3. Laravel terbaru dan Laravel Rust

Konteks: Laravel 13 rilis 17 Maret 2026 (PHP 8.3 minimum; AI SDK, passkeys,
JSON:API resources, PHP attributes, semantic search). Laravel Rust beta rilis
1 Desember 2026 (Rust, Tokio/Axum, routing, models, queues, mail, auth, Inertia;
Laravel Cloud kini juga mendukung Rails, Django, Go, Node, dan Rust).

- [ ] Fitur Laravel 13 mana yang paling layak dicoba di project portofolio?
- [ ] AI SDK Laravel 13: bagaimana biaya, privasi, dan evaluasinya?
- [ ] Passkeys: apakah menggantikan password biasa, atau pelengkap?
- [ ] JSON:API resources: kapan lebih baik daripada API Resource biasa?
- [ ] PHP attributes: bagian mana yang paling membantu di Laravel 13?
- [ ] Semantic search di query builder: bedanya dengan full-text dan embedding?
- [ ] Laravel 13.45: apa dampak migration duration, job memory, dan batched
  cache writes untuk deployment?
- [ ] Laravel Rust: apa yang sudah stabil dan apa yang masih beta?
- [ ] Laravel Rust: apakah Eloquent-nya kompatibel dengan Eloquent PHP?
- [ ] Laravel Rust: bagaimana deployment-nya di Laravel Cloud?
- [ ] Laravel Rust: apakah build time dan ukuran binary jadi masalah?
- [ ] Laravel Rust: kapan pindah masuk akal, dan kapan justru overkill?
- [ ] Laravel Cloud polyglot: apa artinya untuk tim yang memakai banyak stack?
- [ ] Nightwatch, Octane, FrankenPHP, Reverb: mana yang perlu dipelajari dulu?
- [ ] MCP, Boost, Converse, Agent Kit: apa relevansinya untuk workflow
  praktikum dan tugas akhir?

## 4. Lanskap industri web development

Konteks: survei 2026 menunjukkan sekitar 90% developer memakai AI coding agent
setiap minggu dan 68% setiap hari; sebagian deployment di Vercel dimulai oleh
agent.

- [ ] Skill apa yang tetap paling dicari kalau AI sudah bisa menulis kode?
- [ ] Apakah SPA masih default, atau MPA/HTMX/RSC mulai lebih sering dipilih?
- [ ] TypeScript: wajib untuk lulusan 2026, atau tergantung stack?
- [ ] Edge/serverless vs container: kapan masing-masing dipakai?
- [ ] Observability (log, metric, trace): apa minimum yang harus dikuasai?
- [ ] Supply-chain security (npm/composer) dan AI-generated code: bagaimana
  mengauditnya?
- [ ] Monorepo vs polyrepo: kapan mulai terasa perlu?
- [ ] Portofolio seperti apa yang benar-benar dilihat recruiter: proyek,
  kontribusi open source, atau blog teknis?
- [ ] Untuk fresh graduate, lebih baik dalam satu stack atau banyak stack?
- [ ] Bagaimana AI mengubah proses code review dan testing di industri?

## 5. Praktik AI

- [ ] Bagaimana memverifikasi output AI agent sebelum masuk ke codebase?
- [ ] Prompt/context seperti apa yang menghasilkan perubahan paling akurat?
- [ ] RAG vs fine-tuning vs prompt panjang: kapan masing-masing dipakai?
- [ ] Evals: bagaimana mengukur kualitas fitur AI secara kuantitatif?
- [ ] MCP menyelesaikan masalah apa yang tidak diselesaikan API biasa?
- [ ] Local model vs API: kapan privasi/biaya membuat local model menang?
- [ ] Prompt injection dan tool use: mitigasi minimum apa yang wajib?
- [ ] Data apa yang tidak boleh dikirim ke model pihak ketiga?
- [ ] Kode hasil AI: bagaimana lisensi, attribution, dan kebijakan kampus?
- [ ] Bagaimana memakai AI tanpa kehilangan pemahaman konsep?
- [ ] Bagaimana menulis disclosure penggunaan AI di laporan/tugas?
- [ ] Apakah agent cocok untuk refactor besar, atau hanya task kecil?

## 6. Semester 4

| No | Kode | Mata kuliah | SKS | Pertanyaan kunci |
|---|---|---|---|---|
| 1 | SVPL261409 | Verifikasi dan Validasi Perangkat Lunak | 2 | Apakah lanjutan P14? Tools apa? Ada proyek? |
| 2 | SVPL261401 | Animasi dan Desain Multimedia | 2 | Software apa? Perlu skill seni? Deliverable? |
| 3 | SVPL261403 | Kecerdasan Artifisial | 2 | Matematika/Python apa yang perlu disiapkan? |
| 4 | SVPL261402 | Interoperabilitas | 2 | Standar/API apa? Studi kasus? |
| 5 | SVPL261404 | Metodologi Penelitian | 2 | Topik dari praktikum? Format proposal? |
| 6 | SVPL261405 | Praktikum Animasi dan Desain Multimedia | 2 | Tools, kelompok, deliverable? |
| 7 | SVPL261407 | Praktikum Sistem Administrasi dan Informasi Terdistribusi | 2 | Stack, topik, kaitan dengan deployment? |
| 8 | SVPL261408 | Proyek Aplikasi Lanjut | 2 | Proyek kelompok? Bisa lanjutkan portofolio? |
| 9 | SVPL261406 | Praktikum Pengujian Perangkat Lunak | 2 | Lanjutan V&V? Tools? |
| 10 | SVKF261401 | Ide Kreatif dan Kewirausahaan | 2 | Ide dari proyek? Pitch? Pendanaan? |

Pertanyaan umum:

- [ ] Dari 20 SKS ini, mana yang paling berat secara jam praktik (340 menit
  per lab)?
- [ ] Apakah ada mata kuliah yang sebaiknya diambil berurutan?
- [ ] Apakah proyek PPWL bisa dipakai ulang untuk Proyek Aplikasi Lanjut?
- [ ] Bagaimana kebijakan AI di semester 4: boleh, dilarang, atau wajib
  disclosure?
- [ ] Apakah ada asprak/lab yang perlu disiapkan lebih awal?
- [ ] Bagaimana bentuk tugas akhir dan apakah dimulai semester 4?
- [ ] Mata kuliah mana yang paling relevan untuk backend/web career?
- [ ] Mata kuliah mana yang paling relevan untuk AI engineering?
- [ ] Apakah ada sertifikasi/tools yang sebaiknya diambil paralel?
- [ ] Bagaimana mengatur waktu antara 4 lab dan proyek pribadi?

## 7. Meta dan keaktifan

- [ ] Konsep apa yang paling sering ditanyakan asprak saat praktikum?
- [ ] Bagaimana menjawab pertanyaan “kenapa” tanpa membaca slide?
- [ ] Apakah lebih baik bertanya di kelas atau setelah praktikum?
- [ ] Bacaan tambahan apa yang direkomendasikan di luar modul?
- [ ] Bagaimana menilai apakah jawaban kita sudah cukup dalam?
- [ ] Topik apa yang sebaiknya saya pelajari sebelum pertemuan berikutnya?
