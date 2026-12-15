# Brief UAS ADPL — SRS Sistem Katalog Souvenir Citra Productions

Kelompok 17 · Dokumen versi 1.0 (12 Desember 2026) · Standar ISO/IEC/IEEE 29148:2018

Brief ini pegangan ujian lisan, bukan naskah presentasi. Fokusnya alur
kebutuhan → spesifikasi → desain dan konsistensi SRS. Semua fakta di bawah
diambil dari SRS; bagian yang merupakan kesimpulan penulis ditandai.

## 1. Kalimat inti yang harus bisa diucapkan

> Sistem Katalog Souvenir Citra Productions adalah website katalog publik tanpa
> akun dan CMS admin satu peran. Pengunjung melihat katalog, portofolio,
> testimoni, dan FAQ, lalu diarahkan ke WhatsApp untuk konsultasi dan pemesanan.
> Admin mengelola konten dan memoderasi testimoni/FAQ. Sistem tidak memproses
> pembayaran atau transaksi.

Ini penting karena dosen menilai pemahaman alur requirement, bukan hafalan fitur.

## 2. Konteks, tujuan, dan scope

**Masalah bisnis.** Citra Productions adalah bisnis rumahan pembuat souvenir
(medali, plakat, samir, pin, selempang). Informasi produk sebelumnya disampaikan
lewat WhatsApp atau pertemuan langsung, sehingga calon client harus menghubungi
admin untuk mengetahui produk, variasi, dan kisaran harga. Akibatnya muncul
pertanyaan berulang dan konten sulit diperbarui.

**Tujuan bisnis (BG).**

| ID | Tujuan |
| --- | --- |
| BG-01 | Katalog dan portofolio dapat diakses tanpa akun. |
| BG-02 | Mengurangi pertanyaan berulang soal produk, harga, dan waktu pengerjaan. |
| BG-03 | Admin bisa memperbarui produk, foto, portofolio, FAQ, testimoni, dan kontak tanpa mengubah kode. |
| BG-04 | Menjaga kualitas konten publik lewat moderasi FAQ dan testimoni. |
| BG-05 | Mengarahkan calon pelanggan ke WhatsApp dengan konteks produk yang jelas. |
| BG-06 | Menyediakan kontrak API yang bisa dipakai antarmuka web dan klien lain di masa depan. |

**Dalam scope.** Website publik (katalog, pencarian/filter, detail produk dengan
carousel, portofolio, testimoni + thumbs up, FAQ + form pertanyaan, CTA
WhatsApp, kontak/footer) dan CMS Admin (login/logout, dashboard, kelola produk,
kategori, packaging, portofolio, testimoni + approval, FAQ + approval, kontak
dan footer).

**Di luar scope.** Pembayaran online/payment gateway, checkout/transaksi
(pemesanan manual via WhatsApp), akun untuk client, multi-bahasa (hanya Bahasa
Indonesia).

**Aktor dan stakeholder.**

- **Client/Pengunjung** — tanpa akun, akses baca ke konten publik, bisa mengirim
  testimoni dan pertanyaan FAQ (keduanya berstatus pending).
- **Admin** — personel internal Citra Productions, satu-satunya peran berakun,
  hak penuh atas CMS.
- **Sistem eksternal** — WhatsApp (tautan click-to-chat, tanpa API), layanan
  peta untuk tombol Maps, Instagram (tautan keluar). Tidak ada integrasi
  pembayaran, marketplace, CRM, atau sistem internal Citra Productions.
- **Stakeholder dokumen** — tim pengembang, UI/UX, PM, pemilik usaha, QA, dosen
  dan asisten praktikum.

**Batasan utama (C).** Frontend SPA Vue 3 + Vite + Vue Router 4 (hash routing);
backend Laravel 13 di PHP 8.5 dengan PostgreSQL 18; komunikasi REST JSON dengan
kontrak OpenAPI 3.1.2 yang disusun lebih dulu (contract-first); antarmuka
berbahasa Indonesia dan mobile-first; frontend tidak menyimpan data bisnis dan
tidak punya basis data sendiri; foto disimpan di volume terpisah (basis data
hanya menyimpan path relatif); hanya satu peran admin; tanpa pembayaran.

**Asumsi dan dependensi.** Pengguna punya internet dan browser modern; pemilik
menyediakan data produk dan konten; admin melakukan moderasi berkala; mayoritas
pengunjung memakai smartphone. Dependensi: layanan WhatsApp, layanan peta,
ketersediaan data dari CMS, dan lingkungan container (Docker/Podman) milik
pemilik.

## 3. Gambaran umum sistem

**Arsitektur decoupled client–server.**

- Presentation layer: SPA Vue 3 untuk halaman publik dan panel admin.
- Logic and service layer: API Laravel memvalidasi input, menegakkan aturan
  bisnis dan otorisasi, memproses foto, menyusun respons JSON.
- Data and storage layer: PostgreSQL untuk data relasional, volume persisten
  untuk file foto. Keduanya di luar image aplikasi.
- Security and integration layer: token Bearer, CORS, rate limiting, validasi
  input, pemisahan data publik dan admin.

**Antarmuka sistem (SI).** SI-01 SPA ↔ REST API (satu-satunya jalur data
frontend–backend, HTTPS/JSON); SI-02 API ↔ PostgreSQL; SI-03 API ↔ volume foto;
SI-04 SPA → WhatsApp (tautan keluar); SI-05 SPA → layanan peta (tautan keluar).

**DFD.**

- **DFD Level 0 / context diagram (Gambar 2):** dua entitas eksternal
  (Client/Pengunjung dan Admin) bertukar data dengan satu proses utama, Sistem
  Katalog Souvenir. Client mengirim kata kunci, filter kategori, pertanyaan FAQ,
  dan testimoni; sistem mengembalikan informasi produk, portofolio, FAQ,
  testimoni, konten situs, dan kontak. Admin mengelola produk, kategori, foto,
  portofolio, FAQ, testimoni, akun, dan moderasi; sistem mengembalikan token
  akses, ringkasan dashboard, antrean moderasi, serta status validasi.
- **DFD Level 1 (Gambar 3 di Bab 2.1 dan Gambar 34 di Appendix D):** menguraikan
  sistem menjadi sembilan proses utama, meliputi autentikasi admin, pengelolaan
  produk/kategori/packaging, konten situs dan kontak, portofolio, moderasi FAQ
  dan testimoni, penyajian katalog publik, serta penerimaan pengajuan publik.
  Setiap proses terhubung ke penyimpanan data.

**Model data (ERD, Gambar 29).** 13 tabel: 12 tabel domain + `users`,
`categories`, `products`, `product_photos`, `packagings`, `packaging_product`,
`portfolios`, `portfolio_photos`, `testimonies`, `testimony_upvotes`, `faqs`,
`site_contents`, dan `personal_access_tokens` untuk token autentikasi. Produk
adalah pusat data katalog.

| Relasi | Kardinalitas | Catatan |
| --- | --- | --- |
| Category → Product | 1–N | Kategori yang masih dipakai tidak bisa dihapus (RESTRICT, HTTP 409). |
| Product → Product Photo | 1–N | CASCADE; file foto ikut dihapus. |
| Product → Testimony | 1–N | Tag produk opsional; produk dihapus → tag NULL. |
| Product ↔ Packaging | N–M via `packaging_product` | Packaging yang masih dipakai tidak bisa dihapus (RESTRICT). |
| Portfolio → Portfolio Photo | 1–N | CASCADE. |
| Testimony → Testimony Upvote | 1–N | Satu `ip_hash` hanya sekali per testimoni. |
| User → FAQ | 1–N | `answered_by`; user dihapus → SET NULL. |
| User → Personal Access Token | 1–N | CASCADE. |

