// Codelab base: Arial 11pt, 2.5cm margins, unnumbered left-aligned headings,
// codly `clean` without line numbers.

#import "@atalariq/lab-report:0.4.0": report

#let codelab(
  font: ("Arial",),
  font-size: 11pt,
  leading: 0.65em,
  lang: "id",
  region: "id",
  margin: (x: 2.5cm, y: 2.5cm),
  heading-size: 16pt,
  footer-center: none,
  bib: none,
  bib-title: none,
  code-theme: "thesis",
  code-size: 9pt,
  body,
) = {
  show: report.with(
    font: font,
    font-size: font-size,
    leading: leading,
    lang: lang,
    region: region,
    margin: margin,
    heading-numbering: none,
    heading-align: left,
    heading-size: heading-size,
    code-theme: code-theme,
    code-size: code-size,
    code-padding: 4pt,
    code-numbering: "",
    footer-center: footer-center,
    bib: bib,
    bib-title: bib-title,
  )
  body
}
