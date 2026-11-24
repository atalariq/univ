# Aset laporan

Letakkan tangkapan layar di folder ini. Nama yang disarankan:

| File | Isi |
| --- | --- |
| `maze-dashboard.png` | Dashboard Maze dengan metrik dan jalur tiap misi |
| `m1.png` | Layar awal, tujuan, dan jalur Misi 1 |
| `m2.png` | Layar awal, tujuan, dan jalur Misi 2 |
| `m3.png` | Layar awal, tujuan, dan jalur Misi 3 |
| `m4.png` | Layar awal, tujuan, dan jalur Misi 4 |
| `post-test.png` | Rekap jawaban post-test |

Cara memasang gambar: ubah panggilan `#shot` di `report.typ` dengan menambahkan
`path`. Contoh:

```typst
#shot([Layar awal, layar tujuan, dan ringkasan jalur Misi 1.],
  path: "assets/m1.png", height: 6cm)
```

Selama `path` belum diisi, laporan menampilkan kotak "Screenshot menyusul" agar
jumlah halaman tetap terbaca. Hapus placeholder sebelum submit.

Gunakan gambar PNG dengan lebar minimal 1000 px. Potong bagian yang tidak
relevan, tetapi jangan menyertakan nama atau email responden.