Aturan data penting: `products.is_published`, `testimonies.status`
(pending/approved/rejected) + `is_published`, `faqs.status` + `is_published`.
Konten publik hanya yang berstatus approved dan `is_published = true`.

## 4. Functional Requirements (FR-01 s.d. FR-22)

Setiap FR punya atribut Description, Inputs, Processing, Outputs, Associated Use
Case, Constraints, Priority, Traceability, lalu sub-FR ber-ID unik dengan kata
"harus". Semua FR diverifikasi dengan Test dan Demonstration.

| FR | Fitur | Aktor | Prioritas | UC | Activity / Sequence |
| --- | --- | --- | --- | --- | --- |
| FR-01 | Halaman Utama | Client | Must | UC-01 | G35 / G57 |
| FR-02 | Katalog: lihat, cari, filter | Client | Must | UC-02 | G36 / G58 |
| FR-03 | Detail produk + carousel | Client | Must | UC-03 | G37 / G59 |
| FR-04 | Portofolio | Client | Must | UC-04 | G38 / G60 |
| FR-05 | Testimoni + thumbs up | Client | Should | UC-05 | G39 / G61 |
| FR-06 | Memberi testimoni | Client | Should | UC-06 | G40 / G62 |
| FR-07 | Melihat FAQ | Client | Must | UC-07 | G41 / G63 |
| FR-08 | Mengajukan pertanyaan FAQ | Client | Must | UC-08 | G42 / G64 |
| FR-09 | CTA WhatsApp | Client | Must | UC-09 | G43 / G65 |
| FR-10 | Kontak/footer | Client | Must | UC-10 | G44 / G66 |
| FR-11 | Login CMS | Admin | Must | UC-11 | G45 / G67 |
| FR-12 | Dashboard | Admin | Should | UC-12 | G46 / G68 |
| FR-13 | Kelola produk | Admin | Must | UC-13 | G47 / G69 |
| FR-14 | Kelola kategori | Admin | Must | UC-14 | G48 / G70 |
| FR-15 | Kelola portofolio | Admin | Must | UC-15 | G49 / G71 |
| FR-16, FR-17 | Kelola & approval testimoni | Admin | Should | UC-16, UC-17 | G50–51 / G72 |
| FR-18, FR-19 | Kelola & approval FAQ | Admin | Must | UC-18, UC-19 | G52–53 / G73 |
| FR-20 | Kelola kontak & footer | Admin | Must | UC-20 | G54 / G74 |
| FR-21 | Logout CMS | Admin | Must | UC-21 | G55 / G75 |
| FR-22 | Kelola packaging | Admin | Must | UC-22 | G56 / G76 |

Sequence diagram per fitur ada di Gambar 57–76; gabungan seluruh fitur di
Gambar 77–82. Use case diagram di Gambar 31–33.

### 4.1 Lima fitur inti yang wajib dikuasai

**A. Katalog dan detail produk (FR-02, FR-03).**
Alur: pengunjung membuka katalog → sistem mengambil produk `is_published` dari
API → filter kata kunci/kategori dan pagination → memilih produk → halaman detail
menampilkan carousel foto, rentang harga minimum–maksimum, kategori, packaging,
deskripsi, tombol WhatsApp/bagikan/kembali. Jika harga maksimum kosong, tampil
"Mulai Rp{harga minimum}" (BR-09). Jika produk disembunyikan/tidak ada, API
mengembalikan 404 dan UI menampilkan pesan tidak tersedia. Jika belum ada foto,
tampil placeholder. Pencarian dan filter tidak memuat ulang seluruh halaman
(NFR-PER-03). Data: `products`, `categories`, `product_photos`, `packagings`,
`packaging_product`.

**B. Testimoni dan moderasi (FR-05, FR-06, FR-16, FR-17).**
Pengunjung hanya melihat testimoni approved + published. Thumbs up menambah
jumlah dukungan; backend meng-hash IP dan menolak dukungan kedua dari hash yang
sama (BR-08, NFR-SEC-07). Form testimoni: nama opsional (kosong → "Anonim"),
tag produk opsional, isi wajib 5–100 karakter; data disimpan `pending` dan
ditolak jika antrean pending sudah 200 entri (HTTP 503). Admin memoderasi lewat
tiga tab (Tayang, Menunggu Persetujuan, Ditolak): setujui, tolak, pulihkan,
sembunyikan/tampilkan, atau hapus setelah konfirmasi. Data: `testimonies`,
`testimony_upvotes`, `products`.

**C. FAQ dan approval (FR-07, FR-08, FR-18, FR-19).**
FAQ publik hanya yang approved + published, ditampilkan sebagai akordeon.
Pengunjung mengirim pertanyaan (nama opsional, pertanyaan wajib) → status
pending. Admin membuka tab Pertanyaan Masuk, mengisi jawaban (wajib, maks. 300
karakter), lalu memilih Setujui & Tayangkan atau Tolak. Admin juga bisa
menambah FAQ manual (status langsung approved, source admin, published) dan
memulihkan pertanyaan yang ditolak. Pertanyaan yang ditolak tidak tampil publik.
Data: `faqs`, `users`.

**D. CTA WhatsApp (FR-09).**
Tombol membentuk tautan `https://wa.me/{nomor}?text={teks_terenkode}`. Sistem
tidak mengirim pesan dan tidak menyimpan percakapan. Nomor diambil dari
`site_contents` yang dikelola admin. Kegagalan layanan eksternal hanya
memengaruhi tautan, bukan fungsi katalog.

**E. Login dan kelola produk (FR-11, FR-13).**
Login memakai email + password; kredensial valid → token Bearer dengan
`expires_at`; akses CMS tanpa token dialihkan ke halaman login; logout mencabut
token (FR-21). Kelola produk mencakup tambah/ubah/hapus, unggah beberapa foto,
pilih kategori dan packaging, serta sembunyikan/tampilkan produk tanpa
menghapus. Validasi: kolom wajib, format dan ukuran foto (maks. 5 MiB, dimensi
maks. 6000×6000, JPEG/PNG/WebP), konfirmasi sebelum hapus. Data: `users`,
`products`, `product_photos`, `categories`, `packagings`, `packaging_product`.

## 5. Non-Functional Requirements (NFR)

NFR ditulis dengan ukuran, kondisi, dan metode verifikasi (Test, Demonstration,
Inspection, Analysis).

