# Roadmap: Verifikasi dan Validasi Perangkat Lunak

Rencana mencuri start sebelum kuliah dimulai. Bukan catatan kuliah: isinya
dugaan saya tentang fondasi yang dipakai mata kuliah ini, dan nanti dicocokkan
dengan RPS.

## Model mental inti

- **Verifikasi beda dengan validasi.** Rumusan Boehm yang sering dikutip:
  verifikasi bertanya "apakah kita membangun produknya dengan benar?", validasi
  bertanya "apakah kita membangun produk yang benar?". Yang pertama mengecek
  kesesuaian dengan spesifikasi, yang kedua mengecek kesesuaian dengan kebutuhan
  pengguna.
- **Testing menunjukkan adanya bug, bukan ketiadaannya.** Kalimat Dijkstra ini
  jadi batas klaim: lulus semua tes artinya belum ketemu bug, bukan bebas bug.
- **Statis dan dinamis saling melengkapi.** Review, inspeksi, analisis statis,
  dan verifikasi formal memeriksa tanpa menjalankan program. Testing memeriksa
  dengan menjalankannya. Masing-masing menangkap kelas cacat yang berbeda.
- **Cakupan adalah ukuran, bukan tujuan.** Coverage statement, branch, dan MC/DC
  mengukur bagian kode yang tersentuh tes, bukan kualitas oracle-nya. Mutation
  testing menguji apakah tes benar-benar bisa gagal.
- **V&V mengikuti siklus hidup.** Model V memasangkan tiap tahap spesifikasi
  dengan tahap pengujiannya: kebutuhan dengan acceptance test, desain dengan
  integration test, unit dengan unit test.

## Bacaan untuk curi start

1. Barry W. Boehm, "Verifying and Validating Software Requirements and Design
   Specifications", IEEE Software, 1984. Sumber rumusan verifikasi dan validasi
   di atas.
2. Paul Ammann dan Jeff Offutt, *Introduction to Software Testing* (edisi 2,
   2016). Kerangka cakupan berbasis graf, logika, ruang input, dan sintaks.
3. Glenford J. Myers dkk., *The Art of Software Testing* (edisi 3, 2011). Bab
   awalnya tentang psikologi testing dan inspeksi kode.

## Ide konten Learn in Public

- "Seratus persen coverage, tetap ada bug": demo kecil mutation testing pada
  fungsi yang semua tesnya hijau.
- Peta V&V untuk satu proyek nyata saya: tes apa yang memverifikasi, tes apa
  yang memvalidasi, dan celahnya di mana.
- Dijkstra benar, lalu kenapa kita tetap menulis tes? Tulisan reflektif tentang
  batas klaim pengujian.
