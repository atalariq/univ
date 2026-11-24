# Lembar bangun studi Maze

Dokumen ini menerjemahkan `RENCANA-MAZE.md` menjadi langkah teknis di Maze.
Alasan pemilihan misi dan teks lengkapnya tetap mengacu ke file tersebut.

## 1. Prasyarat di Figma

- [ ] Enam layar tersedia sebagai frame: `Beranda`, `Katalog`, `Pencarian`,
      `Detail Produk`, `FAQ Terbuka`, `Konfirmasi WhatsApp`.
- [ ] Setiap frame punya hotspot keluar. Frame tanpa hotspot tidak akan
      diimpor Maze.
- [ ] Alur yang harus ada:
      Beranda → Katalog → Detail Produk;
      Beranda → Pencarian → Detail Produk;
      Beranda → FAQ Terbuka;
      Detail Produk → Konfirmasi WhatsApp.
- [ ] Hotspot kembali tersedia di layar tujuan agar responden tidak terjebak.
- [ ] Flow starting point diatur di `Beranda`.
- [ ] Akses file: **Anyone with the link can view**.
- [ ] Uji sendiri keempat misi sebelum tautan disebar.

Maze hanya mengimpor layar yang dapat dicapai lewat hotspot. Layar yang hanya
muncul lewat scroll-to atau overlay tidak dihitung sebagai perpindahan layar.

## 2. Struktur studi

1. Di Maze, buat **New study → Unmoderated**.
2. Pilih **Prototype test** sebagai blok utama.
3. Nama studi: `Usability Test PAD Citra Productions`.
4. Bahasa: Indonesia. Perkiraan durasi yang ditampilkan: 8–10 menit.
5. Blok: Welcome → Misi 1–4 → Post-test → Thank you. Tujuh blok; bila akun
   dibatasi tujuh blok, susunan ini pas.
6. Jangan aktifkan password. Satu tautan dipakai untuk semua responden.

Isi Welcome:

> Terima kasih sudah meluangkan waktu. Kami sedang menguji desain situs katalog
> souvenir Citra Productions. Tidak ada jawaban benar atau salah; yang diuji
> desainnya, bukan Anda. Kerjakan setiap tugas seperti biasanya. Perkiraan waktu
> 8–10 menit. Dengan melanjutkan, Anda setuju partisipasi Anda direkam secara
> anonim untuk tugas akademik.

Isi Thank you:

> Terima kasih. Masukan Anda dipakai untuk memperbaiki desain. Data disimpan
> anonim dan hanya digunakan untuk tugas akademik.

## 3. Konfigurasi misi

Untuk setiap blok Prototype Test:

- **Task type:** Goal-based.
- **Success criteria:** Follow an exact path.
- **Start screen:** sesuai tabel.
- Tambahkan path dengan mengklik hotspot di preview Maze, bukan dengan memilih
  nama frame dari daftar.
- Path minimal dua layar. Jika Maze menolak dengan `Invalid path`, berarti
  hotspot dari layar awal belum terbaca.

| Misi | Start screen | Goal screen | Path yang ditambahkan |
| --- | --- | --- | --- |
| 1. Menemukan samir | Beranda | Detail Produk (samir) | Beranda → Katalog → Detail Produk |
| 2. Mencari plakat | Beranda | Detail Produk (Plakat Akrilik Wisuda) | Beranda → Pencarian → Detail Produk |
| 3. Waktu pengerjaan | Beranda | FAQ Terbuka | Beranda → FAQ Terbuka |
| 4. Menghubungi | Detail Produk (Samir Wisuda Emerald) | Konfirmasi WhatsApp | Detail Produk → Konfirmasi WhatsApp |

Judul dan deskripsi misi disalin dari `RENCANA-MAZE.md` bagian Mission.
Jangan menambahkan kalimat yang menyebut nama menu atau tombol.

Catatan per misi:

- **Misi 1.** Pastikan kartu samir ada di Katalog dan dapat diklik. Jika ada
  lebih dari satu samir, tambahkan satu path alternatif ke detail samir lain
  yang juga valid.
- **Misi 2.** Pencarian harus bisa menampilkan Plakat Akrilik Wisuda. Jika
  hasil pencarian memakai overlay, jadikan hasil itu frame sendiri agar Maze
  mencatat perpindahan layar.
- **Misi 3.** Jawaban waktu pengerjaan harus sudah terbuka di frame `FAQ
  Terbuka`. Accordion di layar yang sama tidak terbaca sebagai goal baru.
