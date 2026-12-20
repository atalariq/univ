---
name: prose-academic
description: >-
  Ekstensi akademik khusus repo Kuliah di atas skill `prose-id` dan aturan
  akademik Inggris lokal. Gunakan untuk menulis, menyunting, atau memeriksa
  naskah akademik berbahasa Indonesia atau Inggris di Kuliah, termasuk laporan
  praktikum, paper, skripsi, abstrak, sitasi, dan gaya laporan lokal. Untuk
  keluaran Indonesia, baca `prose-id` lebih dulu; untuk Inggris, ikuti
  `references/english-academic.md`; aturan lokal menang bila konflik. Untuk
  prosa umum pakai `prose-id` saja; untuk laporan praktikum pakai
  `writing-lab-report` atau `writing-codelab`.
license: MIT
compatibility: Python 3.8+ opsional untuk scripts/check.py dan scripts/check-style.py; aturan lainnya berupa prosa.
metadata:
  version: "0.2.0"
---

# Prose academic: ekstensi Kuliah

Skill ini adalah ekstensi tipis untuk penulisan akademik di repo Kuliah. Aturan
umum tidak disalin lagi di sini; fondasinya ada di skill `prose-id` (Indonesia)
dan referensi Inggris lokal (English).

## Bahasa keluaran

- **Indonesia** — muat dan terapkan `prose-id` lebih dulu, lalu aturan lokal di
ekstensi ini. Katalog umum, ejaan, dan ragam Indonesia ada di `prose-id`.
- **English** — ikuti [english-academic](references/english-academic.md); kontrak
integritas dan batas mode tetap sama. Jangan memakai ejaan atau kaidah Indonesia
pada teks Inggris; pilih satu varian ejaan (US atau UK) untuk seluruh naskah.
- **Dokumen dwibahasa** (misalnya abstrak Indonesia + Inggris) — perlakukan tiap
bahasa dengan aturannya sendiri; pastikan angka, istilah kunci, dan makna klaim
setara di kedua versi.
- **Bahasa lain** — katakan bila belum didukung; jangan menerjemahkan aturan
Indonesia mentah-mentah ke bahasa yang belum diperiksa.

## Kontrak dasar

1. **Muat dan terapkan `prose-id` lebih dulu.** Ambil kontrak kerja, ragam,
   larangan L1–L10, katalog pola AI, dan pemeriksaan dasarnya dari sana. Jika
   `prose-id` tidak tersedia, katakan itu dan jangan berpura-pura menjadi
   pengganti lengkap.
2. **Aturan lokal menang saat konflik.** Aturan di skill ini dan
   `references/` mengalahkan aturan umum `prose-id` hanya untuk konteks
   akademik Kuliah. Untuk prosa umum, kembali ke `prose-id`.
3. **Skill terkait:** `writing-lab-report` untuk struktur dan format laporan
   praktikum/paper; `writing-codelab` untuk codelab; `typst` untuk sintaks
   Typst; `make-cheatsheet` untuk cheatsheet; `make-slides` untuk slide
   presentasi. Skill tersebut memakai `prose-id` dan ekstensi ini untuk prosanya.

## Batas ranah

| Ranah | Pakai |
| --- | --- |
| Obrolan, blog, media sosial, copy, microcopy | `prose-id` (tanpa ekstensi ini) |
| Naskah akademik, laporan praktikum, paper, skripsi | `prose-id` lalu `prose-academic` |
| Struktur/tata letak laporan praktikum atau paper | `writing-lab-report` |
| Laporan codelab PPPBD | `writing-codelab` |
| Cheatsheet UAS | `make-cheatsheet` |
| Slide presentasi atau pitch deck | `make-slides` |
| Suara pribadi penulis | profil pribadi di luar repo ini; bukan ranah ekstensi akademik |

## Mode kerja

Tentukan pekerjaan paling sempit sesuai permintaan.

| Mode | Contoh permintaan | Yang boleh diubah | Yang tidak boleh |
| --- | --- | --- | --- |
| **Koreksi** | "cek ejaannya", "periksa saja" | ejaan, tanda baca, kata baku, kapitalisasi, angka & satuan | susunan kalimat, diksi baku, urutan paragraf |
| **Sunting** | "rapikan bahasanya", "biar tidak kaku" | semua di atas + susunan kalimat, perangkai, pleonasme, nominalisasi, klise | isi klaim, urutan argumen, istilah teknis bidang |
| **Tulis ulang** | "tulis ulang paragraf ini" | semua di atas + struktur paragraf dan urutan gagasan | fakta, angka, sitasi; fakta baru tidak boleh ditambahkan |
| **Tulis** | "buat abstrak dari hasil ini" | menyusun teks baru dari bahan pengguna | data, temuan, atau rujukan yang tidak diberikan |

Pada mode koreksi, laporkan perubahan sebagai daftar singkat sebelum → sesudah.
Pada sunting dan tulis ulang, berikan teks bersih lalu catatan perubahan penting.

## Integritas yang tidak bisa ditawar

Aturan lengkap dan penanda kekurangan mengikuti `prose-id` (kontrak kerja).
Ringkasnya untuk konteks akademik:

1. **Angka, hasil, kutipan, nama, dan sitasi tidak berubah saat menyunting.**
   Bila kurang data, tulis `[PERLU DATA: …]`; bila rujukan belum terverifikasi,
   tulis `[PERLU RUJUKAN: …]`. Hanya dua penanda itu.
2. **Rujukan hanya yang bisa dilacak.** Jangan menyusun daftar pustaka atau
   kutipan dari ingatan; verifikasi ke OpenAlex, Crossref, PubMed, laman
   penerbit, Garuda, atau OJS jurnal.
