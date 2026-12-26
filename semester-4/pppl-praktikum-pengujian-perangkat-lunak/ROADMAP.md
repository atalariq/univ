# Roadmap: Praktikum Pengujian Perangkat Lunak

Rencana mencuri start sebelum praktikum dimulai. Pasangan teorinya ada di
[`../vvpl-verifikasi-dan-validasi-perangkat-lunak/ROADMAP.md`](../vvpl-verifikasi-dan-validasi-perangkat-lunak/ROADMAP.md).
Bahasa dan framework yang dipakai belum diketahui, jadi rencana ini sengaja
netral terhadap perkakas.

## Model mental inti

- **Arrange, act, assert.** Satu tes menyiapkan keadaan, menjalankan satu
  perilaku, lalu memeriksa satu hasil. Tes yang memeriksa banyak hal sulit
  dibaca saat gagal.
- **Piramida tes.** Banyak unit test yang cepat, lebih sedikit integration test,
  dan sedikit end-to-end test yang mahal. Bentuknya bisa diperdebatkan, tapi
  pertanyaannya tetap: tes mana yang memberi umpan balik tercepat untuk risiko
  ini?
- **Test double punya jenis.** Dummy, stub, fake, spy, dan mock berbeda tujuan.
  Mock memeriksa interaksi, stub hanya menyediakan jawaban. Terlalu banyak mock
  membuat tes mengunci implementasi, bukan perilaku.
- **Red, green, refactor.** TDD bukan soal urutan menulis tes, tapi siklus
  umpan balik kecil: tes gagal dulu untuk membuktikan bahwa tes itu bisa gagal.
- **Tes yang flaky lebih buruk dari tidak ada tes.** Sumbernya biasanya waktu,
  urutan, jaringan, atau keadaan bersama. Perbaiki penyebabnya, jangan ulangi
  sampai hijau.

## Bacaan untuk curi start

1. Kent Beck, *Test-Driven Development: By Example* (2002).
2. Martin Fowler, "Mocks Aren't Stubs" (martinfowler.com, revisi 2007).
3. Titus Winters, Tom Manshreck, dan Hyrum Wright, *Software Engineering at
   Google* (2020), bab 11 sampai 14 tentang testing.

## Ide konten Learn in Public

- Satu bug, empat level tes: bug yang sama ditangkap di unit, integrasi, kontrak,
  dan end-to-end, beserta biaya tiap level.
- Membedah satu tes flaky di proyek sendiri sampai ketemu penyebabnya.
- Laporan praktikum versi publik: apa yang saya pelajari dari tiap modul, tanpa
  menyalin soal atau jawaban.
