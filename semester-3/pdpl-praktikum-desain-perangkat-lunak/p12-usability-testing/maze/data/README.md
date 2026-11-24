# Data pengujian

Simpan ekspor dan tangkapan layar Maze di folder ini. Isi folder tidak
di-commit; lihat `.gitignore` di folder yang sama.

## Penamaan

- `YYYY-MM-DD-<blok>.csv` untuk ekspor per blok.
- `YYYY-MM-DD-semua.csv` untuk ekspor seluruh studi bila tersedia.
- `ss-m1-hasil.png`, `ss-m1-path.png`, `ss-m1-heatmap.png`, dan seterusnya.

## Yang perlu diambil dari Maze

- Overview hasil tiap misi: Direct, Indirect, Misclick, Average Duration.
- Path atau diagram tiap misi.
- Heatmap layar dengan misclick terbanyak.
- Rekap post-test: grafik skala, pilihan ganda, dan jawaban terbuka.
- Tabel Responses atau path per responden.

## Privasi

Jangan menyimpan nama, email, atau nomor telepon responden. Ganti identitas
dengan R1 sampai R5 sebelum file dibagikan. CSV penuh dari Maze hanya tersedia
pada trial atau paket berbayar; ekspor per blok lewat dashboard bisa dipakai
sebagai gantinya.

## Ringkasan

Setelah CSV terkumpul:

```bash
python3 maze/analisis.py --md maze/data/ringkasan.md --json maze/data/ringkasan.json
```

Periksa hasilnya terhadap dashboard Maze sebelum menyalin angka ke laporan.
