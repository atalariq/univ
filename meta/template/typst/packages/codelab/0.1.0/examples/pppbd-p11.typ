#import "@atalariq/codelab:0.1.0": *

#show: codelab.with(
  footer-center: context align(
    right,
    text(size: 9pt, fill: luma(100))[Codelab · #counter(page).display("1 / 1", both: true)],
  ),
)

#text(size: 24pt, weight: "bold")[Jetpack Compose dan State]

#text(size: 16pt, fill: luma(100))[Codelab: Counter]

#metadata(
  [Nama project], [Counter Compose],
  [Bahasa dan antarmuka], [Kotlin dan Jetpack Compose],
  [Minimum SDK], [API 24],
  [Repository], [#link("https://github.com/atalariq/pppbd-p11")],
)

= Sebelum mulai

Codelab ini menambahkan layar data diri ke aplikasi counter. Tombol *ABOUT ME*
membuka `MyDataScreen`, tempat pengguna mengisi nama dan umur. Ringkasan di
bawah form berubah mengikuti state yang disimpan.

= 1. Tambahkan tombol ABOUT ME

Buka `MainActivity.kt` dan tambahkan tombol di bawah `Reset`. Tombol memanggil
navigasi ke `MyDataScreen`.

#codeblock(
  ```kotlin
  Button(onClick = { navController.navigate("my-data") }) {
      Text("ABOUT ME")
  }
  ```,
  file: "MainActivity.kt",
)

#check[Tombol ABOUT ME tampil di bawah tombol Reset dan dapat diklik.]

= 2. Buat MyDataScreen

Buat composable `MyDataScreen` dengan dua `OutlinedTextField` dan satu
`Text` untuk ringkasan. Simpan nama dan umur dalam `rememberSaveable` atau
`ViewModel`.

#codeblock(
  ```kotlin
  var name by rememberSaveable { mutableStateOf("") }
  var age by rememberSaveable { mutableStateOf("") }

  Text("Nama saya \"$name\" dan umur saya \"$age\", Salam kenal!")
  ```,
  file: "MyDataScreen.kt",
)

#check[Ringkasan berubah saat nama atau umur diisi.]

= Ringkasan penugasan

+ Tombol ABOUT ME membuka `MyDataScreen`.
+ Form nama dan umur memakai state atau `ViewModel`.
+ Ringkasan menampilkan nama dan umur yang diisi.
+ Screenshot `MyDataScreen` disertakan.
+ Perbedaan XML dan Jetpack Compose dijelaskan.

= Batas hasil praktikum

Contoh ini hanya kerangka. Isi langkah, kode, dan screenshot dengan hasil
implementasi yang benar-benar dijalankan.
