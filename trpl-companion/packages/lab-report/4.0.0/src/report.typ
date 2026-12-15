// Base document setup: page, text, headings, captions, code blocks, and
// bibliography. It renders no cover and no outline.

#import "@preview/codly:2.0.0" as codly
#import "labels.typ": _labels

#let report(
  font: ("Times New Roman", "New Computer Modern"),
  mono-font: ("DejaVu Sans Mono", "Fira Code", "Courier New"),
  font-size: 11pt,
  leading: 0.9em,
  lang: "en",
  region: "us",
  paper: "a4",
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  justify: true,
  first-line-indent: 0pt,
  heading-numbering: "arabic",
  heading-align: center,
  heading-size: 20pt,
  header-left: none,
  header-right: none,
  footer-center: none,
  code-theme: "clean",
  code-size: 10pt,
  code-numbering: "1.",
  code-padding: 6pt,
  code-radius: 4pt,
  bib: none,
  bib-title: none,
  bib-style: "ieee",
  bib-full: false,
  bib-pagebreak: true,
  appendix: none,
  labels: (:),
  body,
) = {
  let labels = _labels(labels)

  set page(
    paper: paper,
    margin: margin,
    header: context {
      if counter(page).get().first() > 1 and (
        header-left != none or header-right != none
      ) {
        set text(size: 9pt)
        grid(
          columns: (1fr, 1fr),
          align: (left, right),
          header-left,
          header-right,
        )
        v(-0.4em)
        line(length: 100%, stroke: 0.5pt + luma(180))
      }
    },
    footer: context {
      if counter(page).get().first() > 1 and footer-center != none {
        set text(size: 9pt)
        align(center, footer-center)
      }
    },
  )

  set text(font: font, size: font-size, lang: lang, region: region)
  set par(
    justify: justify,
    leading: leading,
    first-line-indent: (amount: first-line-indent, all: true),
  )

  set heading(numbering: if heading-numbering == none {
    none
  } else {
    (..nums) => {
      let nums = nums.pos()
      if nums.len() == 1 {
        if heading-numbering == "bab" {
          "Bab " + numbering("1", nums.at(0)) + "."
        } else if heading-numbering == "alpha" {
          numbering("A.", nums.at(0))
        } else {
          numbering("1.", nums.at(0))
        }
      } else if nums.len() == 2 {
        numbering("1.1", ..nums)
      } else if nums.len() == 3 {
        numbering("1.1.1", ..nums)
      } else {
        numbering("1.1.1.1", ..nums)
      }
    }
  })

  show heading.where(level: 1): set align(heading-align)
  show heading.where(level: 1): set text(size: heading-size, weight: "bold")
  show heading.where(level: 2): set text(size: 13pt, weight: "bold")
  show heading.where(level: 3): set text(
    size: font-size,
    weight: "bold",
    style: "italic",
  )
  show heading: set block(above: 1.2em, below: 0.7em)

  show figure.caption: set text(size: 10pt)
  show figure.caption: set figure.caption(separator: ": ")
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: bottom)

  show raw: set text(font: mono-font, size: code-size)
  show raw.where(block: true): set text(size: code-size)

  show: codly.theme(code-theme)
  show: codly.set_(padding: code-padding, radius: code-radius)
  show: codly.line-set_(fill: none)
  show: codly.number-set_(numbering: code-numbering)

  set bibliography(style: bib-style, title: none, full: bib-full)

  body

  if bib != none {
    if bib-pagebreak { pagebreak() }
    heading(level: 1, numbering: none)[
      #if bib-title != none { bib-title } else { labels.bibliography }
    ]
    set text(size: 0.85em)
    bib
  }

  if appendix != none {
    appendix
  }
}
