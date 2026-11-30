# Pertemuan 12: CRUD dengan Room

Aplikasi Notes App menyimpan catatan sebagai `id`, `title`, dan `note` di SQLite
melalui Room. Pengguna dapat menambah dari form di atas layar, mengedit langsung
di dalam daftar, menghapus lewat dialog konfirmasi, dan mengurungkan penghapusan
melalui Snackbar.

## Berkas kunci

- `Note.kt`: entity `@Entity(tableName = "notes")` dengan primary key otomatis.
- `NoteDao.kt`: `getAll()` mengembalikan `Flow<List<Note>>`; insert, update, dan
  delete bertanda `suspend`.
- `AppDatabase.kt`: `@Database` dan singleton `notes.db` dengan double-checked
  locking.
- `NotesViewModel.kt`: `StateFlow` hasil `stateIn`, validasi input, dan coroutine
  CRUD.
- `NotesScreen.kt`: form tambah, `LazyColumn`, edit inline, dialog hapus, dan
  Snackbar undo.
- `MainActivity.kt`: memasang tema dan memanggil `NotesScreen()`.
- `NoteDaoTest.kt`: test instrumented CRUD dengan database in-memory.

## Verifikasi

- `:app:assembleDebug`, `:app:testDebugUnitTest`, `:app:lintDebug`, dan
  `:app:connectedDebugAndroidTest` berhasil.
- Dua test instrumented lulus pada emulator API 37.
- Alur manual `adb`: tambah, edit, batal edit, hapus, undo, rotasi, dan restart.
- Isi tabel diverifikasi lewat `run-as` dan SQLite.

## Laporan dan repository

- PDF final: `report.pdf` dan `PPPBD_B2-P12-557554-Atalariq_Barra_Hadinugraha.pdf`.
- Screenshot: `assets/screenshot-1-add-form.png` sampai
  `assets/screenshot-6-after-delete-undo.png`.
- Repository: <https://github.com/atalariq/pppbd-p12>, branch `main`, commit
  `bb6008b`.
