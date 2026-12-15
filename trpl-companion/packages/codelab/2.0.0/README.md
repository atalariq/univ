# codelab 2.0.0

Codelab layout components for Indonesian Android/Kotlin lab reports. It builds
on `@atalariq/lab-report:5.0.0` with Zebraw code blocks and fletcher diagrams.

## Components

- `codelab` — base show rule: Arial 11pt, 2.5cm margins, unnumbered
  left-aligned headings, Zebraw code blocks, centered page number.
- `check` — a subtle “Periksa hasilnya” box.
- `codefile` — read a source file and render it with a short file badge.
- `result` — captioned result figure.
- `metadata` — grouped metadata table with gray group headers; identity is not
  stored here.
- `identity` — inline identity line below the subtitle.
- Re-exports `codeblock`, `img`, `tbl`, `dnode`, `flow`, and `edge` from
  `lab-report:5.0.0`.

## Usage

```typst
#import "@atalariq/codelab:2.0.0": *

#show: codelab.with()

#text(size: 24pt, weight: "bold")[Judul]

#identity("Nama Mahasiswa", "Kelas", "NIM")

#metadata((
  (title: "Aplikasi", rows: (
    [Nama project], [Counter Compose],
    [Bahasa dan antarmuka], [Kotlin dan Jetpack Compose],
  )),
  (title: "Build", rows: ([Minimum SDK], [API 24])),
))

= Sebelum mulai

...

= 1. Langkah pertama

#codeblock(
  ```kotlin
  val answer = 42
  ```,
  file: "MainActivity.kt",
)

#check[Hasil yang diharapkan.]
```

Code blocks use Zebraw: line numbers, light zebra, plain file header, no border.
Line numbers are PDF artifacts and do not enter a copied code selection.

## Example

See `examples/pppbd-p11.typ` and `examples/pppbd-p11.pdf`.


## Changelog

See `CHANGELOG.md`.
