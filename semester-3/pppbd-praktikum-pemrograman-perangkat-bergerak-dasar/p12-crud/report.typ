#import "@atalariq/codelab:2.0.0": *

#let src(path, lang: "kotlin") = codeblock(
  read(path),
  file: path.split("/").last(),
  lang: lang,
)
#let tabel(..args) = tbl(supplement: [Tabel], align: left, ..args)

// Table cells tidak dijustifikasi agar spasi tidak melebar di kolom sempit.
#show table.cell: set par(justify: false)

// Ubah menjadi true setelah enam screenshot diisi di assets/.
#let with-shots = true
#let shot-slot(label, file, caption, width: 36%) = figure(
  block(
    width: width,
    height: 10.7cm,
    radius: 4pt,
    fill: luma(247),
    stroke: (paint: luma(155), thickness: 0.8pt, dash: "dashed"),
    align(
      center + horizon,
      align(center, text(size: 8pt, fill: luma(95), [
        *Slot screenshot* \
        #label \
        #raw(file)
      ])),
    ),
  ),
  caption: caption,
  supplement: [Gambar],
)
#let shot(label, file, caption, width: 36%) = if with-shots {
  result(image(file, width: width), caption: caption)
} else {
  shot-slot(label, file, caption, width: width)
}

#show: codelab.with(
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
)

#block(width: 100%)[
  #set par(justify: false)
  #text(size: 21pt, weight: "bold")[
    Notes App: CRUD dengan Room, Coroutine, dan Jetpack Compose
  ]
]

#text(size: 13pt, fill: luma(90))[Codelab: Aplikasi Catatan Sederhana]

#v(2pt)
#identity("Atalariq Barra Hadinugraha", "B2", "25/557554/SV/26192")
#v(4pt)

#metadata((
  (title: "Aplikasi", rows: (
    [Nama project], [Notes App],
    [Package], [`com.example.notes`],
    [Bahasa dan UI], [Kotlin dan Jetpack Compose, Material 3],
  )),
  (title: "Build", rows: (
    [Minimum SDK], [API 24],
    [Compile / target SDK], [API 37 / API 37],
    [AGP / Gradle], [9.5.2 / 9.6.0],
    [JDK], [25 (Gradle toolchain)],
  )),
  (title: "Library", rows: (
    [Kotlin / Compose BOM], [2.2.10 / 2026.02.01],
    [Room / KSP], [2.8.5 / 2.3.11],
    [Activity / Lifecycle], [1.8.2 / 2.9.4 (resolusi Gradle)],
  )),
  (title: "Repository", rows: (
    [URL], [#link("https://github.com/atalariq/pppbd-p12")],
    [Branch / commit], [`main` / `bb6008b`],
    [Tanggal], [24 November 2026],
  )),
))

= Sebelum mulai

Aplikasi yang dibangun pada codelab ini adalah Notes App satu layar. Data
catatan disimpan sebagai `id`, `title`, dan `note` di SQLite melalui Room.
Pengguna dapat menambah catatan dari form di bagian atas, mengedit catatan
langsung di dalam daftar, menghapus catatan lewat dialog konfirmasi, dan
mengurungkan penghapusan melalui Snackbar.

Titik awalnya adalah template Empty Activity Jetpack Compose dengan package
`com.example.notes`. Template itu belum memiliki Room, KSP, maupun icon aksi,
jadi seluruh lapisan data dan layar catatan disusun dari awal. Yang dibutuhkan:
Android Studio dengan Android SDK 37, JDK 25 untuk Gradle toolchain, emulator
API 37, dan koneksi internet untuk mengunduh Room, KSP, serta dependensi Compose
saat sinkronisasi pertama.

Alur data aplikasi berjalan satu arah. Aksi pengguna memanggil fungsi di
ViewModel; ViewModel menjalankan coroutine dan memanggil DAO; DAO menulis ke
Room; query `SELECT` mengembalikan `Flow`; ViewModel mengubahnya menjadi
`StateFlow`; Compose mengoleksi state itu dan menggambar ulang `LazyColumn`.
Tidak ada bagian UI yang membaca database secara langsung.

#v(4pt)
#flow(
  dnode((0, 0), [Compose UI], sub: [NotesScreen]),
  edge((0, 0), (1, 0), "-|>"),
  dnode((1, 0), [ViewModel], sub: [NotesViewModel + StateFlow]),
  edge((1, 0), (2, 0), "-|>"),
  dnode((2, 0), [DAO], sub: [NoteDao + Flow]),
  edge((2, 0), (3, 0), "-|>"),
  dnode((3, 0), [Room / SQLite], sub: [notes.db]),
)
#v(4pt)

