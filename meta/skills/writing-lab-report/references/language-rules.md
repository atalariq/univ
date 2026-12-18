# Language & Writing Rules

## Register

- Pasif impersonal ("dibuat", "dijalankan", "diverifikasi") adalah register standar untuk prosedur — bukan tanda menyembunyikan pelaku, dan bukan sesuatu yang perlu dihindari.
- Forbidden sebagai subjek kalimat: saya, aku, kita, kami, penulis, praktikan, mahasiswa, user, pengguna.
- Satu pengecualian: jangan sembunyikan pelaku ketika pelaku itu (biasanya framework/tool, bukan mahasiswa) yang menentukan hasil dan langkah berikutnya bergantung pada tahu siapa pelakunya. "Laravel mengarahkan request kembali ke form saat validasi gagal" — bukan "Request diarahkan kembali ke form" — kalau pembaca perlu tahu itu otomatis dari framework, bukan kode yang ditulis sendiri.
- No colloquialisms, contractions, informal abbreviations.
- No em dashes (`---` atau `—`). Pakai koma, titik dua, atau titik koma.

## Natural mixed language

Tulis prosa dalam bahasa Indonesia formal, tetapi pertahankan istilah teknis
yang memang dibaca praktisi dalam bahasa Inggris. Jangan memaksakan terjemahan
yang terasa aneh.

- Pertahankan: `query`, `query builder`, `filter`, `sorting`, `pagination`,
  `slug`, `eager loading`, `route model binding`, `migration`, `seeder`,
  `pivot`, `controller`, `request`, `view`, `draft`, `published`.
- Terjemahkan bila natural: “Latar Belakang”, “Tujuan Praktikum”, “Hasil dan
  Pembahasan”, “Kesimpulan dan Saran”, “Daftar Pustaka”.
- Hindari terjemahan paksa seperti “pembangun kueri”, “paginasi”, atau
  “pemuatan relasi” bila istilah Inggrisnya lebih jelas.
- Konsisten dalam satu laporan. Jangan berganti-ganti istilah untuk hal yang
  sama.

## Kalimat

- Satu kalimat, satu tindakan/ide. Kalimat yang menumpuk beberapa langkah dengan "lalu"/"kemudian"/"sehingga" dipecah jadi kalimat terpisah.
- Syarat sebelum instruksi: "Jika koneksi database gagal, periksa file `.env`" — bukan sebaliknya.
- Variasikan struktur kalimat berturutan; hindari pola subjek-predikat-objek yang berulang tanpa jeda.
- Hindari nominalisasi kata kerja yang membekukannya jadi kata benda: "dilakukan pengujian terhadap" → "diuji".

## Paragraf

- Satu ide pokok per paragraf.
- Paragraf analisis (Dasar Teori, Pembahasan): deduktif — ide pokok di kalimat pertama, penjelasan menyusul. Pembaca yang skim mencari kalimat pertama tiap paragraf dulu.

## Struktur

- Gunakan skill `prose-id` lalu `prose-academic` untuk prosa dan no-AI-slop. Jangan menulis label eksplisit “Apa itu / Mengapa / Bagaimana / Troubleshooting”.
- Setiap subbab `Hasil dan Pembahasan` adalah pekerjaan, bukan baris dari daftar isi modul.
- Jangan buat section `Pengujian`, `Latihan`, `Troubleshooting`, `Mengapa`, atau `Adaptasi`. Serap ke subbab terkait.
- Mapping modul tetap di `NOTES.md`, bukan di PDF.
- PDF harus self-contained: jangan menulis “Modul meminta…”, “lihat modul”, atau “Latihan modul”. Jelaskan konsepnya di `Dasar Teori`.
- Lampiran hanya untuk data mentah (bukan lingkungan/tools); letaknya sebelum Daftar Pustaka (urutan IEEE) — lihat `course-specific/ppwl.md`.

## Gaya Penulisan

Laprak bukan how-to murni ala Diátaxis (yang mensyaratkan how-to "action and
only action", alasan dipisah ke halaman lain). Pilihan sadar di sini
kebalikannya, demi reading flow ala Google Codelabs:

- `Langkah Kerja` boleh menyinggung ulang teori yang relevan secara singkat di tempat, bukan hanya merujuk balik ke `Dasar Teori`. Pembaca tidak harus bolak-balik antar-seksi untuk mengerti satu langkah.
- Redundansi antara `Dasar Teori` dan `Langkah Kerja`/`Pembahasan` itu diterima, bahkan disengaja — bukan pengulangan yang perlu dipangkas.
- Tetap jangan gabung tindakan + alasan dalam satu kalimat majemuk (lihat aturan Kalimat) — dua kalimat pendek berdekatan, bukan satu kalimat panjang.

## Terminology

- English terms without an accepted Indonesian equivalent may be italicised on
  first use per section: `_grid system_`, `_navbar_`, `_breakpoint_` (web),
  `_trigger_`, `_pseudorecord_` (SQL), `_encapsulation_`, `_polymorphism_`
  (OOP).
- Do not italicise code identifiers, file paths, or commands.
- Do not italicise terms that have become standard in Indonesian technical
  writing if the italics make the page noisy. Consistency matters more than
  marking every borrowed word.
- Do not force an Indonesian equivalent when the English term is what
  practitioners read. “Form” is often clearer than “formulir” in a web
  development report; “query” is clearer than “kueri”.
- After first use in a section, no re-italicising needed.

## Citations

Style, placement, and reference file follow the profile or course config:
PPWL uses IEEE (`references/course-specific/ppwl.md`); an `article` follows its
venue style; a codelab follows its course config. The universal rule:
every factual claim about a tech, spec, or standard has a citation, and every
`@citekey` resolves to an entry (`.yaml` for new reports; legacy `.bib` stays
valid). In IEEE, place the citation after the period of the supported sentence
and give every entry a `url` field.

## Referensi Bibliografi (Hayagriva)

- Format entri: `references.yaml` (Hayagriva) untuk laporan baru, kecuali course config atau venue menetapkan lain; Typst native mendukung Hayagriva tanpa package tambahan.
- Field wajib per entri: `type`, `title`, `author` (list, format `Nama Belakang, Nama Depan`), `date`, `url`.
- Prefer sumber otoritatif untuk teknologi yang dipakai (dokumentasi resmi, standards body, textbook) — lihat `Referensi Prioritas` di `course-specific/<code>.md` untuk daftar per-matkul.
- Laporan lama (sebelum 2026-09-29) yang masih pakai `references.bib` tetap valid dan tidak perlu dikonversi — Typst membaca dua-duanya. Hanya laporan baru yang pakai `.yaml`.