- **Misi 4.** Tombol WhatsApp di Detail Produk harus menuju frame
  `Konfirmasi WhatsApp`, bukan langsung membuka aplikasi WhatsApp. Jika belum
  ada layar perantara, lewati misi ini dan catat sebagai keterbatasan.

## 4. Blok post-test

Tambahkan satu blok **Survey** bernama `Post-Test`. Isi berurutan:

1. Opinion scale 1–5, label kiri `Sangat sulit`, kanan `Sangat mudah`:
   "Seberapa mudah kamu menemukan produk yang kamu cari di situs ini?"
2. Opinion scale 1–5, label kiri `Sangat tidak jelas`, kanan `Sangat jelas`:
   "Seberapa jelas informasi harga, spesifikasi, dan kemasan pada halaman
   produk?"
3. Opinion scale 1–5, label kiri `Sangat sulit`, kanan `Sangat mudah`:
   "Seberapa mudah kamu mengetahui cara menghubungi Citra Productions?"
4. Multiple choice, satu jawaban:
   "Bagian mana yang paling membingungkan saat kamu memakai situs ini?"
   Pilihan: `Kategori`, `Pencarian`, `Detail produk`, `FAQ`, `Tombol WhatsApp`,
   `Tidak ada`.
5. Open question:
   "Apa yang membuat kamu ragu untuk menghubungi atau memesan setelah melihat
   produk?"
6. Open question:
   "Informasi apa yang masih kurang di halaman produk?"
7. Open question:
   "Satu hal apa yang paling ingin kamu perbaiki dari tampilan situs ini?"

## 5. Publikasi

- [ ] Preview setiap misi; pastikan layar awal benar dan goal berhenti otomatis.
- [ ] Cek jumlah layar yang terimpor. Jika kurang dari enam, ada frame yang
      tidak terjangkau hotspot.
- [ ] Buka tautan di jendela incognito, kerjakan satu misi sampai selesai.
- [ ] Salin tautan studi, lalu sebar dengan pesan berikut.

> Halo, aku sedang mengerjakan tugas usability testing untuk situs katalog
> souvenir. Boleh minta bantuan 8–10 menit untuk mencoba beberapa tugas di
> prototipe? Tidak ada jawaban benar atau salah, dan datanya anonim. Tautan:
> [ISI-TAUTAN-MAZE]

- [ ] Kumpulkan minimal 5 responden. Jangan menutup studi sebelum jumlah itu
      tercapai.

## 6. Jika memakai Free Explore

Keputusan ini tidak bisa diubah setelah studi dipublikasikan.

- Pilih **Task type: Free explore** pada setiap blok.
- Tambahkan di akhir deskripsi misi: "Tekan Selesai setelah kamu merasa
  menemukan jawabannya."
- Metrik resmi Maze yang hilang: success rate, misclick rate, usability score.
- Coding manual dari dashboard Responses:

| Kondisi | Kode |
| --- | --- |
| Urutan layar sama dengan path di tabel | Direct |
| Layar tujuan tercapai lewat layar lain | Indirect |
| Layar tujuan tidak tercapai atau sesi dihentikan | Unfinished |

Tulis definisi ini di laporan dan sebutkan bahwa angka berasal dari coding
manual, bukan dari Maze.

## 7. Serah data

Simpan ke `maze/data/` dengan nama:

- `YYYY-MM-DD-<blok>.csv` untuk ekspor per blok.
- `YYYY-MM-DD-semua.csv` untuk ekspor seluruh studi bila tersedia.
- `ss-m1-hasil.png`, `ss-m1-path.png`, `ss-m1-heatmap.png`, dan seterusnya.

Screenshot yang diperlukan:

- [ ] Overview hasil tiap misi (Direct, Indirect, Misclick, Duration).
- [ ] Path atau diagram tiap misi.
- [ ] Heatmap layar yang paling banyak misclick.
- [ ] Rekap post-test (grafik skala dan daftar jawaban).
- [ ] Tabel Responses atau path per responden.

CSV penuh hanya tersedia pada trial atau paket berbayar. Ekspor per blok lewat
ikon unduh di dashboard tetap bisa dipakai bila tersedia.

## 8. Jebakan yang sudah diketahui

- `Invalid path` muncul bila path hanya satu layar atau hotspot tidak terbaca.
- Layar tidak muncul di Maze bila tidak dapat dicapai dari flow starting point.
- Interactive component yang berubah state bisa membuat goal tidak cocok.
- Perubahan Figma setelah impor memerlukan **Refresh prototype** di Maze.
- Task type dan success criteria tidak bisa diubah setelah publikasi.
- Klip video dan CSV penuh mengikuti batas paket akun.