= 1. Menyiapkan dependensi dan icon

Buka `gradle/libs.versions.toml`, lalu tambahkan versi, library, dan plugin
berikut. `room-runtime` adalah library utama, `room-ktx` menambahkan dukungan
Coroutines dan Flow, sedangkan `room-compiler` dipasang melalui konfigurasi
`ksp` karena hanya dipakai saat kompilasi untuk menghasilkan implementasi DAO
dan database @android_room. `lifecycle-viewmodel-compose` menyediakan fungsi
`viewModel()` di dalam composable @android_viewmodel.

#codeblock(
  ```toml
  [versions]
  room = "2.8.5"
  ksp = "2.3.11"

  [libraries]
  androidx-room-runtime = { group = "androidx.room", name = "room-runtime", version.ref = "room" }
  androidx-room-ktx = { group = "androidx.room", name = "room-ktx", version.ref = "room" }
  androidx-room-compiler = { group = "androidx.room", name = "room-compiler", version.ref = "room" }
  androidx-lifecycle-viewmodel-compose = { group = "androidx.lifecycle", name = "lifecycle-viewmodel-compose", version.ref = "lifecycleRuntimeKtx" }

  [plugins]
  ksp = { id = "com.google.devtools.ksp", version.ref = "ksp" }
  ```,
  file: "gradle/libs.versions.toml",
)

Daftarkan plugin KSP di build file level project agar versinya konsisten, lalu
aktifkan di modul `app`. KSP 2.3.11 dipakai bersama Kotlin 2.2.10; mulai KSP 2.3
versi KSP tidak lagi harus sama dengan versi Kotlin @android_ksp.

#codeblock(
  ```kotlin
  // build.gradle.kts (Project)
  plugins {
      alias(libs.plugins.android.application) apply false
      alias(libs.plugins.kotlin.compose) apply false
      alias(libs.plugins.ksp) apply false
  }
  ```,
  file: "build.gradle.kts",
)

#codeblock(
  ```kotlin
  // app/build.gradle.kts
  plugins {
      alias(libs.plugins.android.application)
      alias(libs.plugins.kotlin.compose)
      alias(libs.plugins.ksp)
  }

  dependencies {
      // ... dependensi template
      implementation(libs.androidx.lifecycle.viewmodel.compose)
      implementation(libs.androidx.room.runtime)
      implementation(libs.androidx.room.ktx)
      ksp(libs.androidx.room.compiler)
  }
  ```,
  file: "app/build.gradle.kts",
)

Tambahkan lima icon dari Asset Studio. Klik kanan folder `res`, pilih *New >
Vector Asset > Clip Art*, cari nama icon, ubah nama berkasnya, lalu klik *Next >
Finish*. Icon yang dipakai: `ic_add` (add), `ic_delete` (delete), `ic_edit`
(edit), `ic_check` (check), dan `ic_close` (close). Kelimanya dipanggil melalui
`painterResource()` di Compose.

#check[Sinkronisasi Gradle berhasil, `R.drawable.ic_add` sampai `ic_close` dapat
di-resolve, dan tidak ada error `Unresolved reference` pada plugin KSP atau
Room.]

= 2. Membuat entity Note

Buat `Note.kt` di package `com.example.notes`. Anotasi `@Entity(tableName =
"notes")` memetakan class ini ke tabel `notes`; setiap properti menjadi kolom
dan setiap objek menjadi satu baris @android_room.

#src("snippets/Note.kt")

`@PrimaryKey(autoGenerate = true)` membuat SQLite mengisi `id` sendiri, sehingga
nilai default `0L` tidak pernah dipakai sebagai id final. `title` wajib diisi,
sedangkan `note` memiliki nilai default string kosong agar catatan tanpa isi
tetap dapat disimpan. Tipe data Kotlin dipetakan Room menjadi kolom SQLite
berikut.

#tabel(
  caption: [Kolom tabel `notes` yang dihasilkan Room],
  columns: (auto, auto, 1fr),
  header: ([Field], [Tipe SQLite], [Keterangan]),
  [`id`], [`INTEGER PRIMARY KEY AUTOINCREMENT`], [Dibuat otomatis oleh database.],
  [`title`], [`TEXT NOT NULL`], [Judul catatan, wajib diisi.],
  [`note`], [`TEXT NOT NULL`], [Isi catatan, boleh string kosong.],
)

