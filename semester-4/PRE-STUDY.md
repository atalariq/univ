# Pre-study semester 4

Peta curi start sebelum semester 4 dimulai. Isinya dugaan berdasarkan nama mata
kuliah, bukan RPS. Kode dan beban SKS di tiap `README.md` juga masih perlu
dicocokkan dengan KRS di SIAKAD.

## Tiga tema besar

Sepuluh mata kuliah semester ini mengerucut ke tiga tema. Satu mata kuliah bisa
menyumbang ke lebih dari satu tema.

### 1. Sistem terdistribusi yang andal dan saling terhubung

Mata kuliah: [Interoperabilitas](interop-interoperabilitas/ROADMAP.md),
[PSAIT](psait-praktikum-sistem-administrasi-dan-informasi-terdistribusi/README.md),
[V&V](vvpl-verifikasi-dan-validasi-perangkat-lunak/ROADMAP.md), dan
[Praktikum Pengujian](pppl-praktikum-pengujian-perangkat-lunak/ROADMAP.md).

Benang merahnya: dua sistem yang saling bicara lewat kontrak, dan bagaimana kita
tahu keduanya benar. Interoperabilitas menjawab "bagaimana mereka bicara", V&V
dan pengujian menjawab "bagaimana kita yakin". Pertanyaan pengikat: bagaimana
menguji kontrak antarlayanan tanpa menjalankan seluruh sistem?

### 2. Dari ide ke produk yang dipakai orang

Mata kuliah: [Ide Kreatif dan Kewirausahaan](ikk-ide-kreatif-dan-kewirausahaan/ROADMAP.md),
[Proyek Aplikasi Lanjut](pal-proyek-aplikasi-lanjut/README.md), serta
[ADM](adm-animasi-dan-desain-multimedia/README.md) dan
[PADM](padm-praktikum-animasi-dan-desain-multimedia/README.md) untuk sisi
presentasi dan materi visual.

Benang merahnya: IKK memvalidasi masalah, PAL membangun solusinya, ADM membantu
menjelaskannya. Kalau dosen mengizinkan, satu ide yang sama bisa dipakai di IKK
dan PAL supaya validasi pelanggan dan pembangunan produk saling memberi umpan.

### 3. Menjadi peneliti CS/IT

Mata kuliah: [Metodologi Penelitian](metpen-metodologi-penelitian/ROADMAP.md),
[Kecerdasan Artifisial](ka-kecerdasan-artifisial/ROADMAP.md), dan
[V&V](vvpl-verifikasi-dan-validasi-perangkat-lunak/ROADMAP.md).

Benang merahnya: Metpen memberi cara bertanya dan membuktikan, KA dan V&V
memberi bidang tempat bertanya. Keluarannya radar topik pra-TA: daftar pendek
pertanyaan yang menarik, beserta paper kunci dan alasan kenapa pertanyaan itu
belum terjawab.

Calon persimpangan yang layak diawasi (belum keputusan):

- Pengujian sistem berbasis LLM: bagaimana memverifikasi keluaran yang tidak
  deterministik?
- Pengujian kontrak API dan evolusi skema.
- Agen AI sebagai alat bantu pengujian perangkat lunak.

## Rencana curi start empat minggu

Dua sampai tiga sesi per minggu, sekitar satu jam per sesi. Minggu 3 dan 4
boleh dilewati kalau semester sudah dimulai.

| Minggu | Fokus | Keluaran |
|---|---|---|
| 1 | Baca Keshav "How to Read a Paper". Lintasan pertama Boehm 1984 dan Fielding bab 5. | Dua catatan referensi dengan templat paper-ref. |
| 2 | *The Mom Test* dan AIMA bab 2-3. Implementasi A\* kecil. | Satu catatan konsep berisi Mastery Outline dan flashcard. |
| 3 | Fowler "Mocks Aren't Stubs" dan DDIA bab 4. Satu demo kecil evolusi skema. | Satu draf konten Learn in Public (belum dipublikasikan). |
| 4 | Kitchenham dan Charters, lalu matriks tinjauan pustaka untuk satu calon topik. | Versi pertama radar topik pra-TA. |

Ukuran berhasil: di akhir minggu 4 ada minimal satu tulisan pendek yang
benar-benar saya tulis sendiri, bukan hanya catatan dan sistem.

## Alur kerja

Catatan referensi, catatan konsep, dan draf konten mengikuti alur pipeline studi
dan riset di Grimoire (`meta/study-research-pipeline.md`, di luar repo ini),
dengan peta jalur publikasi dan riset mahasiswa di `meta/researcher-roadmap.md`.
Repo `~/Kuliah` tetap tempat materi dan tugas per mata kuliah.