| Kelompok | Contoh terukur dari SRS | Verifikasi |
| --- | --- | --- |
| Performance (NFR-PER) | LCP halaman utama ≤ 3,0 detik pada Fast 4G (Lighthouse); respons API baca publik ≤ 1 detik pada 95% permintaan dengan 50 pengguna bersamaan; latensi p95 tetap ≤ 1 detik saat CRUD CMS; pagination default 15, maks. 50 item; unggah foto ≤ 5 MiB selesai ≤ 15 detik pada 2 vCPU; melayani ≥ 50 pengguna publik bersamaan. | Test, Demonstration, Inspection |
| Security (NFR-SEC) | Password di-hash Argon2id/bcrypt cost ≥ 12; semua endpoint admin menolak token tidak valid dan token dicabut saat logout; input divalidasi di backend; HTTPS/TLS ≥ 1.2; CORS hanya origin terkonfigurasi; rate limit login 5/menit, pengajuan testimoni/FAQ 5/10 menit, dukungan 30/menit, endpoint admin 120/menit (HTTP 429 + Retry-After); IP dukungan di-hash; upload diperiksa MIME/magic bytes, EXIF dibuang, orientasi diluruskan, encode ulang, direktori foto tidak mengeksekusi skrip; data publik dipisah dari data admin; dialog konfirmasi untuk aksi hapus; mitigasi XSS (tanpa `v-html`, auto-escaping Vue, CSP). | Test, Inspection, Demonstration |
| Reliability (NFR-REL) | Ketersediaan ≥ 99% per bulan di luar pemeliharaan terjadwal; data dan foto di volume persisten di luar image; migrasi saat container mulai dengan advisory lock, snapshot sebelumnya, expand-and-contract; pesan error ramah + opsi muat ulang. | Analysis, Inspection, Test |
| Usability (NFR-USB) | Bahasa Indonesia, mobile-first dan responsif; komponen konsisten; placeholder foto dan avatar inisial; alt text dan label formulir; admin bisa menyelesaikan operasi CMS utama tanpa mengubah kode atau bantuan pengembang. | Inspection, Demonstration |
| Maintainability (NFR-MNT) | Frontend–backend decoupled lewat REST; kontrak OpenAPI 3.1.2 disusun sebelum implementasi, dirender dengan Scalar, dan bisa diunduh; respons tes diperiksa terhadap skema OpenAPI; Pint + PHPUnit; alamat API dari env; skema DB lewat migrasi. | Inspection, Test |
| Portability (NFR-PRT) | Browser modern di smartphone/desktop; build frontend bisa dilayani server web statis apa pun; image backend jalan di Docker maupun Podman; lokasi foto bisa dipindah tanpa ubah kode. | Test, Inspection, Demonstration |
| Other (NFR-OTH) | Fitur bisa diuji otomatis terhadap PostgreSQL dan kontrak OpenAPI; API bisa dipakai klien lain tanpa ubah kontrak (respons tunggal `data`, daftar `data/links/meta`, error `message/errors`); endpoint lama tidak berubah saat menambah entitas/endpoint; komponen UI reusable. | Inspection, Test |
| Observability (NFR-OBS) | `GET /api/v1/health` tanpa autentikasi mengecek PostgreSQL dan akses tulis volume foto (200 sehat, 503 gagal); log JSON ke stdout/stderr memuat timestamp, level, request_id, method, path, status_code, duration_ms dan tidak memuat password/token/IP mentah; metrik minimum; SLI/SLO selaras availability ≥ 99% dan p95 baca publik ≤ 1000 ms. | Test, Inspection, Demonstration, Analysis |

**Cara verifikasi.** FR diuji dengan skenario Positive, Negative, dan
Alternative di Bab 7.1 (misalnya TC-02.1-1 katalog tampil, TC-02.1-2 katalog
kosong, TC-03.1-3 produk disembunyikan → 404, TC-05.2-3 dukungan kedua ditolak,
TC-11.1-4 akses CMS tanpa login dialihkan). NFR diuji lewat TC-NFR-01 s.d.
TC-NFR-10 (beban 50 pengguna, Lighthouse, isolasi CMS, token tidak valid,
rate limit, CORS, MIME/ukuran foto, pemulihan backup, health check, log
terstruktur).

## 6. Traceability, aturan bisnis, dan penerimaan

**Rantai keterlacakan.** Setiap FR terhubung ke BG → UC → antarmuka (U/A) →
activity/sequence diagram → entitas data → test case. Matriks lengkap ada di
Appendix C. Contoh:

| FR | BG | UC | UI | Diagram | Entitas | Test |
| --- | --- | --- | --- | --- | --- | --- |
| FR-02 | BG-01 | UC-02 | U-01, U-03 | G36 / G58 | products, categories, product_photos | TC-02.1-1..2, TC-02.2-1..2, TC-02.3-1 |
| FR-03 | BG-01, BG-02 | UC-03 | U-02 | G37 / G59 | products, product_photos, packagings, packaging_product, categories | TC-03.1-1..3 |
| FR-06 | BG-04 | UC-06 | U-05 | G40 / G62 | testimonies, products | TC-06.1-1..3 |
| FR-11 | BG-03 | UC-11 | A-01 | G45 / G67 | users | TC-11.1-1..4 |
| FR-13 | BG-03 | UC-13 | A-03 | G47 / G69 | products, product_photos, packagings, packaging_product, categories | TC-13.1-1..3, TC-13.2-1, TC-13.3-1, TC-13.4-1 |
| FR-17 | BG-03, BG-04 | UC-17 | A-07 | G51 / G72 | testimonies, testimony_upvotes | TC-17.1-1..2, TC-17.2-1, TC-17.3-1..2 |
| FR-19 | BG-02, BG-03, BG-04 | UC-19 | A-06 | G53 / G73 | faqs, users | TC-19.1-1..2, TC-19.2-1, TC-19.3-1..2 |

NFR juga dipetakan ke BG dan FR terkait (mis. NFR-PER → FR-01, FR-02, FR-13;
NFR-SEC → FR-05, FR-06, FR-08, FR-11, FR-21, FR-22 dan BR-03/08/12/13;
NFR-MNT/OTH → BG-06 dan Bab 5.3).

**Aturan bisnis kunci (BR-01 s.d. BR-13).** Akses publik tanpa login; hanya
admin berakun; CMS wajib login; testimoni/FAQ baru tayang setelah disetujui;
konten ditolak tidak tampil; admin bisa sembunyikan/tampilkan tanpa hapus;
satu IP satu dukungan per testimoni (hash); harga berupa rentang; produk wajib
satu kategori; tidak ada pembayaran/transaksi (manual WhatsApp); konfirmasi
sebelum hapus; batas foto 5 MiB, 6000×6000, JPEG/PNG/WebP.

**Apportioning.** Tanggung jawab utama: SPA Vue untuk tampilan/validasi awal/
navigasi; API Laravel untuk validasi akhir, otorisasi, aturan bisnis, moderasi,
pemrosesan foto, rate limit; PostgreSQL untuk integritas, constraint, indeks,
relasi; volume foto untuk file. Fitur ditunda: klien non-web, peran admin
bertingkat, pencadangan otomatis dari aplikasi, cache/antrean/pencarian
eksternal. Di luar scope: multi-bahasa dan pembayaran online.

**Acceptance criteria (AC-01 s.d. AC-09).** Semua Must Have lulus tanpa cacat
kritis/mayor; semua skenario Positive lulus dan Negative/Alternative berperilaku
sesuai harapan; Should Have lulus atau ditunda secara tertulis oleh pemilik;
semua respons API sesuai OpenAPI; moderasi terbukti memisahkan konten pending/
rejected/disembunyikan dari publik; website dan CMS berfungsi di smartphone dan
desktop; image container dan berkas statis bisa dijalankan serta user manual
diserahkan; target "usulan" disepakati pemilik; TC-NFR-01 s.d. TC-NFR-10 lulus.

## 7. Refleksi: apa yang berubah dan kendalanya

Dari **Revision History**, dokumen berkembang dari v0.1 (26 September 2026)
sampai v1.0 (12 Desember 2026):

- **v0.1** — kerangka Bab 1–2, analisis proses bisnis As-Is/To-Be, use case
  diagram awal.
- **v0.2** — rincian FR-01 s.d. FR-22, apportioning, aturan validasi, acceptance
  criteria.
- **v0.3** — pemeriksaan bagian yang belum selesai, penanda revisi, perbaikan
  format, cek konsistensi antarbab.
- **v0.4** — arsitektur backend, software interfaces, kontrak REST API (Bab 5.3),
  skema basis data dan ERD (Bab 6.5).
- **v0.5** — pembaruan seluruh mockup/screenshot UI publik dan admin.
- **v0.6** — penyesuaian acceptance criteria dan skenario use case (Appendix B).
- **v0.7** — operasional environment, NFR, traceability matrix.
- **v0.8** — penyelarasan skema dan kamus data (`testimonies`, `faqs`,
  `personal_access_tokens`) serta activity/sequence diagram kelola FAQ manual.
