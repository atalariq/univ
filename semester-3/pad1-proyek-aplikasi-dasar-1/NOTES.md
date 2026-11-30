# PAD1: Traceback Proyek Katalog Souvenir

Dokumen ini merekonstruksi perjalanan proyek PAD1 dari weekly report, riwayat commit, artefak di repo, dan catatan koordinasi tim. Tujuannya bukan menilai siapa benar atau salah, tetapi menyediakan jejak yang bisa dipakai untuk PAD2 dan untuk belajar cara kerja PM.

Dokumen pendamping:

- `PM-PLAYBOOK.md`: playbook praktis untuk peran PM di PAD2.
- `NOTES.local.md`: detail sensitif yang tidak masuk repo publik.
- `summary.typ`: retrospektif proyek versi ringkas.

## 1. Ringkasan proyek

**Produk:** sistem katalog dan pemesanan internal untuk Citra Productions.

**Ruang lingkup:** katalog produk, portofolio, testimoni, FAQ, konten situs, dan admin CMS. Checkout, pembayaran, keranjang, akun customer, dan inventori dinyatakan di luar scope.

**Tim:** empat peran, yaitu PM, BE, FE, dan UI/UX. Nama anggota tidak dicantumkan di dokumen publik.

**Repositori:**

- `project-hub`: dokumen proyek, SRS, DFD, ERD, ADR, status.
- `api`: backend Laravel.
- `web`: frontend web.
- `mobile`: aplikasi mobile.
- `alt`: eksperimen klien alternatif, tanpa remote.

## 2. Peran dan kontribusi

Di PAD1 saya memegang peran backend. Kontribusi yang bisa dilacak dari repo:

- Menyusun kontrak OpenAPI dan 51 operasi API v1.
- Membangun autentikasi Sanctum, katalog publik, admin CMS, moderasi, unggah foto, dan site contents.
- Menulis test fitur dan unit, termasuk validasi kontrak, race condition, dan aturan privasi.
- Menyiapkan CI, image Docker multi-arch, tag rilis, dan dokumentasi deployment.
- Menindaklanjuti sebagian temuan UAT di sisi API dan web.

Pekerjaan PM sehari-hari di proyek ini dipegang peran lain. Karena itu dokumen
ini membaca proyek dari lensa PM, bukan mengklaim bahwa saya menjalankan peran
PM. Bagian “Lensa PM” memisahkan apa yang terjadi dari apa yang seharusnya
dilakukan PM.

## 3. Cara membaca bukti

Setiap baris mingguan memakai salah satu status:

- **[V] Terverifikasi:** ada commit, artefak, atau dokumen yang bisa diperiksa.
- **[R] Klaim laporan:** hanya disebut di weekly report, belum ditemukan bukti repo.
- **[X] Tidak ada bukti:** tidak ditemukan di repo maupun laporan.
- **[L] Lokal:** ada di mesin dan belum masuk repo.

## 4. Timeline fase

| Fase | Perkiraan waktu | Yang terjadi | Status bukti |
| --- | --- | --- | --- |
| Discovery | 21 Agustus sampai awal September | Kickoff, requirement gathering, interview, MVP, design system | [R] untuk sebagian besar; tidak ada commit Agustus |
| Design dan modeling | September | Business process, IA, use case, activity, DFD, ERD, user flow, low/high-fi | [R] dan [X]; artefak desain tidak ada di repo |
| Build | Oktober sampai November | API, web, mobile, admin CMS, deployment | [V] kuat untuk API; web/mobile sebagian |
| Release dan UAT | 20 sampai 29 November | Rilis API, UAT dengan PO, revisi | [V] API dan web; UAT hanya catatan lokal |
| Closure | Desember | Penyerahan deliverables | [X] belum terjadi saat audit |

**Temuan waktu:** commit pertama di semua repo adalah 17 September 2026. Pekerjaan Agustus sampai pertengahan September hanya bisa dilacak dari weekly report dan dokumen eksternal.

## 5. Traceback per pekan

