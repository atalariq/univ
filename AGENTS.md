# AGENTS.md — Instructions for AI agents working in this repository

## General rules

- Use `git mv` for all renames; fall back to `mv` only for untracked files.
- **Do not delete any file.** Ever.
- Do not modify academic content (PDFs, slides, source code from dosen) unless explicitly asked.
- Preserve file extensions exactly.
- Preserve semantic meaning when renaming; ask before ambiguous renames.
- Preserve third-party/book/reference titles when the original title carries meaning (e.g., ITB Algeo modules, Oracle Academy PDFs).

## Laporan praktikum

- Tugas struktur, format, tata letak, atau artefak laprak/laporan/paper memuat skill `writing-lab-report`; untuk laporan codelab muat `writing-codelab`. Untuk prosa laporan, muat `prose-id` (dasar) lalu `prose-academic` (ekstensi lokal). Profil paper, riset sumber, dan gerbang review ada di `meta/skills/writing-lab-report/references/`; profil codelab dan PPPBD ada di `meta/skills/writing-codelab/references/`. Semua skill tinggal di `meta/skills/` dan ditautkan dari `.agents/skills/`; jalankan `python3 scripts/check-skills.py` setelah mengubahnya.
- Gunakan `lab-report 0.5.0` dan `codelab 0.2.0`: page number polos di tengah, cover paper tanpa nomor, TOC saja, identitas codelab inline, code block Zebraw, diagram fletcher, dan tanpa bagian meta checklist (`Cocokkan kode akhir`, `Ringkasan penugasan`, `Tabel sembilan konsep`, `Batas hasil praktikum`, duplikasi `Lampiran`).
- Untuk esai, tesis, dan disertasi: gunakan `writing-essay`, `writing-thesis`, atau `writing-dissertation`. Semuanya mengonsumsi `prose-id` (dasar Indonesia) dan `prose-academic` (termasuk aturan akademik Inggris); pilih bahasa keluaran sesuai tugas atau venue.
- Jangan mengubah folder pertemuan lain saat mengerjakan satu laporan; tulis hanya di folder pertemuan yang menjadi scope.

## Slide dan cheatsheet

- Untuk slide presentasi, deck demo, atau pitch deck: muat `make-slides`. Untuk cheatsheet ujian: muat `make-cheatsheet`. Keduanya tinggal di `meta/skills/` dan ditautkan dari `.agents/skills/`.
- `make-slides` memakai `typst` untuk sintaks dan kompilasi, `prose-id` (lalu `prose-academic` bila perlu) untuk teks Indonesia. Simpan sumber `slides.typ` di folder target; PDF hasil kompilasi ke `dist/` yang di-ignore. Jangan menyalin atau mengubah materi dosen.
- Untuk audit deck PDF atau repositori secara lokal, jalankan `scripts/audit-deck.sh <file.pdf>` (atau pilih agen yang memiliki akses shell) sebelum membagi tugas ke subagen riset read-only agar metrik halaman, font, dan pratinjau teks sudah tersedia.

## Naming convention

Aturan yang mengikat ada di `README.md` bagian Konvensi. Bagian di bawah ini
ringkasan operasional untuk agen.

### Folders

- **Top-level**: `<abbr>-<full-name-kebab-case>/` (e.g., `pbo-pemrograman-berorientasi-objek/`).
- **Subfolders**: lowercase, kebab-case, zero-padded numeric prefixes where ordering matters (e.g., `p01-pengantar/`, `semester-1/`).

### Files

- **Ordered materials**: `##-topic-name.ext` — zero-padded (e.g., `01-introduction-to-oop.pdf`, `p01-pengantar-k3.pptx`).
- **Date-based files**: `yyyy-mm-dd-topic-name.ext` — ISO 8601.
- **Local/private files**: keep `.local` or `.private` suffix before extension, normalize the rest (e.g., `rekaman-kuliah.local.mp4`, `buku-aljabar.private.pdf`).

### General conventions

- **lowercase** untuk folder dan berkas non-Markdown, kecuali `.java` yang harus
  sama dengan nama kelas publiknya. Berkas Markdown memakai
  basename UPPERCASE dengan suffix lowercase (`NOTES.md`, `NOTES.local.md`).
- **kebab-case** (hyphens for spaces).
- **No spaces** in filenames.
- **No parentheses** — remove `()` from names.
- **No underscores** unless the file is in a code ecosystem that requires them (Python, SQL, etc.).
- **Extensions lowercase** — `.pdf` not `.PDF`.
- **ISO dates** for date-based filenames.

## After changes

- Run `git status --short` and report:
  - What was renamed.
  - What was skipped and why.
  - Any items needing manual decision.

## Lokasi kode praktikum

Kode praktikum tidak disimpan di repo ini. Lokasinya dideklarasikan di `AGENTS.md` tiap mata kuliah:

- `semester-3/ppwl-praktikum-pemrograman-web-lanjut/AGENTS.md`
- `semester-3/pppbd-praktikum-pemrograman-perangkat-bergerak-dasar/AGENTS.md`
- `semester-4/padm-praktikum-animasi-dan-desain-multimedia/AGENTS.md`
- `semester-4/pal-proyek-aplikasi-lanjut/AGENTS.md`
- `semester-4/pppl-praktikum-pengujian-perangkat-lunak/AGENTS.md`
- `semester-4/psait-praktikum-sistem-administrasi-dan-informasi-terdistribusi/AGENTS.md`

Baca file itu sebelum menyentuh kode. Jangan menyalin kode ke repo ini.

## Kebijakan repo publik

Repo ini disiapkan untuk dipublikasikan. Materi pihak ketiga, soal ujian, dan dokumen hasil kompilasi tidak boleh masuk git. Aturannya ada di `.gitignore` dan ditegakkan `.pre-commit-config.yaml`. Pasang dengan `pre-commit install` setelah clone.

## Perintah Nix

Pakai `nix run nixpkgs#<paket>` untuk perkakas sekali pakai, bukan `nix-shell -p`
yang sudah lama. Contoh menulis ulang riwayat:

```bash
nix run nixpkgs#git-filter-repo -- --help
```

Untuk perkakas yang sering dipakai, tambahkan ke `mise.toml` dan pasang dengan
`mise install`. Python memakai versi sistem (`python3`), tidak dipin di mise.