- **v0.9** — perbaikan typo, penomoran gambar/tabel, daftar lampiran.
- **v1.0** — konsolidasi dan pemeriksaan konsistensi; penutupan temuan review
  backend: kontrak endpoint dan status code, observability, deployment dan
  variabel lingkungan, skema/kamus data, skenario pengujian NFR, penyederhanaan
  lampiran.

**Cara menjawab "requirement mana yang berubah dan kenapa".** Sebut perubahan
yang terdokumentasi: penambahan detail FR dan acceptance criteria (v0.2),
masuknya arsitektur backend/kontrak API/ERD (v0.4), NFR dan traceability (v0.7),
penyelarasan data dictionary dan diagram FAQ (v0.8), lalu penutupan temuan
review backend (v1.0). Alasannya: melengkapi bagian yang belum selesai,
menyelaraskan antarbab, dan menutup temuan review agar dokumen konsisten dan
bisa diuji.

**Kendala.** SRS tidak menulis daftar kendala proyek secara eksplisit. Yang
tampak dari revision history (kesimpulan penulis): pekerjaan dilakukan bertahap
dan beberapa bagian baru menyusul (backend, UI, NFR, traceability), sehingga
muncul temuan review dan perbaikan konsistensi di v1.0. Jangan mengklaim
kendala yang tidak ada di dokumen.

**Titik rawan yang mungkin ditanya.** Ada tiga tingkat: konflik prioritas dan
acceptance criteria (paling serius), kelengkapan audit dan verifikasi NFR,
lalu inkonsistensi editorial. Jangan membela dokumen di depan dosen. Akui
celahnya, tunjukkan pasal yang mendukung, lalu jelaskan dampak perubahannya.
Rincian jawaban ada di bagian 8.

## 8. Celah SRS: jawaban jujur dan dampak perubahan

**Cara memakai bagian ini.** Jawab dengan pola: (1) akui celah, (2) sebut pasal
atau ID yang menunjukkan celah, (3) jelaskan requirement lain yang ikut
berubah, (4) sebut follow-up konkret. Hindari kalimat defensif seperti “tidak
apa-apa” atau “sudah cukup”.

### 8.1 Prioritas FR testimoni dan dashboard

**Tingkat: tinggi.**

**Jawaban jujur.** FR-01.1 berstatus Must Have dan memuat bagian testimoni,
tetapi FR-05, FR-06, FR-16, dan FR-17 hanya Should Have. Padahal BG-04 dan
AC-05 mensyaratkan moderasi testimoni. Secara UI, FR-01 masih bisa menampilkan
empty state, tetapi secara tujuan bisnis dan acceptance, rantainya tidak utuh.
FR-11 juga mewajibkan redirect ke Dashboard, sementara FR-12 hanya Should Have.

**Kalau diubah.**

- Jika FR-05/06/16/17 dinaikkan ke Must Have: prioritas di Bab 3 berubah;
  UC-05/06/16/17 tetap ada; activity G39/G40/G50/G51 dan sequence
  G61/G62/G72 tetap dipakai; test case TC-05.x, TC-06.x, TC-16.x, dan TC-17.x
  menjadi wajib; AC-01 mencakup semuanya; AC-03 tidak lagi boleh menunda; dan
  AC-05 menjadi konsisten. Tidak ada perubahan skema data.
- Jika FR-12 dinaikkan ke Must Have: FR-11.1 dan FR-12.1 selaras; A-02, UC-12,
  G46/G68, dan TC-12.1 menjadi wajib.
- Jika FR-12 tetap Should Have: FR-11.1 harus diubah dari “Dashboard” menjadi
  “halaman admin” atau “dashboard minimal”; dampaknya ke UI A-02, alur login,
  dan TC-11.1.

**Follow-up.** Putuskan lebih dulu: naikkan fitur testimoni ke Must Have, lalu
pilih salah satu untuk dashboard. Setelah itu perbarui tabel prioritas, matriks
traceability Appendix C, dan acceptance criteria. Ini harus selesai sebelum
memperbaiki celah lain karena menentukan apakah fitur moderasi wajib diuji.

### 8.2 Audit trail belum mencakup moderasi

**Tingkat: tinggi.**

**Jawaban jujur.** STD-07 hanya mewajibkan log untuk login, logout, ubah
kontak, dan hapus permanen. Keputusan menyetujui, menolak, menyembunyikan, atau
menampilkan testimoni/FAQ tidak masuk daftar. FAQ punya `answered_by` dan
`answered_at`, tetapi testimoni tidak punya `approved_by` atau `approved_at`.
Dokumen belum bisa menjawab siapa memutuskan apa dan kapan. Retensi serta akses
log juga belum diatur.

**Kalau diubah.**

- Opsi A: tambah `approved_by`, `approved_at`, dan bila perlu `rejected_by`,
  `rejected_at` pada `testimonies`. Berubah: ERD G29, kamus data Bab 6.5,
  migrasi, respons admin, FR-16/17, TC-17.x, dan traceability.
- Opsi B: tambah tabel `audit_logs`. Berubah: jumlah tabel menjadi 14, ERD,
  kamus data, indeks, migrasi, kebijakan retensi, dan seluruh aksi yang dicatat.
- Jika hanya memakai log server: tidak ada perubahan skema, tetapi tetap perlu
  retensi, akses, dan rotasi log. NFR-OBS-02, STD-07, dan TC-NFR-10 diperluas.
- LEG-02 ikut terpengaruh karena log dan backup menyimpan data pribadi.

**Follow-up.** Pilih audit log terpusat karena moderasi, edit produk, dan ubah
kontak perlu jejak yang sama. Dampaknya: satu tabel baru, migrasi, update ERD
dan kamus data, lalu test case yang memeriksa aktor dan waktu keputusan.

### 8.3 Traceability NFR belum nyambung

**Tingkat: tinggi.**

**Jawaban jujur.** NFR-REL-01 adalah availability 99% per bulan, tetapi
dipetakan ke TC-NFR-01 yang isinya uji beban 50 pengguna selama 5 menit. Uji
itu tidak membuktikan availability 30 hari. Banyak NFR USB, MNT, dan PRT tidak
punya test case; AC-09 hanya mencakup TC-NFR-01 sampai TC-NFR-10. Beberapa NFR
juga masih kualitatif.

**Kalau diubah.**

- NFR-REL-01: petakan ke TC-NFR baru, misalnya “analisis log 30 hari” atau
  “monitoring availability”. Berubah: Appendix C, AC-09, test plan,
  NFR-OBS-03/04, OPS-09, dan requirement retensi log.
- NFR-USB, MNT, PRT: tambahkan checklist inspeksi atau test case. Berubah:
  Appendix C, AC-09, dan bukti verifikasi.
- NFR kualitatif: NFR-PER-03 perlu ukuran (mis. tidak ada full page reload dan
  batas waktu respons); NFR-USB-05 perlu ukuran (mis. 90% admin menyelesaikan
  tugas < 2 menit tanpa bantuan); NFR-REL-04 perlu definisi konsistensi;
  NFR-PRT-01 perlu versi browser minimum. Berubah: teks NFR, metode verifikasi,
  test case, dan acceptance.

**Follow-up.** Terapkan aturan satu NFR, satu artefak verifikasi. Setelah itu,
perbarui AC-09 agar mencakup seluruh NFR Must Have, bukan hanya TC-NFR-01
sampai TC-NFR-10.

### 8.4 Siklus akun admin

**Tingkat: sedang-tinggi.**