#check[Build berhasil dan KSP menghasilkan implementasi entity serta DAO. Tabel
`notes` memiliki tiga kolom: `id`, `title`, dan `note`.]

= 3. Membuat DAO NoteDao

DAO adalah antarmuka yang menjadi satu-satunya jalur akses data. Room membuat
implementasinya saat kompilasi, sehingga kesalahan nama tabel atau kolom
tertangkap saat build, bukan saat aplikasi berjalan @android_room.

#src("snippets/NoteDao.kt")

`getAll()` mengembalikan `Flow<List<Note>>`, bukan `List` biasa. Setiap kali isi
tabel berubah, Room memancarkan daftar baru; UI tidak perlu memanggil query ulang
setelah insert, update, atau delete @android_flow. `ORDER BY id DESC` menempatkan
catatan terbaru di paling atas.

Fungsi `insert`, `update`, dan `delete` ditandai `suspend` karena menyentuh disk
dan tidak boleh berjalan di main thread @kotlin_coroutines. `@Update` dan
`@Delete` mencari baris berdasarkan primary key dari objek yang dikirim. Fungsi
`insert` yang sama dipakai untuk menambah catatan baru dan untuk mengembalikan
catatan yang baru dihapus saat pengguna menekan *Urungkan*.

#check[Build berhasil, query `SELECT * FROM notes ORDER BY id DESC` lolos
validasi KSP, dan tidak ada error tipe pada `Flow` maupun fungsi `suspend`.]

= 4. Membuat database AppDatabase

`AppDatabase` adalah abstract class turunan `RoomDatabase`. Class ini
mendaftarkan entity, menentukan versi skema, dan menyediakan objek DAO. Berkas
database disimpan sebagai `notes.db` di direktori privat aplikasi. SQLite
menjadi database lokal di balik Room, sedangkan Room menyediakan pemetaan
objek dan validasi query saat kompilasi @android_sqlite.

#src("snippets/AppDatabase.kt")

Pola singleton pada `companion object` memastikan koneksi database hanya dibuka
sekali. `@Volatile` membuat perubahan `INSTANCE` terlihat oleh thread lain,
sedangkan `synchronized(this)` dan pemeriksaan kedua di dalam blok mencegah dua
thread membuat instance bersamaan. `context.applicationContext` dipakai agar
database tidak menyimpan referensi Activity yang bisa menyebabkan memory leak.

`exportSchema = false` dipilih karena proyek praktikum belum membutuhkan berkas
skema JSON untuk migrasi. Jika struktur tabel berubah kelak, nomor `version`
harus dinaikkan dan migration perlu disediakan; perubahan skema di luar lingkup
tugas ini.

#check[Aplikasi dapat dibuka, `notes.db` dibuat setelah catatan pertama
disimpan, dan tidak ada crash saat database diakses dari ViewModel.]

= 5. Membuat NotesViewModel

ViewModel menjadi penghubung antara Compose dan Room. `AndroidViewModel`
menerima `Application` sebagai Context untuk membuka database, lalu seluruh
operasi CRUD dijalankan di `viewModelScope` @android_viewmodel.

#src("snippets/NotesViewModel.kt")

`stateIn()` mengubah `Flow` dari DAO menjadi `StateFlow` dengan nilai awal daftar
kosong. `SharingStarted.WhileSubscribed(5_000)` membuat query tetap aktif selama
lima detik setelah UI berhenti mengamati, sehingga rotasi layar tidak langsung
memicu pemuatan ulang @kotlin_stateflow. Compose nanti mengoleksi `StateFlow` ini
dengan `collectAsState()`.

Validasi dilakukan di ViewModel, bukan di Composable. `title.trim()` dan
pemeriksaan `isEmpty()` mencegah judul kosong atau hanya spasi tersimpan. `note`
juga di-`trim()` tetapi boleh kosong. `addNote`, `updateNote`, `deleteNote`, dan
`restoreNote` masing-masing membuka coroutine baru; UI tidak menunggu proses
disk selesai.

