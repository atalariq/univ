# codelab 1.0.0

Codelab layout components for Indonesian Android/Kotlin lab reports. It builds
on `@atalariq/lab-report:4.0.0` and codly `clean`.

## Components

- `codelab` — base show rule: Arial 11pt, 2.5cm margins, unnumbered
  left-aligned headings, codly `clean` 9pt, optional footer.
- `check` — a subtle “Periksa hasilnya” box.
- `codefile` — read a source file and render it with a short file badge.
- `result` — captioned result figure.
- `metadata` — two-column metadata table.
- Re-exports `codeblock`, `img`, and `tbl` from `lab-report:4.0.0`.

## Usage

```typst
#import "@atalariq/codelab:1.0.0": *

#show: codelab.with(
  footer-center: context align(
    right,
    text(size: 9pt, fill: luma(100))[Codelab · #counter(page).display("1 / 1", both: true)],
  ),
)

#text(size: 24pt, weight: "bold")[Judul]

#metadata(
  [Nama project], [Counter Compose],
  [Bahasa dan antarmuka], [Kotlin dan Jetpack Compose],
  [Minimum SDK], [API 24],
)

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

Code blocks use codly `clean`: no border, no line numbers, 9pt. The reader can
select the code without selecting line numbers.

## Example

See `examples/pppbd-p11.typ` and `examples/pppbd-p11.pdf`.