| Pekan | Tanggal | Klaim weekly report | Bukti repo | Status |
| --- | --- | --- | --- | --- |
| 1 | 20 Agustus | Onboarding dan team forming | Tidak ada commit Agustus | [R] |
| 2 | 25 Agustus | Kickoff dengan PO; requirement gathering | Dokumen interview dan MVP ada, tetapi tidak bertanggal dan tidak di-approve | [R] |
| 3 | 3 September | Participant requirement, user interview, MVP, design system | Dokumen requirement ada; design system tidak ditemukan | [R]/[X] |
| 4 | 8 sampai 9 September | Business process, IA, use case, design system, activity | Tidak ada commit 8 sampai 9 September; IA/activity/design system tidak ditemukan | [R]/[X] |
| 5 | 15 sampai 17 September | Activity, user flow, low/high-fi, ERD, DFD | Commit API pertama 17 September; DFD/ERD baru muncul di project hub 30 Oktober | [R]/[V] |
| 6 | 22 sampai 24 September | User flow, low/high-fi, DFD, cleanup MVP/use case | Tidak ada commit; SRS 0.1.0 bertanggal 26 September hanya metadata | [R]/[L] |
| 7 | 1 Oktober | High-fi, prototype, hero, SRS | Tidak ada commit 1 Oktober; web pertama 22 Oktober | [R] |
| 7 (UTS) | 9 Oktober | Katalog, filter/search, detail, carousel | API 34 commit pada 9 Oktober; web belum ada | [V] untuk API; [R] untuk FE |
| 8 | 23 Oktober | Portfolio, testimoni, FAQ, footer/kontak | Web scaffold 22 Oktober; fitur menyusul 30 sampai 31 Oktober | [R]/[V] |
| 9 | 30 Oktober | Portfolio, testimoni, FAQ, footer/kontak | Web commit 30 sampai 31 Oktober | [V] |
| 10 | 6 November | User manual, admin side, test deployment | Admin code ada; user manual tidak ada; deployment hanya dokumentasi | [V]/[X] |
| 11 | 13 November | Review fitur, slicing | Revisi web 16 November; tidak ada catatan review | [R] |
| 12 | 20 November | Review, perbaikan, SRS, dokumen UAT | SRS 0.5.0/0.6.0; tidak ada dokumen UAT formal | [V]/[X] |
| 13 | 25 sampai 27 November | User manual, cek website, UAT dengan PO | UAT berupa catatan chat lokal; perbaikan web 26 sampai 29 November | [V]/[L] |
| 13 (lanjutan) | 30 November sampai 2 Desember | Revisian dari feedback UAT | Perbaikan masih dalam proses | [L] |
| 14 | Desember | Penyerahan deliverables | Belum ada commit Desember saat audit | [X] |

### Commit penting

| Tanggal | Commit | Arti |
| --- | --- | --- |
| 2026-09-17 | `54c78d7` | Commit pertama, setup proyek API |
| 2026-10-09 | `cc64277` | Kontrak OpenAPI v1 |
| 2026-10-09 | `b514b50` | Skema domain, autentikasi, katalog publik |
| 2026-10-09 | `7a254c6` | Image Docker dan workflow rilis |
| 2026-10-30 | `9fd7a10` | Project hub dan dokumen proyek |
| 2026-11-20 | `53ec497` | Rilis API: fitur, demo katalog, dan test |
| 2026-11-21 | `4477b32` | Penyelarasan versi dan kontrak rilis |
| 2026-11-22 | `a8de085` | SRS 0.6.0 dengan 14 use case |
| 2026-11-29 | `681289c` | Eksperimen API dan koleksi smoke test |

## 6. Artefak

