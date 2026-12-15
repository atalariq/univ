#import "@atalariq/lab-report:0.4.0": *

#show: report.with(
  font: ("Times New Roman",),
  font-size: 11pt,
  leading: 0.9em,
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  heading-numbering: "arabic",
  header-left: [Lab Report],
  header-right: [Course],
  footer-center: context counter(page).display(),
  bib: bibliography("references.yaml"),
)

= Introduction

This is a minimal example of `lab-report:0.4.0`. It shows the components
without a cover or outlines. See `full.typ` for a complete composition.

== A section

Body text with a citation @typst.

#codeblock(
  ```python
  print("hello")
  ```,
  file: "example.py",
)

#tbl(
  caption: [A small table.],
  columns: (1fr, 1fr),
  header: ([Name], [Value]),
  [Alpha], [1],
)

#img(
  image("assets/logo.png", width: 30%),
  caption: [The institution logo.],
)
