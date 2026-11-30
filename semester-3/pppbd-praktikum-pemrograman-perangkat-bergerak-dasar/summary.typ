#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 10pt, lang: "id")
#set par(leading: 0.72em, spacing: 0.55em, justify: true)
#set heading(numbering: none)
#set list(indent: 1em, body-indent: 0.35em, spacing: 0.25em)
#set table(inset: 2.2pt, stroke: 0.3pt + rgb("#d0d7de"))
#let blue = rgb("#1f5f8b")
#let amber = rgb("#9a6200")
#let red = rgb("#9b1c1c")
#let h(body) = block(above: 1.2em, below: 0.45em)[
  #text(size: 14pt, weight: "bold", fill: blue)[#body]
  #v(-0.25em)
  #line(length: 100%, stroke: 0.8pt + blue)
]
#let note(body) = block(fill: rgb("#eef5fb"), stroke: (left: 3pt + blue), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]
#let warn(body) = block(fill: rgb("#fff7e6"), stroke: (left: 3pt + amber), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]
#let danger(body) = block(fill: rgb("#fff1f0"), stroke: (left: 3pt + red), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]

#align(center)[
  #text(size: 21pt, weight: "bold", fill: blue)[Praktikum Pemrograman Perangkat Bergerak Dasar]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Rangkuman Konsep Satu Semester]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[Layout · Activity · Fragment · RecyclerView · Retrofit · Compose · Room]
]

#v(0.4em)

= Peta Android

#block(fill: rgb("#f7f9fc"), stroke: 0.5pt + rgb("#d0d7de"), inset: 10pt, radius: 2pt, width: 100%)[
  #text(size: 9.5pt)[*UI* → *Activity/Fragment* → *ViewModel* → *Repository* → *Retrofit/Room* → *State* → *Recomposition/RecyclerView*]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#555"))[
    Activity/Fragment mengatur lifecycle; ViewModel menyimpan state; repository memilih sumber data.
  ]
]

= 1. Layout XML

#table(
  columns: (auto, 1fr),
  [LinearLayout], [Urutan horizontal/vertikal; sederhana],
  [RelativeLayout], [Posisi relatif terhadap parent/sibling],
  [ConstraintLayout], [Constraint fleksibel, cocok untuk layout kompleks],
  [FrameLayout], [Tumpuk anak; sering untuk fragment container],
)

*ConstraintLayout:* setiap view butuh minimal satu constraint horizontal dan vertikal. `0dp` berarti match constraint, bukan match parent.

#warn[Layout XML bukan tempat logika. Jangan menaruh keputusan bisnis di layout.]

= 2. Activity dan Intent

```kotlin
val intent = Intent(this, DetailActivity::class.java)
intent.putExtra("id", noteId)
startActivity(intent)
```

- Explicit intent: komponen tujuan jelas.
- Implicit intent: aksi sistem, misalnya buka browser.
- Lifecycle: `onCreate`, `onStart`, `onResume`, `onPause`, `onStop`, `onDestroy`.
- Jangan menyimpan state besar di Activity; gunakan ViewModel/SavedState.

#danger[Intent extras bukan tempat data rahasia; data bisa dibaca komponen lain.]

= 3. Fragment dan navigation

- Fragment punya lifecycle sendiri dan harus ditempel ke host.
- `supportFragmentManager` + `commit`.
- Bottom navigation mengganti fragment, bukan menumpuk Activity.
- Navigation component mengelola back stack dan argument.

#warn[Jangan memegang referensi Activity di Fragment tanpa lifecycle-aware; memory leak.]

= 4. RecyclerView

```kotlin
adapter.submitList(notes)
```

- Adapter + ViewHolder + DiffUtil.
- `submitList` lebih aman daripada `notifyDataSetChanged`.
- Item click lewat lambda, bukan posisi mentah.
- Jangan melakukan query di `onBindViewHolder`.

#danger[Posisi item bisa berubah setelah update; gunakan ID stabil.]

= 5. Retrofit

```kotlin
interface ApiService {
  @GET("notes")
  suspend fun getNotes(): List<NoteDto>
}
```

- Base URL, converter, OkHttp client.
- `suspend` untuk coroutine.
- Error handling: HTTP error vs network error vs parsing error.
- Timeout dan retry terbatas.
- Jangan menaruh token di log.

#warn[Response API bukan model database. Pisahkan DTO dan entity.]

= 6. Jetpack Compose

```kotlin
@Composable
fun NoteList(state: NoteUiState, onClick: (Long) -> Unit) {
  LazyColumn {
    items(state.notes, key = { it.id }) { note ->
      NoteItem(note, onClick)
    }
  }
}
```

- Composable = fungsi UI; state mengalir ke bawah, event naik ke atas.
- `remember` untuk state lokal; `rememberSaveable` untuk state yang harus bertahan.
- `LazyColumn` untuk list besar.
- Recomposition harus murah; jangan membuat objek berat di composable.

#danger[State di Composable yang tidak di-hoist sulit diuji dan mudah hilang.]

= 7. ViewModel dan state

- ViewModel menyimpan state UI dan bertahan saat configuration change.
- `StateFlow`/`LiveData` untuk stream state.
- `collectAsStateWithLifecycle` di Compose.
- Jangan memanggil Android framework di ViewModel jika bisa dihindari.

#warn[ViewModel bukan tempat menyimpan context Activity.]

= 8. Room dan CRUD

```kotlin
@Entity(tableName = "notes")
data class NoteEntity(
  @PrimaryKey(autoGenerate = true) val id: Long = 0,
  val title: String,
  val body: String
)
```

- DAO: `@Insert`, `@Update`, `@Delete`, `@Query`.
- Database: `Room.databaseBuilder`.
- Migration wajib saat schema berubah; jangan `fallbackToDestructiveMigration` di produksi.
- Repository menggabungkan Room dan Retrofit.
- Unit test DAO dan ViewModel.

#danger[Query di main thread akan memblokir UI. Gunakan coroutine/Flow.]

= 9. Arsitektur praktis

#table(
  columns: (auto, 1fr),
  [UI], [Activity/Fragment/Compose],
  [ViewModel], [State + event],
  [Repository], [Sumber data: network, database, cache],
  [Data source], [Retrofit, Room],
)

#note[
  Untuk praktikum, arsitektur ini cukup. Jangan menambah layer yang tidak punya alasan.
]

= 10. Checklist proyek akhir

- Layout responsif dan tidak overflow.
- Activity/Fragment lifecycle aman.
- RecyclerView memakai DiffUtil.
- Retrofit punya error handling dan timeout.
- Compose memakai state hoisting.
- Room punya DAO, migration, dan test.
- ViewModel tidak menyimpan context.
- Tidak ada query di main thread.
- Laporan menyebut bukti build/test, bukan hanya screenshot.
- Video menjelaskan alur data, bukan hanya demo UI.

= 11. Jebakan

#danger[Query database di main thread.]
#danger[`notifyDataSetChanged` untuk semua perubahan.]
#danger[Menaruh logika di Adapter/Composable.]
#danger[Token/API key di source code.]
#danger[Migration destruktif di produksi.]
#danger[ViewModel memegang Activity context.]

= 12. Sumber

- Modul PPPBD: layout, Activity/Intent, tab/fragment, bottom navigation, RecyclerView, Retrofit, Compose, CRUD.
- Dokumentasi Android Developers.
- Catatan dan laporan praktikum PPPBD.
