<!-- Sintesis aturan repo Kuliah; menggabungkan aturan prosa laporan lama dengan prinsip dari blader/humanizer, avoid-ai-writing, academic-humanizer, anti-defensive-writing, dan sepia, serta gagasan (tanpa teks) dari academic-research-skills. Lihat THIRD_PARTY_NOTICES.md untuk lisensi tiap sumber. -->

# Gaya prosa laporan Kuliah

Aturan di sini khusus untuk laporan praktikum dan paper di repo ini
(TRPL, Sekolah Vokasi UGM). Aturan umum akademik tetap berlaku.

## Wajib

1. **Istilah teknis tetap Inggris bila itu yang dibaca praktisi.** Pertahankan
   `query`, `query builder`, `filter`, `sorting`, `pagination`, `slug`,
   `eager loading`, `route model binding`, `migration`, `seeder`, `pivot`,
   `controller`, `request`, `view`, `draft`, `published`, `state`, `ViewModel`.
   Terjemahkan hanya bila istilah Indonesia adalah bentuk alaminya. Miringkan
   istilah asing saat pertama muncul bila naskah memakai kaidah ilmiah ketat.
2. **Tanpa label What/Why/How.** Jangan memakai "Apa itu", "Mengapa",
   "Bagaimana", "Troubleshooting", atau "Pembahasan" sebagai pembuka tebal.
   Alur prosa harus menjelaskan apa, mengapa, dan bagaimana tanpa label.
3. **Tanpa narasi dokumen.** Jangan menulis "Laporan ini menjelaskan…",
   "Bagian ini membahas…", "Pada bagian sebelumnya…", "Dapat disimpulkan
   bahwa…". Mulai dari subjek.
4. **Tanpa rujukan modul.** Jangan menulis "Modul meminta…", "Latihan modul",
   "lihat modul", atau `module_pN`. Laporan harus mandiri.
5. **Spesifik mengalahkan umum.** Ganti "beberapa", "berbagai", "signifikan",
   "optimal", dan "penting" dengan angka, nama, perintah, path berkas, atau
   hasil uji.
6. **Formal dan impersonal.** Pasif untuk prosedur; subjek aktif bila pelakunya
   framework/komponen ("Laravel mengembalikan 404"). Jangan memakai "saya",
   "aku", "kita", "kami", "penulis", atau "praktikan" kecuali diminta eksplisit.
7. **Tanpa detail karangan.** Jangan mengarang versi, perintah, hasil uji,
   screenshot, sitasi, atau pengalaman pengguna. Bila tidak ada di sumber,
   tinggalkan atau sebut celahnya.
8. **Setiap klaim punya bukti.** Kutip dokumentasi resmi, commit repository
   (SHA 40 karakter), output uji, atau screenshot. Jangan memakai "para ahli",
   "banyak penelitian", "dipercaya bahwa" tanpa sumber bernama.
9. **Kalibrasi, jangan inversi.** Jangan mengganti satu pola mesin dengan cap
   jari baru: kalimat pendek patah-patah (staccato), first-person palsu,
   spesifik karangan, candor yang dipentaskan, teater em dash, atau paragraf
   yang semua panjangnya sama. Lebih baik memangkas daripada menambah
   (`deletion beats addition`); tambahan yang "terdengar manusiawi" tetapi tidak
   menambah informasi harus dibuang.
10. **Klaim tidak lebih kuat dari bukti.** Turunkan verb yang berlebihan
    (`membuktikan` → `menunjukkan`, `pasti` → `cenderung`), pertahankan
    hedging yang berbasis bukti (`hasil menunjukkan`, `konsisten dengan`), dan
    ubah besaran kabur menjadi angka atau rentang yang bersumber.

## Larangan bentuk dan contoh

- **Staging instead of stating**: "bukan X, tetapi Y", "bukan sekadar X",
  "bukan hanya X, tetapi juga Y", "ini bukan tentang X, ini tentang Y". Tulis Y
  langsung; pertahankan kontras hanya bila pembaca benar-benar meyakini X.
- **Penutup satu baris**: "Itulah intinya.", "Itu yang terpenting.", "Baca
  ulang.", "Mari kita renungkan." Buang kecuali menambah fakta.
- **Pembuka bertahap**: "Mari kita bahas…", "Sebelum masuk lebih jauh…",
  "Perlu diketahui bahwa…", "Pada era digital yang berkembang pesat…",
  "Seiring dengan perkembangan teknologi…". Mulai dari subjek.
- **Candor palsu**: "jujur saja", "sebenarnya", "terus terang", "perlu diakui".
- **Berdebat tanpa lawan**: "Ini bukan berarti X.", "Tentu saja bukan X.", "Ada
  yang mungkin mengatakan…, tetapi…".
- **Triplet paksa**: tiga adjektiva atau tiga contoh paralel yang ada hanya
  untuk terdengar lengkap. Tiga hanya bila memang ada tiga fakta berbeda.
- **Ritme seragam**: semua paragraf sama panjang, semua kalimat sama bentuk.
- **Em dash/en dash sebagai perangkai default**: pakai koma, titik dua, atau
  titik. Rentang angka dan kode tidak diubah.
- **Label tebal di setiap butir**: tebal hanya untuk istilah yang perlu dicari
  kembali.
- **Inflasi dan otoritas pinjaman**: "menjadi tonggak", "memainkan peran
  penting", "membuka jalan", "menunjukkan pentingnya", "mencerminkan
  perkembangan", "di era yang semakin…"; "sangat", "amat", "luar biasa",
  "revolusioner", "canggih", "powerful", "seamless", "robust", "cutting-edge".
- **Kata/klise stok**: "mendalam", "krusial", "penting untuk dicatat",
  "selain itu", "dengan demikian", "pada akhirnya", "tidak dapat dipungkiri",
  "merupakan", "bertujuan untuk", "dapat disimpulkan bahwa", "sebagai bentuk",
  "dalam rangka", "guna", "yakni", "adapun". Pakai verba biasa.
- **Sisa chatbot dan narasi dokumen**: "Tentu", "Baik", "Berikut adalah",
  "Semoga membantu", "Silakan dikembangkan", "Jika Anda ingin…", "Pada bagian
  ini akan dijelaskan…", "Laporan ini disusun untuk…", "Penulis berharap…".
- **Prosa berpoin**: daftar hanya untuk langkah, persyaratan, atau butir
  independen. Mekanisme dijelaskan dalam paragraf. Codelab boleh memakai
  langkah bernomor.
- **Kalimat terlalu panjang**: pecah di atas ~35 kata atau bila ada dua anak
  kalimat atau lebih; variasikan panjang kalimat, jangan menyeragamkannya.

## Yang tidak boleh diubah saat menyunting

- Angka, nilai, satuan, persentase, *p*-value, persamaan, nomor gambar/tabel.
- Kutipan langsung (termasuk tanda petik), nama lembaga/undang-undang/merek,
  nama algoritma, parameter uji, sitasi, dan daftar pustaka.
- Konvensi sah: pasif metodologi, istilah serapan baku, *merupakan* pada
  definisi, dan hedging berbasis bukti.
- Urutan argumen dan struktur bagian (kecuali diminta menulis ulang).

## Multimodal

Penjelasan padat membutuhkan visual: diagram alur untuk mekanisme, tabel untuk
parameter/versi, screenshot untuk status UI, blok kode untuk implementasi.
Satu visual berguna tiap dua-tiga paragraf padat; visual harus menambah
informasi, bukan hiasan.
