# lab-report 5.0.0

Component-based Typst template for Indonesian academic lab reports. It
provides layout pieces only: `report`, `cover`, `toc`, `tof`, `tot`,
`codeblock`, `img`, `tbl`, and `appendix`. There are no `full`/`minimal`
presets and no hardcoded institution or report structure.

Code blocks use [Zebraw 0.6.3](https://typst.app/universe/package/zebraw)
(`@preview/zebraw:0.6.3`) by default; Codly 2.x remains available through
`codeblock(engine: "codly")`. Diagrams use fletcher 0.6.0 through `flow` and
`dnode`.

## Import

```typst
#import "@atalariq/lab-report:5.0.0": *
```

## Minimal usage

```typst
#import "@atalariq/lab-report:5.0.0": *

#let labels = (
  cover-title: "LAPORAN PERTEMUAN",
  meeting: "Pertemuan",
  prepared-by: "Disusun Oleh:",
  name: "Nama",
  id: "NIM",
  class: "Kelas",
  lecturer: "Dosen Pengampu",
  toc: "Daftar Isi",
  tof: "Daftar Gambar",
  tot: "Daftar Tabel",
  figure: "Gambar",
  table: "Tabel",
  bibliography: "Daftar Pustaka",
  appendix: "Lampiran",
)

#let fig = img.with(supplement: [Gambar])
#let tab = tbl.with(supplement: [Tabel])

#show: report.with(
  font: ("Times New Roman",),
  font-size: 11pt,
  leading: 0.9em,
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  first-line-indent: 17pt,
  par-spacing: 0.65em,
  heading-numbering: "bab",
  heading-align: center,
  page-number: true,
  code-size: 9pt,
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  labels: labels,
)

#cover(
  title: [Search, Filter, dan Sorting],
  author: [Jane Doe],
  id: [25/000000/SV/00000],
  class: [B2],
  course: [Praktikum Pemrograman Web Lanjutan],
  course-code: [PPWL],
  lecturer: [Dr. John Doe],
  meeting: [11],
  logo: image("assets/logo.png", width: 6cm),
  institution: (
    "D-IV Teknologi Rekayasa Perangkat Lunak",
    "Departemen Teknik Elektro dan Informatika",
    "Sekolah Vokasi",
    "Universitas Gadjah Mada",
    "Yogyakarta",
  ),
  year: 2026,
  labels: labels,
)

#toc(title: labels.toc)

= Pendahuluan

== Latar Belakang

Tulis isi laporan di sini.
```

## Components

### `report`

Base show rule. It sets page size, margins, font, line spacing, heading
numbering, captions, code-block styling, and the bibliography. It renders
no cover and no outlines. Header/footer are off by default.

| Parameter | Default | Notes |
|---|---|---|
| `font` | Times New Roman, New Computer Modern | Font fallback list |
| `mono-font` | DejaVu Sans Mono, Fira Code, Courier New | Code font |
| `font-size` | `11pt` | Body size |
| `leading` | `0.9em` | Close to 1.5 spacing |
| `lang`, `region` | `en`, `us` | Text language |
| `paper` | `a4` | Page size |
| `margin` | `(left: 3cm, right: 2cm, top: 2cm, bottom: 2cm)` | Page margins |
| `justify` | `true` | Justified body |
| `first-line-indent` | `0pt` | `17pt` for paper (≈0.6 cm); `1em` for a strict IEEE article; `1.27cm` only if the rubric requires it |
| `par-spacing` | `0.65em` | Paragraph gap; `0pt` overlaps with Times New Roman |
| `heading-numbering` | `"arabic"` | `"bab"`, `"alpha"`, `"arabic"`, `none` |
| `heading-align` | `center` | Level-1 alignment |
| `heading-size` | `20pt` | Level-1 size |
| `page-number` | `true` | Plain page number centered; cover is unnumbered |
| `header-left`, `header-right`, `footer-center` | `none` | Header/footer content; leave `none` for paper-style |
| `code-theme` | `"clean"` | legacy Codly option; Zebraw ignores it |
| `code-size` | `10pt` | Code block font size |
| `code-numbering` | `"1."` | legacy Codly option; Zebraw uses `numbering` |
| `code-padding` | `6pt` | legacy code padding |
| `code-radius` | `4pt` | legacy code radius |
| `bib` | `none` | `bibliography(...)` content |
| `bib-title` | `none` | Defaults to the `bibliography` label |
| `bib-style` | `"ieee"` | Any Typst bibliography style |
| `bib-full` | `false` | Include uncited entries |
| `bib-pagebreak` | `true` | Start the bibliography on a new page |
| `appendix` | `none` | Content passed to the appendix component |
| `appendix-position` | `"before"` | `"before"` for IEEE order; `"after"` for the local convention |
| `labels` | `(:)` | Override English labels |

### `cover`

Compact academic cover. `institution` is an array of strings. `logo` must be
content, e.g. `image("assets/logo.png", width: 6cm)`.

### `toc`, `tof`, `tot`

Outlines with `break-page: true` by default. Pass `title` to localize the
heading. `toc` accepts `depth` (default `2`).

### `codeblock`

```typst
#codeblock(
  ```php
  <?php
  Schema::table('projects', function (Blueprint $table) {
      $table->string('short_description')->nullable();
  });
  ```,
  file: "add_detail_columns_to_projects_table.php",
)
```

- `file` is the plain header shown at the top left. Keep it short; a long path
  can collide with the language label. Put the full path in the prose.
- `lang` overrides the raw block's language. The code font size is controlled
  by `report` (`code-size`).
- `breakable` defaults to `false`. Keep a block under about 35–40 lines; split
  a longer listing instead of forcing a page break.
- For PHP snippets, start with `<?php` so Typst's highlighter colours the
  block.
- For Blade snippets, use `lang: "html"` and a `.blade.php` file badge.

### `img`

```typst
#img(
  image("assets/page.png", width: 80%),
  caption: [Hasil pencarian `laravel`.],
)
```

Pass content, not a path string. Caption is below the image.

### `tbl`

```typst
#tbl(
  caption: [Data uji.],
  columns: (0.5fr, 2fr, 1fr),
  header: ([No.], [Proyek], [Kategori]),
  [1], [Sift], [Web],
)
```

Booktabs style: three horizontal rules, no vertical lines, bold header. The
caption is above the table and uses `": "` as the separator. Avoid long
identifiers in narrow columns.

### `appendix`

```typst
#let appendix-content = appendix(title: [Lampiran])[
  == Mise
  ...
]

#show: report.with(..., appendix: appendix-content)
```

The appendix is rendered before the bibliography when `appendix-position:
"before"` (IEEE order). Its headings are unnumbered.

## Examples

Compiled previews: [`examples/full.pdf`](examples/full.pdf),
[`examples/minimal.pdf`](examples/minimal.pdf),
[`examples/ppwl.pdf`](examples/ppwl.pdf).

## Differences from 3.0.0

- Zebraw 0.6.3 is the default code engine; Codly 2.0 remains optional. No
  `vendor/` directory.
- Compact academic cover instead of the spaced 4.0.0 layout.
- Header/footer off by default.
- Booktabs tables with a `header` parameter.
- `appendix` component with `appendix-position`; IEEE order (appendix before
  bibliography) is the default, `"after"` is available for local conventions.
- Figure/table captions use `": "`.
- No `full`, `minimal`, `CONTENT`, `col`, `code-figure`, or `_require`.

The 3.0.0 package remains available for older reports.


## Changelog

See `CHANGELOG.md`.
