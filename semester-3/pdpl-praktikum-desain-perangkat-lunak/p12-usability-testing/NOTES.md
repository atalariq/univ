# Catatan pengerjaan Pertemuan 12

Status: laporan terisi dari ekspor Maze 24 November 2026. Lima sesi, seluruhnya
dijalankan oleh satu operator. Diperbarui 25 November 2026.

## Hasil yang sudah masuk

- First Click titik masuk katalog: 4 dari 5 sesi berhasil.
- First Click melihat detail produk: 5 dari 5 sesi berhasil.
- Free Explore: pertanyaan 3/5, testimoni 3/5, tambah produk 2/5, hapus
  portofolio 3/5.
- Skala: kemudahan menemukan 4,4; kejelasan informasi 3,8; kemudahan
  menghubungi 3,5.
- Pilihan ganda: pencarian 2, tombol WhatsApp 2, tidak ada 1.
- Jawaban terbuka tidak tersedia pada ekspor.

## Batasan

Seluruh sesi dikerjakan oleh satu operator pada perangkat Linux yang sama.
Laporan menyatakan data tidak mewakili lima responden independen. Jika ingin
memenuhi syarat lima responden, ulangi studi dengan lima orang berbeda dan
ganti tabel metrik serta rekap kuesioner.

## Isi folder

| Path | Isi |
| --- | --- |
| `TASK.md` | Instruksi tugas dari dosen |
| `RENCANA-MAZE.md` | Rencana misi dan kuesioner yang menjadi acuan |
| `maze/LEMBAR-BANGUN.md` | Langkah teknis membuat studi di Maze |
| `maze/analisis.py` | Perangkum CSV Maze menjadi tabel Markdown/JSON |
| `maze/data/` | Tempat ekspor dan screenshot, tidak di-commit |
| `report/report.typ` | Sumber laporan Typst |
| `report/references.yaml` | Daftar pustaka |
| `report/diagrams.typ` | Diagram alur pengujian |
| `report/assets/logo.png` | Logo UGM untuk cover |
| `report/assets/m1.png` sampai `m5.png` | Screenshot tiap misi |
| `report/assets/maze-responses.png` | Tangkapan layar Responses Maze |

## Keputusan

- Lima skenario: detail produk, ajukan pertanyaan, buat testimoni, tambah
  produk, hapus portofolio.
- Dua blok First Click dan empat blok Free Explore dalam satu studi Maze.
- Identitas: NIM `25/557554/SV/26192`, kelas `B2`, kode file `PL3B2`.
- Dosen pengampu: Divi Galih Prasetyo Putri, S.Kom., M.Kom., Ph.D.
- PDF hasil kompilasi tidak di-commit karena `.gitignore` menolak `*.pdf`.

## Status pekerjaan

1. Studi Maze sudah berjalan dan menghasilkan lima sesi.
2. CSV dan screenshot tersimpan di `maze/data/` (tidak di-commit).
3. Laporan sudah diisi, gambar sudah dipasang, PDF sudah dikompilasi.
4. Sisa: ulangi dengan lima responden berbeda bila ingin memenuhi syarat
   minimal responden. Ganti angka dan screenshot bila datanya berubah.

## Perintah

```bash
# Dari folder p12
python3 maze/analisis.py --md maze/data/ringkasan.md

# Typst 0.15 tersedia lewat mise
cd report
mise exec -- typst compile report.typ
```

Nama file hasil:

```text
557554_AtalariqBarraHadinugraha_PL3B2_TugasUsabilityTesting.pdf
```

Perintah kompilasi akhir:

```bash
cd report
mise exec -- typst compile report.typ \
  "557554_AtalariqBarraHadinugraha_PL3B2_TugasUsabilityTesting.pdf"
```

`report/report.pdf` adalah draf dengan placeholder. Jangan dikumpulkan sebelum
placeholder merah dan kotak "Screenshot menyusul" diganti.

## Verifikasi

- `mise exec -- typst compile report.typ` selesai tanpa error.
- `python3 maze/analisis.py` diuji dengan CSV contoh berskema Maze berisi tiga
  responden dan satu blok survei.
- Tautan Figma dibuka di jendela incognito dan prototipe dapat dimainkan.
- Tautan Maze dibuka di jendela incognito dan misi pertama dapat diselesaikan.

## Handoff

Kerangka laporan memakai placeholder berwarna merah. Jangan mengisi angka
sebelum ekspor Maze tersedia. `RENCANA-MAZE.md` memuat teks misi dan kuesioner
lengkap; `maze/LEMBAR-BANGUN.md` memuat urutan layar dan path yang harus dibuat.