**Jawaban jujur.** CMS memang tidak menyediakan ubah/reset password; itu
keputusan scope. Yang kurang adalah prosedur operasional penggantinya. “Ingat
saya” disebut di FR-11.1 tetapi perilakunya tidak didefinisikan. Masa berlaku
token tidak diberi angka pasti, dan tempat penyimpanan token di klien tidak
disebut.

**Kalau diubah.**

- Jika reset password tetap di luar CMS: tambahkan prosedur operasional di
  SIT-04/OPS (reset lewat CLI atau database oleh pemegang server). Tidak perlu
  FR/UC baru, tetapi dokumentasi, audit, dan test operasional berubah.
- Jika reset password masuk CMS: perlu FR baru setelah FR-22, UC baru, UI A-10,
  activity/sequence baru, endpoint API, dan test case. Jika memakai email,
  muncul dependensi layanan email baru. Berubah: scope, Bab 5.3, Bab 7,
  traceability, dan acceptance.
- “Ingat saya”: harus dijelaskan, misalnya token biasa 8 jam dan “Ingat saya”
  30 hari. Berubah: FR-11, NFR-SEC-02, `personal_access_tokens.expires_at`,
  TC-11.1, dan UI A-01.
- Kebijakan password/MFA: jika ditambahkan, perlu NFR-SEC baru, test, dan
  kemungkinan perubahan UI login.

**Follow-up.** Pilih reset lewat CLI dulu agar scope tidak melebar, tetapi
prosedurnya harus ditulis. Setelah itu definisikan TTL token, perilaku “Ingat
saya”, dan tempat penyimpanan token.

### 8.5 Backup, availability, dan rotasi kunci

**Tingkat: sedang-tinggi.**

**Jawaban jujur.** NFR-REL-01 hanya Should Have dan menargetkan 99%, tetapi
tidak ada definisi pengukuran, jendela pemeliharaan, frekuensi backup, RPO,
atau alerting. MEM-02 hanya menetapkan satu instance API dan satu basis data.
Aplikasi tidak bisa menjamin 99% sendirian. OPS-06 juga menyebut kunci hash
dicadangkan terpisah, tetapi tidak ada prosedur rotasi.

**Kalau diubah.**

- Jika target 99% dipertahankan: perlu monitoring dan alerting (NFR-OBS-03/04,
  OPS-09), RPO dan frekuensi backup (OPS-03/04, TC-NFR-08), serta redundansi
  atau HA (MEM-02, arsitektur, D-04, C-07). Berubah: NFR, OPS, test case, dan
  kemungkinan biaya infrastruktur.
- Jika target diturunkan: NFR-REL-01 diubah menjadi target operasional pemilik,
  bukan software acceptance. AC-03 dan traceability diperbarui.
- Rotasi kunci hash: jika ingin aman, tambahkan `key_version` pada
  `testimony_upvotes`. Berubah: ERD, kamus data, primary key/dedup logic,
  migrasi, dan test dukungan. Jika tidak, akui bahwa rotasi kunci membuat
  dukungan lama tidak dikenali.

**Follow-up.** Pisahkan tanggung jawab: aplikasi menjamin health check, log, dan
restore; pemilik menjamin infrastruktur. Kalau 99% tetap dipakai, RPO,
frekuensi backup, dan alerting harus masuk requirement.

### 8.6 Privasi dan retensi

**Tingkat: sedang.**

**Jawaban jujur.** Minimisasi data sudah ada: nama opsional, tanpa akun client,
dan IP di-hash. Tetapi LEG-02 hanya menjelaskan penghapusan nama/testimoni/
pertanyaan. Penghapusan hash IP dan log tidak diatur, retensi log tidak
ditetapkan, dan belum ada kewajiban pemberitahuan privasi.

**Kalau diubah.**

- Penghapusan hash IP: tambahkan aksi admin atau aturan cascade saat testimoni
  dihapus. Berubah: FR-05/16, LEG-02, `testimony_upvotes`, API admin, dan test
  case.
- Retensi log: berubah NFR-OBS-02, OPS, backup, dan kebijakan akses.
- Pemberitahuan privasi: tambahkan ke footer atau formulir testimoni. Berubah:
  FR-06/10/20, `site_contents` atau konten statis, UI, dan test.
- Jika memakai consent checkbox: perlu kolom consent, migrasi, UI, dan test.

**Follow-up.** Buat data map: data apa, disimpan di mana, berapa lama, dan
bagaimana menghapusnya. Setelah itu perluas LEG-02 agar mencakup hash IP dan
log.

### 8.7 Use case turunan tanpa ID

**Tingkat: sedang.**

**Jawaban jujur.** Relasi include/extend di Appendix B.3 menyebut Cari Produk,
Filter Produk, Melihat Carousel Foto, Mendukung Testimoni, Menambahkan Tag
Produk, dan Kelola Foto Produk, tetapi tidak ada UC-ID dan definisi skenario
untuk semuanya. Use case diagram dan tabel spesifikasi tidak sepenuhnya
sinkron.

**Kalau diubah.**

- Opsi A: tambahkan UC baru untuk sub-flow tersebut. Berubah: use case diagram
  G31–G33, Appendix B.3, traceability, dan mungkin test case. Tidak perlu
  mengubah kode.
- Opsi B: nyatakan sebagai langkah di dalam skenario UC induk. Berubah: label
  diagram dan tabel B.3. Lebih sederhana, tetapi harus konsisten.

**Follow-up.** Pilih sub-use case dengan ID atau langkah internal. Setelah itu,
perbarui diagram, tabel, dan traceability agar tidak ada rujukan menggantung.

### 8.8 Inkonsistensi dokumen

**Tingkat: rendah, tetapi mudah ditunjukkan.**

**Jawaban jujur.** Ada beberapa kesalahan editorial: rujukan “Gambar 28” untuk
ERD padahal ERD adalah Gambar 29; Gambar 3 disebut Context Diagram padahal DFD
Level 1; Bab 1.6 menulis “tujuh bab” tetapi memuat 1–7 plus Appendices; BR-07
mencampur status dan `is_published`; dan FR Should Have memakai kata “harus”
padahal konvensi Bab 1.5 menetapkan “sebaiknya”.

**Kalau diubah.**

- Rujukan gambar, label DFD, dan TOC: tidak mengubah kode, hanya dokumen.
- BR-07: selaraskan dengan aturan data `status = approved` dan
  `is_published = true`. Berdampak ke FR-05/06/16/17/18/19 dan test case
  moderasi.
- Kata “harus” pada FR Should Have: jika diubah menjadi “sebaiknya”, kekuatan
  requirement turun; jika prioritas dinaikkan ke Must Have, kata “harus” tetap.
  Berdampak ke FR-05, FR-06, FR-12, FR-16, FR-17, dan AC-03.

**Follow-up.** Lakukan satu putaran consistency check: rujukan gambar, label
diagram, daftar isi, kata shall/should, dan aturan status. Lalu naikkan versi
dokumen.

### 8.9 Celah tambahan

- **“Ingat saya” tidak punya perilaku.** FR-11.1 menyebut checkbox, tetapi tidak
  ada definisi token yang lebih panjang. Jika diubah: FR-11, NFR-SEC-02,
  `expires_at`, UI A-01, TC-11.1.
- **Antrean pending tidak punya notifikasi atau batas usia.** MEM-04 membatasi
  200 entri, tetapi tidak ada kewajiban memberi tahu admin atau kedaluwarsa.
  Jika diubah: FR-06/08/16/17/18/19, MEM-04, dan test case antrean. Jika tidak,
  nyatakan sebagai asumsi operasional A-03 bahwa admin memoderasi berkala.
- **Batas panjang konten hanya di validasi aplikasi.** Testimoni 5–100 karakter
  dan jawaban FAQ maksimal 300 karakter tidak punya check constraint di
  database. Jika diubah: migrasi, kamus data, dan test validasi. Alternatif:
  nyatakan validasi aplikasi sebagai satu-satunya kontrol.
