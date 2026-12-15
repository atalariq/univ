#import "@atalariq/codelab:0.2.0": *

#show: codelab.with()

#text(size: 21pt, weight: "bold")[Jetpack Compose dan State]
#text(size: 13pt, fill: luma(90))[Codelab: Counter]
#identity("Nama Mahasiswa", "Kelas", "NIM")

#metadata((
  (title: "Aplikasi", rows: (
    [Nama project], [Counter Compose],
    [Bahasa dan UI], [Kotlin dan Jetpack Compose, Material 3],
  )),
  (title: "Build", rows: (
    [Minimum SDK], [API 24],
    [Compile / target SDK], [API 37 / API 37],
  )),
  (title: "Repository", rows: (
    [URL], [#link("https://github.com/atalariq/pppbd-p11")],
  )),
))

= Sebelum mulai

Codelab ini menambahkan layar data diri ke aplikasi counter. Tombol *ABOUT ME*
membuka `MyDataScreen`, tempat pengguna mengisi nama dan umur.

#flow(
  dnode((0, 0), [Counter], sub: [Compose state]),
  edge((0, 0), (1, 0), "-|>"),
  dnode((1, 0), [MyDataScreen], sub: [form nama + umur]),
  edge((1, 0), (2, 0), "-|>"),
  dnode((2, 0), [Ringkasan], sub: [state yang sama]),
)

= 1. Menambahkan tombol ABOUT ME

Tambahkan tombol di bawah tombol Reset pada `MainActivity.kt`.

#codeblock(
  ```kotlin
  Button(onClick = { navController.navigate("my-data") }) {
      Text("ABOUT ME")
  }
  ```,
  file: "MainActivity.kt",
  lang: "kotlin",
)

#check[Tombol ABOUT ME tampil dan membuka layar data diri.]

= 2. Membuat MyDataScreen

Form memakai dua `OutlinedTextField`; ringkasan membaca state yang sama.

#codeblock(
  ```kotlin
  var name by rememberSaveable { mutableStateOf("") }
  var age by rememberSaveable { mutableStateOf("") }

  Text("Nama saya ${name} dan umur saya ${age}, Salam kenal!")
  ```,
  file: "MyDataScreen.kt",
  lang: "kotlin",
)

#check[Ringkasan berubah saat nama atau umur diisi.]

= Penutup

Layar ini menghubungkan state Compose dengan navigasi dan form. Nilai nama dan
umur disimpan dengan `rememberSaveable`; pada aplikasi yang lebih besar, state
yang sama dapat dipindahkan ke `ViewModel`.