| Artefak | Status | Bukti |
| --- | --- | --- |
| BRD | Ada, draft | `others/BRD.generated.local.md`; tidak ada sign-off PO |
| SRS | Ada, draft 0.6.0 | `SRS/iso/main.typ`; 63 FR, 40 NFR, 14 use case, 17 acceptance criteria |
| MVP | Ada | `others/mvp-product-brief.local.md`; tidak bertanggal/approve |
| DFD | Ada, v0.3 | `DFD/dfd-0.mermaid`, `DFD/dfd-1.mermaid` |
| ERD | Ada, v0.3 | `ERD/erd.dbml`; 12 tabel |
| Use case | Ada di SRS | 14 use case dengan diagram |
| Activity diagram | Tidak ada | Weekly report mengklaim selesai, repo tidak punya |
| IA dan user flow | Tidak ada | Hanya disebut di laporan |
| Low/high-fi, design system, prototype | Tidak ada | Link Figma hanya di draft lokal |
| User manual | Tidak ada | `PANDUAN-BELAJAR.md` bukan user manual |
| UAT | Informal | Catatan chat 27 November; tidak ada plan, pass/fail, atau sign-off |
| API | Kuat | 51 operasi v1, 32 file test, OpenAPI, CI, Docker/GHCR |
| Deployment | Kuat | `DEPLOY.md`, `SETUP.md`, ADR deployment, rollback, backup |
| Release | Perlu perbaikan | Tag, kontrak, dan materi rilis sempat tidak menunjuk versi yang sama |

## 7. Lensa PM

### Yang sudah berjalan

- PM menjaga weekly report, target per pekan, PIC, dan timeline.
- PM mengingatkan revisi, mengatur UAT, dan menghubungkan PO dengan tim.
- Ada pembagian peran yang jelas: PM, BE, FE, UI/UX.
- Ada repo hub, SRS, DFD/ERD, ADR, dan dokumentasi deployment.
- API menjadi bukti delivery paling kuat: kontrak, test, CI, image, deployment.

### Yang bocor

- **Bukti terpisah dari eksekusi:** banyak pekerjaan desain dan PM tidak masuk git, sehingga traceback bergantung pada laporan eksternal.
- **Task tools terpecah:** Aven, Plane, GitHub Projects, dan weekly report tidak punya satu sumber kebenaran.
- **Tidak ada risk register:** risiko muncul sebagai catatan status, bukan daftar dengan owner dan review date.
- **UAT tidak formal:** tidak ada plan, test case, pass/fail, attendance, atau sign-off PO.
- **Version drift:** tag, kontrak API, changelog, dan materi presentasi tidak selalu menunjuk versi yang sama.
- **Review independen lemah:** PR workflow ada, tetapi tidak ada bukti reviewer selain penulis.
- **Pekerjaan terakhir belum masuk repo:** revisi UAT dan perbaikan akhir masih di luar repo utama.
- **Approval PM/PO tidak tercatat:** SRS dan keputusan penting masih berstatus draft atau provisional.

### Pertanyaan untuk PAD2

1. Di mana satu sumber kebenaran untuk task, risiko, dan keputusan?
2. Siapa reviewer independen untuk setiap PR?
3. Apa definisi “Done” untuk dokumen dan fitur?
4. Kapan UAT dilakukan, dan siapa yang menandatangani hasilnya?
5. Bagaimana versi rilis, tag, kontrak, dan changelog diselaraskan?
6. Bagaimana pekerjaan PM/desain bisa masuk repo tanpa memaksa mereka memakai Git?
7. Apa bukti minimum yang harus ada saat status berubah menjadi “Done”?

## 8. Pelajaran untuk PAD2

- Mulai dengan charter, stakeholder map, RACI, dan working agreement.
- Buat risk register dan decision log sejak pekan pertama.
- Gunakan satu task board; jangan pecah ke banyak tool.
- Estimasi dalam man-days dan hitung kapasitas, bukan “kira-kira”.
- UAT harus punya plan, script, hasil, dan sign-off.
- Release harus punya version lock, tag, changelog, dan rollback.
- Setiap status “Done” harus punya bukti yang bisa dibuka orang lain.
- PM perlu menanyakan “apa buktinya?” sebelum menanyakan “kenapa belum selesai?”.

## 9. Sumber

- Weekly report PAD1, 21 Agustus sampai 5 Desember 2026.
- Chat group PAD, digunakan sebagai konteks internal tanpa kutipan atau nama.
- Riwayat commit `citra-productions` dan repo API.
- Artefak BRD, SRS, DFD, ERD, ADR, UAT, dan status di project hub.