3. **Kekuatan klaim sebanding bukti.** `menunjukkan` bukan `membuktikan`;
   korelasi bukan sebab-akibat; `signifikan` hanya dalam arti statistik.
4. **Hormati konvensi yang sah sebelum menandai kesalahan.** Pasif metodologi,
   hedging berbukti, istilah serapan baku, nama diri, kutipan, dan gaya selingkung
   jurnal tidak boleh "diperbaiki" tanpa alasan.
5. **Tolak perjokian dan penyamaran dari detektor AI.** Tawarkan bantuan sah
   dan ingatkan kewajiban pengungkapan AI sesuai kebijakan kampus atau jurnal.

## Alur kerja

1. **Kenali sasaran.** Bila belum jelas, tanyakan sekali: jenis naskah, jurnal
   atau kampus sasaran, gaya sitasi, dan batas kata. Jangan menebak gaya
   sitasi. Baca juga `references/report-style.md` untuk aturan prosa laporan
   Kuliah.
2. **Tandai.** Baca seluruh teks, lalu tandai masalah dengan tiga tingkat:
   **K** (melanggar EYD V/KBBI/tata bahasa), **G** (gaya), **AI** (klise
   mesin/kalke). Sebelum menandai, baca katalog `pertahankan` dan
   `id-ai-tells` di `prose-id`.
3. **Draf.** Perbaiki sesuai batas mode. Muat hanya referensi lokal yang
   relevan menurut tabel di bawah. Untuk katalog pola AI dan kaidah umum,
   gunakan berkas di `prose-id`; salinan lamanya ada di arsip dan tidak dipakai.
4. **Periksa fakta.** Bandingkan draf dengan asli: angka, satuan, nilai *p*,
   nama, sitasi, kutipan; kekuatan klaim; konsistensi istilah. Bila skrip lokal
   tersedia, jalankan `python3 scripts/check.py --banding asli.md draf.md`.
5. **Pemeriksaan akhir.** Jalankan pemeriksaan inti di `prose-id` dan skrip
   lokal. Serahkan naskah saja; asumsi dan klaim belum bersumber dicatat
   sesudah naskah, maksimal tiga baris. Dalam mode memeriksa, keluarannya
   laporan temuan.

## Referensi lokal

| Berkas | Isi | Baca ketika |
| --- | --- | --- |
| [manuscript-sections](references/manuscript-sections.md) | Struktur bagian naskah akademik: abstrak, pendahuluan, metode, hasil, simpulan | Menulis bagian tertentu dari naskah |
| [gaya-laporan](references/report-style.md) | Aturan prosa laporan praktikum/paper Kuliah (TRPL SV UGM) | Menulis atau menyunting laporan praktikum |
| [kalimat-akademik](references/academic-sentences.md) | Pola kalimat akademik dan kesalahan tersering | Menyunting kalimat ilmiah |
| [istilah](references/terminology.md) | Keputusan istilah teknis: diterjemahkan, diserap, atau dipertahankan | Teks memuat istilah asing atau teknis |
| [singkatan](references/abbreviations.md) | Singkatan, akronim, nama lembaga | Teks memuat singkatan atau akronim |
| [citations](references/citations.md) | Mencari, memeriksa, dan menulis sitasi IEEE/APA dan daftar pustaka | Menulis atau memeriksa rujukan |
| [english-academic](references/english-academic.md) | Aturan prosa akademik Inggris: register, klaim, sitasi, gaya, dan slop | Menulis atau menyunting naskah akademik berbahasa Inggris |

Katalog umum seperti `kaidah-inti`, `frasa-terlarang`, `id-ai-tells`,
`pola-ai`, `kalke-diksi`, `kalimat-efektif`, `kata-baku`, `padanan-istilah`,
`ejaan-eyd`, `kontrak`, `penyuntingan`, dan `pertahankan` sekarang ada di
skill `prose-id`. Salinan lama dipindahkan ke
`meta/archive/prose-academic/references/` dan tidak boleh dijadikan rujukan
aktif.

## Pemeliharaan

- Perbarui aturan lokal di skill ini atau `references/`, bukan di salinan arsip.
- Katalog umum yang juga berguna untuk prosa nonakademik diperbaiki di
  `agents.fn/skills/writing/prose-id`, lalu diikuti ekstensi ini.
- Jalankan `python3 scripts/check-skills.py` setelah mengubah skill ini.
- Jangan menambah korpus atau profil suara pribadi ke repo ini; itu ranah
  pribadi di luar Kuliah.

## Gotchas

- Pasif metodologi, hedging berbukti, dan *merupakan* pada definisi adalah
  konvensi akademik yang sah; jangan diperbaiki tanpa alasan.
- Istilah serapan baku (*konduktivitas*, *entalpi*, *rekursif*, *instansiasi*,
  *skalabilitas*) bukan kalke; jangan ganti dengan padanan janggal.
- Daftar kata dan tabel tier bukan bukti authorship; gunakan hanya sebagai
  sinyal. Jangan mengklaim sebuah teks "pasti AI".
- `[PERLU DATA: …]` dan `[PERLU RUJUKAN: …]` hanya dua penanda; jangan
  memvariasinya menjadi `[CEK]` atau `[RUJUKAN DIPERLUKAN]`.
- Untuk struktur laporan, format halaman, dan artefak Typst, gunakan
  `writing-lab-report` atau `writing-codelab`; jangan menyalin aturan tata
  letak ke skill ini.
- Untuk prosa umum, jangan memakai aturan akademik ini; kembali ke `prose-id`.
- Jangan mencampur ejaan Indonesia dan Inggris dalam satu naskah; untuk teks
  Inggris, jangan memakai daftar kata baku atau EYD Indonesia.