#tabel(
  caption: [Pemetaan operasi CRUD dari UI sampai database],
  columns: (auto, auto, auto),
  header: ([Operasi], [Fungsi ViewModel], [Fungsi DAO]),
  [Create], [`addNote(title, note)`], [`insert(note)`],
  [Read], [`notes: StateFlow`], [`getAll(): Flow`],
  [Update], [`updateNote(note, title, note)`], [`update(note)`],
  [Delete], [`deleteNote(note)`], [`delete(note)`],
  [Undo], [`restoreNote(note)`], [`insert(note)`],
)

#check[Jumlah catatan berubah tanpa memuat ulang layar. Setelah rotasi, daftar
tetap tampil dan tidak kembali kosong.]

= 6. Membuat daftar dan form tambah

`MainActivity` hanya memasang tema dan memanggil `NotesScreen()`. Seluruh state
layar berada di `NotesScreen`, sehingga Activity tetap tipis dan mudah diuji.

#src("snippets/MainActivity.kt")

`NotesScreen` mengoleksi `vm.notes` dengan `collectAsState()`, menyiapkan
`SnackbarHostState`, dan menyusun `Scaffold`. Form tambah memakai dua
`OutlinedTextField`: judul satu baris dan isi catatan dua sampai empat baris.
Tombol *Tambah* dinonaktifkan selama judul kosong. Daftar memakai `LazyColumn`
dengan `items(notes, key = { it.id })`, lalu setiap baris dirender oleh
`NoteItem` @android_lazy.

`NoteItem` memakai `ListItem` Material 3: `overlineContent` untuk ID,
`headlineContent` untuk judul, `supportingContent` untuk isi catatan maksimal
dua baris dengan elipsis, dan `trailingContent` untuk dua tombol aksi
@android_material3. Jika isi catatan kosong, slot pendukung tidak dirender.

#codeblock(
  ```kotlin
  @Composable
  fun NotesScreen(
      modifier: Modifier = Modifier,
      vm: NotesViewModel = viewModel()
  ) {
      val notes by vm.notes.collectAsState()
      var inputTitle by rememberSaveable { mutableStateOf("") }
      var inputNote by rememberSaveable { mutableStateOf("") }
      val snackbarHostState = remember { SnackbarHostState() }

      // Dialog hapus dan state edit dibahas pada Langkah 7-8.
      Scaffold(
          modifier = modifier.fillMaxSize(),
          snackbarHost = { SnackbarHost(snackbarHostState) }
      ) { innerPadding ->
          Column(Modifier.fillMaxSize().padding(innerPadding)) {
              Text("Catatan Saya", fontSize = 24.sp, fontWeight = FontWeight.Bold)
              // Form: NoteInputForm(...) lihat cuplikan berikutnya.
              // Daftar: LazyColumn { items(notes, key = { it.id }) { NoteItem(...) } }
          }
      }
  }
  ```,
  file: "NotesScreen.kt (kerangka)",
)

#src("snippets/NoteInputForm.kt")

#src("snippets/NoteItem.kt")

State form (`inputTitle`, `inputNote`) dan state edit memakai `rememberSaveable`
agar bertahan saat layar diputar. `viewModel()` mengambil `NotesViewModel` yang
sama selama Activity hidup; karena ViewModel adalah `AndroidViewModel`, factory
bawaan Activity dapat menyediakan `Application` tanpa factory khusus.

#check[Ketik judul dan isi, lalu tekan *Tambah*. Catatan baru muncul paling atas,
jumlah catatan bertambah, dan kedua field kembali kosong. Tutup aplikasi dari
Recents lalu buka kembali; catatan tetap ada.]

Bentuk form tambah dan daftar setelah penambahan ditunjukkan pada Gambar 1 dan
Gambar 2 di bagian Hasil.

= 7. Mengedit catatan secara inline

Edit dilakukan di dalam baris daftar, bukan di layar terpisah. Tiga state
menentukan proses ini: `editingId` menyimpan id catatan yang sedang diedit,
`editingTitle` dan `editingNote` menyimpan nilai sementara. Nilai `null` pada
`editingId` berarti tidak ada baris dalam mode edit.

Saat icon edit ditekan, `editingId` diisi id catatan dan kedua field edit diisi
nilai lama. Compose menggambar ulang baris itu sebagai `NoteItemEditing`.
Tombol *Simpan* memanggil `vm.updateNote()` lalu mengosongkan `editingId`;
tombol *Batal* hanya mengosongkan `editingId` tanpa menyentuh database.

