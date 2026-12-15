// Base document setup: page, text, headings, captions, code blocks, and
// bibliography. It renders no cover and no outline.

#import "labels.typ": _labels

#let report(
  font: ("Times New Roman", "New Computer Modern"),
  mono-font: ("DejaVu Sans Mono", "Fira Code", "Courier New"),
  font-size: 11pt,
  leading: 0.9em,
  par-spacing: 0.65em,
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
  page-number: true,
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
  appendix-position: "before",
  labels: (:),
  body,
) = {
  let labels = _labels(labels)
  let page-footer = if footer-center != none { footer-center } else if page-number {
    context align(center, text(size: 9pt, fill: luma(110))[#counter(page).display()])
  } else { none }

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
      if page-footer != none {
        set text(size: 9pt)
        align(center, page-footer)
      }
    },
  )

  set text(font: font, size: font-size, lang: lang, region: region)
  set par(
    justify: justify,
    leading: leading,
    spacing: par-spacing,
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
  show figure.caption: set par(justify: false, first-line-indent: 0pt)
  show figure.caption: set figure.caption(separator: ": ")
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: bottom)

  // Table cells and bibliography entries are not body paragraphs; they must
  // not inherit the first-line indent.
  show table.cell: set par(first-line-indent: 0pt)
  // A zero body paragraph spacing collapses the bibliography grid rows.
  show bibliography: set par(first-line-indent: 0pt, spacing: 1.2em)

  show raw: set text(font: mono-font, size: code-size)
  show raw.where(block: true): set text(size: code-size)

  set bibliography(style: bib-style, title: none, full: bib-full)

  body

  if appendix != none and appendix-position == "before" {
    appendix
  }

  if bib != none {
    if bib-pagebreak { pagebreak() }
    heading(level: 1, numbering: none)[
      #if bib-title != none { bib-title } else { labels.bibliography }
    ]
    set text(size: 0.85em)
    bib
  }

  if appendix != none and appendix-position == "after" {
    appendix
  }
}