- **`site_contents` terlalu longgar.** `value` boleh null dan tidak ada daftar
  key wajib. Jika diubah: constraint, FR-09/10/20, dan test kontak/footer.
- **`published_at` belum jelas saat hide/re-publish.** Jika diubah: definisi,
  API, dan test.

### 8.10 Urutan perbaikan yang paling aman

1. Putuskan prioritas testimoni dan dashboard, lalu perbarui FR, AC, dan
   traceability.
2. Tentukan audit: kolom di `testimonies` atau tabel `audit_logs`.
3. Perbaiki verifikasi NFR dan AC-09.
4. Tentukan apakah reset password masuk CMS atau tetap prosedur CLI.
5. Tentukan target availability, RPO, backup, dan rotasi kunci.
6. Lengkapi kebijakan privasi dan retensi.
7. Rapikan use case turunan.
8. Terakhir, consistency check dokumen.

### 8.11 Jawaban singkat jika hanya dapat satu pertanyaan

> “Yang paling serius ada tiga. Pertama, konflik prioritas FR-05/06/16/17
> dengan FR-01 dan AC-05. Kedua, audit trail yang belum mencakup keputusan
> moderasi. Ketiga, traceability NFR yang belum semua punya uji yang nyambung,
> terutama NFR-REL-01. Sisanya soal kelengkapan use case, siklus akun admin,
> dan konsistensi dokumen. Kalau harus memilih satu, saya benahi prioritas dan
> acceptance criteria lebih dulu karena itu menentukan fitur mana yang wajib
> diuji.”

## 9. Pertanyaan yang siap-siap ditanya

**1) Kenapa pilih diagram itu untuk fitur itu?**
Use case untuk siapa melakukan apa (tujuan aktor, tanpa alur if/else). Activity
diagram untuk alur kerja dan keputusan per fitur (mis. admin menyetujui atau
menolak testimoni). Sequence diagram untuk interaksi objek/komponen dalam urutan
waktu, mis. Vue → API Laravel → PostgreSQL pada FR-06. DFD untuk aliran data
antar entitas eksternal, proses, dan penyimpanan (level 0 dan 1). ERD untuk
struktur data dan relasi. Pilih diagram sesuai pertanyaan yang dijawab, bukan
karena lengkap-lengkapan.

**2) Beda FR dan NFR + contoh di sistemmu.**
FR = apa yang dilakukan sistem. Contoh: FR-06.1 sistem menyimpan testimoni valid
dengan status pending dan menolak isi < 5 karakter. NFR = seberapa baik sistem
melakukannya. Contoh: NFR-PER-02 respons API baca publik ≤ 1 detik pada 95%
permintaan dengan 50 pengguna bersamaan; NFR-SEC-04 koneksi memakai HTTPS/TLS
minimal 1.2.

**3) Bagaimana memastikan requirement bisa diuji?**
Setiap kebutuhan punya ID unik dan pernyataan "harus" yang spesifik, lalu
dipetakan ke test case di Bab 7.1 (Positive/Negative/Alternative) dan metode
verifikasi NFR. Contoh: FR-06 diuji TC-06.1-1..3 (valid, kosong/kurang dari 5
karakter, antrean penuh); NFR-SEC-06 diuji TC-NFR-05 (permintaan ke-6 login
dijawab 429 + Retry-After). Acceptance criteria AC-01..AC-09 menjadi batas
lulus.

**4) Kalau requirement berubah di tengah jalan?**
Catat di Revision History dengan versi, tanggal, alasan, dan status; lakukan
analisis dampak ke FR, use case, activity/sequence, antarmuka, entitas data,
test case, dan matriks traceability (Appendix C); perbarui dokumen dan
verifikasi ulang. Contoh nyata: perubahan v1.0 menutup temuan review backend dan
menyelaraskan endpoint, status code, observabilitas, deployment, serta kamus
data.

**5) Siapa aktor dan apa saja batas sistem?**
Client/Pengunjung dan Admin; sistem eksternal WhatsApp, peta, Instagram hanya
tautan keluar. Tidak ada login client, tidak ada pembayaran/checkout, tidak ada
multi-bahasa.

**6) Kenapa tidak ada login client dan pembayaran?**
Karena scope dan aturan bisnis: BR-01 akses publik tanpa registrasi, BR-02 hanya
admin berakun, BR-11 pemesanan manual via WhatsApp, C-08/C-09. Tujuannya
menjaga sistem tetap katalog dan CMS, bukan toko online.

**7) Bagaimana moderasi konten bekerja?**
Testimoni/FAQ dari pengunjung disimpan `pending`. Admin menyetujui/menolak;
yang disetujui dan `is_published = true` baru muncul di respons publik.
NFR-SEC-09 melarang konten pending/rejected/disembunyikan muncul di API publik.
Testimoni/FAQ yang ditolak masuk tab Ditolak dan bisa dipulihkan.

**8) Bagaimana keamanan sistem?**
Password Argon2id/bcrypt cost ≥ 12, token Bearer dicabut saat logout, validasi
input di backend, HTTPS/TLS ≥ 1.2, CORS terbatas, rate limit per endpoint, hash
IP untuk dukungan, validasi MIME/magic bytes dan sanitasi foto, pemisahan data
publik/admin, konfirmasi aksi hapus, mitigasi XSS + CSP, log tanpa data sensitif.

**9) Kenapa arsitektur decoupled dan OpenAPI?**
Agar frontend dan backend bisa dikembangkan, diuji, dan diganti terpisah
(NFR-MNT-01), serta API bisa dipakai klien lain di masa depan (BG-06,
NFR-OTH-02). Kontrak OpenAPI 3.1.2 disusun sebelum implementasi dan dipakai
untuk menguji respons (NFR-MNT-02/03).

**10) Jelaskan aliran data katalog.**
Pengunjung membuka katalog → SPA memanggil API baca publik → Laravel mengambil
`products` (yang `is_published`) beserta `categories` dan `product_photos` dari
PostgreSQL → API mengembalikan JSON (data + links + meta) → SPA menampilkan
kartu produk, filter, dan pagination. Detail produk menambah `packagings` via
`packaging_product`. Tidak ada data bisnis yang disimpan frontend.

**11) Bagaimana model datanya dan kenapa begitu?**
Produk pusat katalog; kategori 1–N produk; produk 1–N foto; produk N–M packaging
lewat tabel perantara; portofolio 1–N foto; testimoni 1–N upvote dengan primary
key gabungan `(testimony_id, ip_hash)`; FAQ menyimpan `answered_by` ke `users`.
Foto di volume, bukan di DB; DB menyimpan path relatif agar mudah dipindah.
Referential action disesuaikan: CASCADE untuk foto/upvote/token, RESTRICT untuk
kategori/packaging yang masih dipakai, SET NULL untuk tag produk dan penjawab
FAQ.

**12) Apa yang sudah/belum tercakup?**
Sudah: 22 FR, 8 kelompok NFR, antarmuka, data, aturan bisnis, verifikasi,
acceptance criteria, use case, activity/sequence, ERD/DFD, traceability.
Ditunda: klien non-web, admin bertingkat, backup otomatis, cache/antrean/
pencarian eksternal. Di luar scope: multi-bahasa, pembayaran/checkout.

**13) Kalau harus menunjukkan satu fitur, pilih apa?**
Testimoni + moderasi (FR-05/06/16/17) paling kaya alur: pengunjung mengirim →
pending → admin menyetujui/menolak → publik hanya melihat yang approved +
published; ada validasi, rate limit, hash IP, activity/sequence, dan test case.
Alternatif: katalog/detail produk (FR-02/03) untuk alur baca publik.

