// Codelab base: Arial 11pt, 2.5cm margins, unnumbered left-aligned headings,
// centered page numbers, Zebraw code blocks.

#import "@atalariq/lab-report:5.0.0": report

#let codelab(
  font: ("Arial",),
  font-size: 11pt,
  leading: 0.65em,
  par-spacing: 1.2em,
  lang: "id",
  region: "id",
  margin: (x: 2.5cm, y: 2.5cm),
  heading-size: 16pt,
  footer-center: none,
  bib: none,
  bib-title: none,
  code-size: 9pt,
  body,
) = {
  show: report.with(
    font: font,
    font-size: font-size,
    leading: leading,
    par-spacing: par-spacing,
    lang: lang,
    region: region,
    margin: margin,
    heading-numbering: none,
    heading-align: left,
    heading-size: heading-size,
    code-size: code-size,
    code-padding: 4pt,
    page-number: true,
    footer-center: footer-center,
    bib: bib,
    bib-title: bib-title,
  )
  body
}
