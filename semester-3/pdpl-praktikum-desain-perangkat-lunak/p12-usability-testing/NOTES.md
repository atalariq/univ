# Catatan pengerjaan Pertemuan 12

Status: kerangka siap, data Maze belum dikumpulkan. Diperbarui 24 November 2026.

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

## Keputusan

- Misi dan kuesioner mengikuti `RENCANA-MAZE.md`, bukan rancangan lain.
- Tipe tugas utama goal-based dengan path-based success. Free Explore dipakai
  hanya bila prototipe tetap satu frame dan tim tidak sempat memecahnya.
- Identitas: NIM `25/557554/SV/26192`, kelas `B2`, kode file `PL3B2`.
- Dosen pengampu: Divi Galih Prasetyo Putri, S.Kom., M.Kom., Ph.D.
- PDF hasil kompilasi tidak di-commit karena `.gitignore` menolak `*.pdf`.

## Sisa pekerjaan

1. Tunggu keputusan tim soal pemecahan frame Figma.
2. Siapkan enam layar uji dan hotspot sesuai `maze/LEMBAR-BANGUN.md`.
3. Buat studi Maze, uji sendiri, lalu sebar tautan ke minimal lima responden.
4. Simpan CSV dan screenshot ke `maze/data/`.
5. Jalankan `python3 maze/analisis.py`, lalu isi placeholder merah di
   `report/report.typ`.
6. Ganti placeholder screenshot dengan gambar sebenarnya.
7. Kompilasi PDF dan ganti nama sesuai format tugas.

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
