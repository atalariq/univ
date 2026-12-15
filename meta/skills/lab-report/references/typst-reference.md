# Typst Package Reference — lab-report 0.5.0

## Import

```typst
#import "@atalariq/lab-report:0.5.0": *
```

## Components

`report`, `cover`, `toc`, `tof`, `tot`, `codeblock`, `img`, `tbl`,
`appendix`.

Code blocks use Zebraw 0.6.3 (`@preview/zebraw:0.6.3`) by default;
Codly 2.0 is available as an optional engine. Diagrams use fletcher 0.6.0.

## `report`

Base show rule. It sets page, text, heading numbering, captions, code-block
styling, and the bibliography. It renders no cover and no outlines.
Header/footer are off by default.

```typst
#show: report.with(
  font: ("Times New Roman",),
  font-size: 11pt,
  leading: 0.9em,
  par-spacing: 0.65em,
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  first-line-indent: 17pt,
  heading-numbering: "bab",
  heading-align: center,
  page-number: true,
  code-size: 9pt,
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  appendix: appendix-content,
  appendix-position: "before",
)
```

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
| `header-left`, `header-right`, `footer-center` | `none` | Leave `none`; `page-number` controls the centered footer |
| `page-number` | `true` | Plain page number centered; cover is unnumbered |
| `code-theme` | `"clean"` | legacy Codly option; Zebraw ignores it |
| `code-size` | `10pt` | Code block font size; PPWL uses 9pt |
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

## `cover`

Compact academic cover. `institution` is an array of strings. `logo` must be
content, e.g. `image("assets/logo.png", width: 6cm)`.

## `toc`, `tof`, `tot`

```typst
#toc(title: [Daftar Isi])
// #tof dan #tot hanya jika entri >5
```

Each breaks the page after the outline by default. `toc` accepts `depth: 2`.

## `codeblock`

```typst
#codeblock(
  ```php
  <?php
  $projects = Project::query()->published()->paginate(9);
  ```,
  file: "ProjectController.php",
)
```

- `file` is the plain header shown at the top left. Keep it short; a long path
  can collide with the language label. Put the full path in the prose.
- `lang` overrides the raw block's language. The code font size is controlled
  by `report` (`code-size`).
- Zebraw shows line numbers by default; they are PDF artifacts and do not enter
  a copied code selection. Use `numbering: false` for terminal/test output.
- Paper-style uses Zebraw 8.5–9pt, zebra rows, no border, and line numbers.
- For PHP snippets, start with `<?php` so Typst's highlighter colours the
  block.
- For Blade snippets, use `lang: "html"` and a `.blade.php` file badge.
- The wrapper is non-breakable by default. Keep blocks under about 35–40 lines;
  split longer listings instead of forcing a page break.

## `img`

```typst
#img(
  image("assets/page.png", width: 80%),
  caption: [Hasil pencarian `laravel`.],
)
```

Pass content, not a path string. Caption is below the image. Use 70–80% width
for screenshots so two figures can share a page while remaining readable.

## `tbl`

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

## `appendix`

```typst
#let appendix-content = appendix(title: [Lampiran])[
  == Mise
  ...
]

#show: report.with(..., appendix: appendix-content)
```

The appendix is rendered before the bibliography when `appendix-position:
"before"` (IEEE order). Its headings are unnumbered.

## Paragraph spacing

`par-spacing` is the gap between consecutive paragraphs, not the line leading.
LaTeX's `\parskip 0pt` cannot be copied literally: in Typst 0.15 with Times New
Roman, `spacing: 0pt` makes the first line of the next paragraph overlap the
last line of the previous one. Use `0.65em`; it is visually close to zero and
keeps paragraph boundaries intact. Captions, table cells, and bibliography
entries are explicitly reset to `first-line-indent: 0pt`.

## Bibliography access dates

Hayagriva stores the access date inside the URL, not in a top-level field:

```yaml
url:
  value: "https://github.com/atalariq/ppwl-portfolio"
  date: 2026-11-18
```

`urldate:` is silently ignored, so the PDF shows no access date. The CSL
language follows the document `lang`: Indonesian reports produce
`Diakses: 18 November 2026. [Daring]. Tersedia pada: ...`; English reports
produce `Accessed: Nov. 18, 2026. [Online]. Available at: ...`.

## Heading levels and page breaks

- `=` chapter, `==` section, `===` subsection.
- `#pagebreak()` before `= Hasil dan Pembahasan` and `= Kesimpulan dan Saran`.
  TOC starts on its own page; TOF/TOT are optional under the >5 entry threshold.
- The bibliography is rendered by `report` with its own page break.
- The appendix is rendered before the bibliography (IEEE order).

## What not to do

- Do not use `full`, `minimal`, `CONTENT`, `col`, `code-figure`, or
  `#include-code`; they do not exist in 0.5.0.
- Do not use vendored zebraw or a second code engine outside `codeblock`.
- Do not force line numbers into a copied selection; Zebraw line numbers are
  PDF artifacts, so use `codeblock` rather than raw `codly`.
- Do not use grid tables; use the booktabs `tbl`.
- Do not add header text or “Codelab · x/y”; the page number is centered and plain.
- Do not write “Modul…”, “Latihan modul”, or a `module_pN` citation in the PDF.
  Keep module mapping in `NOTES.md`.
- Do not put long file paths in the code header; use the basename and put the
  full path in prose.
- Do not redefine `img`/`tbl` without aliasing the original. Use
  `img.with(...)` / `tbl.with(...)`.
- `meeting` is a string (`"11"`), not an integer.
- Escape `#` and `<` in prose when they would be parsed as Typst syntax.