## 10. Alur bicara 10–15 menit (kalau diminta menjelaskan)

1. **Menit 0–2 — konteks.** Masalah bisnis, BG-01..BG-06, scope in/out, aktor.
2. **Menit 2–4 — gambaran umum.** Arsitektur decoupled, DFD Level 0/1, aktor dan
   sistem eksternal.
3. **Menit 4–8 — FR inti.** Pilih katalog/detail dan testimoni/moderasi; tunjukkan
   rantai FR → UC → activity/sequence → entitas → test case.
4. **Menit 8–10 — NFR.** Sebut 2–3 NFR terukur (performa, keamanan, observability)
   dan cara verifikasinya.
5. **Menit 10–12 — model data dan traceability.** ERD, aliran data, matriks
   Appendix C, aturan bisnis.
6. **Menit 12–15 — refleksi.** Perubahan versi, temuan review backend, batas
   rilis, dan hal yang belum tercakup.

## 11. Kartu hafalan angka dan istilah

- 22 FR, 6 BG, 13 BR, 9 proses DFD Level 1, 13 tabel (12 domain + token), 22 UC.
- 8 kelompok NFR: PER, SEC, REL, USB, MNT, PRT, OTH, OBS.
- Standar: ISO/IEC/IEEE 29148:2018 (menggantikan IEEE 830-1998); OpenAPI 3.1.2.
- Stack: Vue 3 + Vite + Vue Router 4; Laravel 13 + PHP 8.5; PostgreSQL 18;
  Docker/Podman; Node.js 24.
- Kunci angka: LCP ≤ 3,0 s; API baca p95 ≤ 1 s pada 50 pengguna; availability
  ≥ 99%/bulan; password cost ≥ 12; TLS ≥ 1.2; login 5/menit; pengajuan 5/10
  menit; dukungan 30/menit; admin 120/menit; foto ≤ 5 MiB, 6000×6000,
  JPEG/PNG/WebP; antrean pending 200; pagination default 15/maks 50; testimoni
  5–100 karakter; jawaban FAQ maks. 300 karakter; unggah foto ≤ 15 s pada 2 vCPU.