#codeblock(
  ```kotlin
  if (editingId == note.id) {
      NoteItemEditing(
          title = editingTitle,
          note = editingNote,
          onTitleChange = { editingTitle = it },
          onNoteChange = { editingNote = it },
          onSave = {
              vm.updateNote(note, editingTitle, editingNote)
              editingId = null
              focusManager.clearFocus()
          },
          onCancel = { editingId = null; focusManager.clearFocus() }
      )
  } else {
      // NoteItem(note, onEdit = ..., onDelete = ...) lihat cuplikan berikutnya.
  }
  ```,
  file: "NotesScreen.kt",
)

`NoteItemEditing` bersifat stateless: nilai masuk lewat parameter dan setiap
perubahan dilaporkan lewat lambda. Di dalamnya hanya ada dua `OutlinedTextField`
dan dua `IconButton` untuk Simpan dan Batal. Pola ini disebut state hoisting,
sehingga komponen dapat dipreview tanpa ViewModel atau database. Kode lengkap
fungsi tersebut ada pada repository.

#check[Klik icon edit, ubah judul dan isi, lalu tekan *Simpan*. Daftar langsung
menampilkan nilai baru. Ulangi, ubah teks, lalu tekan *Batal*; nilai lama
kembali. Putar layar saat mode edit terbuka; teks yang sedang diedit tetap ada.]

Mode edit dan hasil penyimpanan perubahan ditunjukkan pada Gambar 3 dan
Gambar 4 di bagian Hasil.

= 8. Menghapus catatan dengan konfirmasi dan undo

Penghapusan adalah operasi destruktif, jadi tombol hapus tidak langsung
menghapus. `noteToDelete` menyimpan catatan yang menunggu konfirmasi;
`AlertDialog` menampilkan judul catatan dan dua pilihan: *Hapus* atau *Batal*.
Setelah dikonfirmasi, ViewModel menghapus baris, lalu `SnackbarHostState`
menampilkan pesan *Catatan dihapus* dengan aksi *Urungkan*.

#codeblock(
  ```kotlin
  val pendingDelete = noteToDelete
  if (pendingDelete != null) {
      AlertDialog(
          onDismissRequest = { noteToDelete = null },
          title = { Text("Hapus catatan?") },
          text = { Text("Catatan \"${pendingDelete.title}\" akan dihapus.") },
          confirmButton = {
              TextButton(onClick = {
                  noteToDelete = null
                  vm.deleteNote(pendingDelete)
                  scope.launch {
                      val result = snackbarHostState.showSnackbar(
                          message = "Catatan dihapus",
                          actionLabel = "Urungkan",
                          withDismissAction = true,
                          duration = SnackbarDuration.Long
                      )
                      if (result == SnackbarResult.ActionPerformed) {
                          vm.restoreNote(pendingDelete)
                      }
                  }
              }) { Text("Hapus") }
          },
          dismissButton = {
              TextButton(onClick = { noteToDelete = null }) { Text("Batal") }
          }
      )
  }
  ```,
  file: "NotesScreen.kt",
)

`Scaffold` menerima `snackbarHost = { SnackbarHost(snackbarHostState) }`, sehingga
Snackbar tampil di atas navigation bar dan tidak menutupi daftar. Jika pengguna
menekan *Urungkan*, `restoreNote()` memanggil `insert` dengan objek `Note` yang
sama, termasuk id lamanya. Karena baris sudah dihapus, id tersebut bebas dipakai
lagi; catatan kembali pada posisi semula. Jika Snackbar ditutup atau waktu habis,
tidak ada pemulihan dan baris tetap terhapus.

#check[Klik icon hapus. Dialog menampilkan judul catatan. Tekan *Hapus*: catatan
hilang dari daftar dan Snackbar *Catatan dihapus* muncul. Tekan *Urungkan*:
catatan kembali dengan ID yang sama. Ulangi dan tekan *Batal* pada dialog:
catatan tidak berubah.]

= 9. Menguji lapisan Room dan alur aplikasi

Test instrumented memakai database in-memory agar tidak mengganggu data aplikasi.
`NoteDaoTest` memasukkan dua catatan, membaca lewat `Flow`, mengubah satu
catatan, menghapus satu catatan, lalu mengembalikannya dengan id lama. Pola ini
memverifikasi operasi CRUD dan mekanisme undo pada lapisan data @android_testing.

#src("snippets/NoteDaoTest.kt")

Jalankan build, unit test, lint, dan test instrumented dari terminal proyek:

#codeblock(
  ```bash
  ./gradlew :app:assembleDebug :app:testDebugUnitTest :app:lintDebug
  ./gradlew :app:connectedDebugAndroidTest
  ```,
  file: "terminal",
)

Pada mesin pengembangan, keempat perintah berhasil. Build debug menghasilkan
`app-debug.apk`, unit test dan lint selesai tanpa error, dan dua test instrumented
lulus pada emulator API 37.

Alur manual juga diuji: menambah dua catatan, mengedit judul dan isi,
membatalkan edit, menghapus dengan konfirmasi, mengurungkan penghapusan, memutar
layar saat mode edit, lalu menutup dan membuka kembali aplikasi. Isi tabel
diperiksa dengan menarik `notes.db`, `notes.db-wal`, dan `notes.db-shm` melalui
`run-as`, lalu membacanya dengan SQLite.

#check[Kedua tes instrumented lulus. Data yang ditambahkan tetap ada setelah
aplikasi ditutup paksa dan dibuka kembali. Baris yang dihapus benar-benar hilang
dari tabel, dan baris yang di-undo kembali dengan id yang sama.]

= Hasil

Enam tangkapan layar berikut mengikuti urutan operasi: form tambah, daftar
setelah tambah, mode edit, daftar setelah edit, dialog konfirmasi hapus, dan
daftar setelah hapus beserta Snackbar. Semua diambil dari aplikasi yang berjalan
pada emulator API 37.

#align(center)[
  #grid(
    columns: (30%, 30%),
    gutter: 14pt,
    align: center,
    shot(
      "Gambar 1",
      "assets/screenshot-1-add-form.png",
      [Form tambah dengan judul dan isi catatan sebelum disimpan.],
      width: 100%,
    ),
    shot(
      "Gambar 2",
      "assets/screenshot-2-after-add.png",
      [Catatan baru muncul di bagian atas daftar setelah tombol *Tambah* ditekan.],
      width: 100%,
    ),
  )
]

#align(center)[
  #grid(
    columns: (30%, 30%),
    gutter: 14pt,
    align: center,
    shot(
      "Gambar 3",
      "assets/screenshot-3-edit-mode.png",
      [Mode edit inline dengan field judul, isi catatan, serta tombol Simpan dan Batal.],
      width: 100%,
    ),
    shot(
      "Gambar 4",
      "assets/screenshot-4-after-edit.png",
      [Judul dan isi catatan berubah setelah tombol Simpan ditekan.],
      width: 100%,
    ),
  )
]

#align(center)[
  #grid(
    columns: (30%, 30%),
    gutter: 14pt,
    align: center,
    shot(
      "Gambar 5",
      "assets/screenshot-5-delete-dialog.png",
      [Dialog konfirmasi sebelum catatan dihapus.],
      width: 100%,
    ),
    shot(
      "Gambar 6",
      "assets/screenshot-6-after-delete-undo.png",
      [Catatan hilang dari daftar dan Snackbar menawarkan aksi *Urungkan*.],
      width: 100%,
    ),
  )
]

= Penutup

Lapisan data aplikasi ini terdiri dari entity `Note`, DAO `NoteDao`, dan
`AppDatabase` di atas SQLite. Room memetakan tabel `notes`, memeriksa query saat
kompilasi, dan menghasilkan implementasi DAO; berkas database disimpan sebagai
`notes.db` di direktori privat aplikasi.

`NotesViewModel` menjadi penghubung antara Room dan Compose. Operasi tulis
berjalan di `viewModelScope` sebagai coroutine, sedangkan `getAll()`
mengembalikan `Flow` yang diubah menjadi `StateFlow` dengan `stateIn`. Setiap
perubahan tabel karena itu langsung sampai ke UI tanpa pemuatan ulang manual.

Di sisi tampilan, `LazyColumn` hanya menggambar item yang terlihat dan memakai
`key = id` agar posisi baris stabil. Form tambah, edit inline, dialog
konfirmasi, dan Snackbar undo semuanya mengirim event ke ViewModel; tidak ada
Composable yang mengakses database secara langsung. Alur data menjadi satu arah:
aksi pengguna, ViewModel, DAO, SQLite, lalu kembali ke Compose sebagai state.

Penghapusan memakai dialog konfirmasi. Jika pengguna memilih *Urungkan*, objek
yang dihapus disisipkan kembali sehingga id dan posisi barisnya pulih selama
Snackbar masih tampil.