- Status konten: `pending` / `approved` / `rejected`, ditambah `is_published`.
- Metode verifikasi: Test, Demonstration, Inspection, Analysis.
- Prioritas: MoSCoW (Must/Should/Could/Won't); di SRS hanya Must dan Should.
- Istilah: SPA, CMS, REST, OpenAPI, DFD, ERD, BR, BG, FR, NFR, AC, TC, RBAC
  (satu peran admin), IDOR (relevan untuk keamanan API), hash IP.

## 12. SRS vs implementasi (project-hub, api, web)

**Cara membaca bagian ini.** Ada dua SRS yang berbeda. PDF v1.0 bertanggal
12 Desember 2026 memakai FR-01 s.d. FR-22. SRS kanonik di project-hub
(`SRS/iso`, versi 0.6.0, 22 November 2026) memakai FR-001 dan NFR-001 s.d.
NFR-040. Implementasi API 1.0.0 dan web 1.0.0 mengikuti SRS kanonik 0.6.0 dan
kontrak OpenAPI 1.0.0, bukan PDF. Jadi jangan menilai kode hanya dengan PDF;
banyak perbedaan adalah beda versi dokumen, bukan bug implementasi.

Pemeriksaan ini membaca kode, kontrak, ERD, ADR, dan status repo. Saya tidak
menjalankan tes API atau build web. Klaim lulus tes di bawah adalah catatan
dokumen status, bukan hasil eksekusi saya.

### 12.1 Dua SRS dan baseline implementasi

| Sumber | Isi | Status |
| --- | --- | --- |
| PDF `17_556158_567748_556857_557554.pdf` | SRS v1.0, 172 halaman, FR-01..FR-22, NFR-PER/SEC/REL/USB/MNT/PRT/OTH/OBS | Dokumen UAS; tidak sepenuhnya sinkron dengan kode |
| `project-hub/SRS/iso` | SRS kanonik 0.6.0, FR-001.., NFR-001..NFR-040 | Draft; belum ada approval PM/PO |
| `project-hub/docs/contracts/openapi.yaml` | OpenAPI 1.0.0-rc.1, 51 operasi | Kontrak rilis; dibekukan |
| `project-hub/ERD/erd.dbml` | ERD v0.3 | Baseline pra-1.0 |
| `project-hub/DFD/dfd-*.mermaid` | DFD level 0/1 v0.3 | Baseline pra-1.0 |
| `code/api` | Laravel 13, PHP 8.5, PostgreSQL 18, Sanctum | Rilis API 1.0.0, commit `b55c57b` |
| `code/web` | Vue 3, Vite, Vue Router 4 | Rilis web 1.0.0, commit `f02034e` |

Status repo mencatat 164 tes dan 1.634 asersi API lulus di PostgreSQL 18, serta
build web lulus. Itu bukti yang tercatat, bukan verifikasi ulang.

### 12.2 Perbedaan PDF SRS vs implementasi

| Topik | PDF SRS | Implementasi | Dampak |
| --- | --- | --- | --- |
| Status moderasi | `pending` / `approved` / `rejected` + `is_published` | `pending` / `published` / `rejected` / `withdrawn`; tanpa `is_published` pada FAQ/testimoni | ERD, BR-07, NFR-SEC-09, FR-16..19, tab admin, tes |
| Testimoni | Nama opsional (NULL → “Anonim”), isi 5–100 karakter | `author_name` wajib 1–100, `author_context` opsional 150, isi 1–1000 | Validasi API, data, UI, tes |
| FAQ | Pertanyaan 5–100, jawaban maks. 300 | Pertanyaan 1–500, jawaban 2000; web membatasi jawaban 300 | Validasi API vs UI vs PDF |
| Produk | Kategori wajib, `price_min` wajib, `price_max` opsional, “Mulai Rp” | Kategori dan harga boleh kosong saat draft; `price_min`/`price_max` harus berpasangan; tayang wajib kategori + harga; web memakai “Hubungi kami” | FR-03, BR-09, ERD, UI, tes |
| Login dan password | Tidak ada ubah/reset password; TTL token tidak disebut | `PUT /admin/me/password`, CLI `admin:password`, token 7 hari; web belum punya layar ganti password | FR-11/21, NFR-SEC-02, UI A-01, tes |
| Rate limit | Pengajuan 5/10 menit, login 5/menit, upvote 30/menit, admin 120/menit | Pengajuan 3/menit + 10/jam, login 5/menit + 20/jam, upvote 30/menit, admin 120/menit | NFR-SEC-06, tes, dokumentasi |
| Antrean penuh | HTTP 503 + pesan Indonesia | HTTP 429 + pesan Inggris | FR-06/08, tes, pengalaman pengguna |
| Health check | `GET /api/v1/health` memeriksa DB dan akses tulis volume foto | `/up` proses, `/ready` hanya DB; tidak ada `/api/v1/health` | NFR-OBS-01, deployment, tes |
| Routing web | Hash routing | `createWebHistory` + SPA fallback | C-01, deployment, tautan |
| Produk featured | Tidak ada `products.is_featured` | Ada migrasi, API `?featured=true`, bagian Produk Pilihan | Scope, ERD, UI, tes |
| Duplikat upvote | Ditolak 409 | `insertOrIgnore`, balas 200 dengan jumlah tetap | FR-05, BR-08, tes |
| Tabel | 13 tabel | 13 tabel domain + token, plus `sessions`, `password_reset_tokens`, `cache`, `jobs` dari framework | ERD vs database aktual |

**Catatan penting.** PDF sendiri tidak konsisten di beberapa tempat:

- Tabel endpoint login menulis 200, 422, 429; tabel status menulis 401 untuk
  kredensial salah. Kode memakai 422.
- Tabel endpoint upvote menulis 200; tabel status menulis 409 untuk dukungan
  ganda. Kode memakai 200.
- FR-12 meminta dashboard berisi produk, kategori, portofolio, dan packaging;
  tabel API menulis dashboard berisi produk, portofolio, FAQ, dan testimoni.
  Kode API mengikuti tabel API; web menghitung kategori/packaging dari daftar.
- NFR/FR menulis antrean penuh 503; tabel API menulis 429. Kode memakai 429.

Jadi sebagian “mismatch” adalah kontradiksi internal PDF, bukan kode yang
menyimpang dari satu pernyataan tunggal.

### 12.3 Yang sudah selaras

- Stack: Vue 3 + Vite + Vue Router 4; Laravel 13 + PHP 8.5; PostgreSQL 18;
  Sanctum Bearer; REST JSON; OpenAPI 3.1.2.
- Struktur respons: data tunggal `data`, daftar `data/links/meta`, error
  `message/errors`.
- Pagination API: default 15, maksimum 50.
- Foto: JPG/JPEG/PNG/WebP, maksimum 5 MiB, sisi terpanjang 6000 px, EXIF
  dibuang, orientasi diluruskan, path disimpan di DB, berkas di volume.
- Rate limit upvote 30/menit dan admin 120/menit.
- Status kanonik `pending/published/rejected/withdrawn` dan aturan transisi di
  `app/Support/Moderation.php` sesuai ADR-0003.
- Token admin 7 hari dan ganti password mencabut token lain; sesuai SRS kanonik
  0.6.0, bukan PDF.
- Health `/ready` memeriksa DB; sesuai SRS kanonik NFR-016, tetapi tidak sesuai
  PDF NFR-OBS-01 yang juga meminta cek volume foto.
- API memakai OpenAPI dan tes Gesso memeriksa respons terhadap skema.
- Web memakai `VITE_API_BASE_URL`, token di `localStorage`/`sessionStorage`,
  dan menerjemahkan error API ke pesan Indonesia.

### 12.4 Gap yang masih terbuka

**Web memuat semua halaman di awal.** `src/stores/store.js` memakai `fetchAll`
untuk kategori, produk, produk featured, portofolio, FAQ, testimoni, dan konten
situs. `CatalogSection.vue` dan `SearchView.vue` lalu memfilter/memenggal di
klien. API sebenarnya mendukung `page`, `per_page`, `search`, `category`, dan
`featured`. Dampaknya: NFR pagination dan LCP berisiko, terutama jika data
bertambah. Untuk 20 produk ini masih nyaman, tetapi bukan arsitektur yang
dispesifikasikan.

**Batas unggah web lebih kecil.** `src/config/site.js` menetapkan 2 MB per
berkas, sedangkan API dan PDF menerima 5 MiB. Web juga mengecilkan gambar ke
1200 px sebelum unggah. Artinya pengguna tidak bisa memanfaatkan batas 5 MiB
lewat UI, meskipun API menerimanya.

**Ganti password belum ada di web.** API punya `PUT /admin/me/password` dan
SRS kanonik FR-029 mewajibkannya, tetapi router web tidak punya layar ganti
password. Ini gap implementasi web terhadap SRS kanonik.

**Fitur admin di API belum semuanya ada di web.** API punya input testimoni
manual, ubah isi testimoni, dan urutan FAQ; layar web belum menyediakannya.
Web juga belum menampilkan hitungan FAQ/testimoni per status di dashboard,
meskipun API mengembalikannya.

**Pencarian web lebih luas dari kontrak.** `SearchView.vue` mencocokkan nama
produk, nama kategori, dan deskripsi; kontrak API hanya menyebut judul dan
deskripsi. Ini fitur tambahan yang belum tercatat di kontrak.

**Pesan API berbahasa Inggris.** Controller mengembalikan pesan seperti “Your
testimony was received…”, sedangkan NFR kanonik meminta pesan validasi yang
dipahami pengguna dan web menerjemahkan sebagian error. Ini bukan blocker,
tetapi tidak konsisten dengan NFR.

**Health check belum memeriksa volume foto.** `/ready` hanya `select 1` ke DB.
PDF meminta DB dan akses tulis volume foto. SRS kanonik hanya meminta
kesiapan DB, jadi ini gap terhadap PDF, bukan terhadap SRS kanonik.

**Gap operasional yang masih terbuka di project-hub.** `docs/open-questions.md`
mencatat antara lain: origin CORS tambahan (Q-04), RPO/RTO backup belum
ditetapkan, `sessions` dan `password_reset_tokens` dibuat tetapi tidak dipakai,
belum ada perintah penghapusan akun admin, penyimpanan S3 butuh adaptor, dan
beberapa batas panjang/harga hanya dijaga aplikasi, bukan constraint DB.

**Gap dokumen yang tetap ada.** PDF memakai hash routing, sedangkan web memakai
history mode. PDF tidak punya `products.is_featured`, sedangkan kode punya.
PDF memakai `approved` + `is_published`, sedangkan kode memakai `published` dan
`withdrawn`. PDF membatasi testimoni 100 karakter, sedangkan API menerima 1000.
Semua ini harus disebut sebagai beda versi dokumen, bukan sekadar “kode salah”.

### 12.5 Cara menjawab jika ditanya “SRS dan implementasi kalian cocok?”

Jawab jujur:

> “Ada dua SRS. PDF v1.0 yang dipakai untuk UAS dan SRS kanonik 0.6.0 di
> project-hub. Kode mengikuti SRS kanonik dan OpenAPI 1.0.0, jadi beberapa
> perbedaan dengan PDF adalah beda versi. Yang benar-benar belum selaras ada
> di web: pagination masih sisi klien, batas unggah 2 MB, dan layar ganti
> password belum ada. API juga belum punya `/api/v1/health` yang memeriksa
> volume foto seperti di PDF; yang ada `/ready` untuk DB.”

Kalau ditanya “jadi mana yang benar?”:

> “Untuk perilaku API, acuannya SRS kanonik 0.6.0, OpenAPI 1.0.0, ERD/DFD v0.3,
> dan ADR. PDF adalah snapshot akademik yang belum disinkronkan. Tapi SRS
> kanonik juga masih draft dan belum approval PM/PO, jadi belum bisa disebut
> final.”

Kalau ditanya “apa yang paling perlu diperbaiki?”:

> “Pertama, samakan PDF dengan SRS kanonik atau sebaliknya. Kedua, pindahkan
> web ke pagination API dan samakan batas unggah. Ketiga, lengkapi layar ganti
> password dan health check volume foto. Sisanya gap operasional yang sudah
> tercatat di open-questions.”

## 13. Sumber di dalam SRS

- Bab 1: tujuan, scope, audience, referensi, definisi, overview.
- Bab 2: perspektif, DFD, antarmuka sistem, fungsi, pengguna, constraint/
  assumption/dependency, environment.
- Bab 3: FR-01 s.d. FR-22 dan apportioning.
- Bab 4: NFR lengkap dengan metode verifikasi.
- Bab 5: antarmuka pengguna (U-01..U-05, A-01..A-09), perangkat keras/lunak/
  komunikasi.
- Bab 6: legal, standar, deployment, i18n, data requirements (ERD, kamus data),
  business rules, user documentation.
- Bab 7: metode verifikasi, skenario uji fungsional dan non-fungsional,
  acceptance criteria.
- Appendix A: glossary; B: use case dan skenario; C: traceability matrix;
  D: context/DFD, activity (G35–G56), sequence (G57–G82), ERD (G29).
