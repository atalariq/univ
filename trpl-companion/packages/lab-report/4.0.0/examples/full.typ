#import "@atalariq/lab-report:4.0.0": *

#show: report.with(
  font: ("Times New Roman",),
  font-size: 11pt,
  leading: 0.9em,
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  first-line-indent: 1.27cm,
  heading-numbering: "arabic",
  heading-align: center,
  header-left: [Lab Report],
  header-right: [Course],
  footer-center: context counter(page).display(),
  bib: bibliography("references.yaml"),
)

#cover(
  title: [Search, Filter, and Sorting],
  author: [Jane Doe],
  id: [25/000000/SV/00000],
  class: [B2],
  course: [Web Programming Practicum],
  lecturer: [Dr. John Doe],
  meeting: [11],
  logo: image("assets/logo.png", width: 6cm),
  institution: (
    "D-IV Software Engineering Technology",
    "Vocational School",
    "Universitas Gadjah Mada",
    "Yogyakarta",
    "2026",
  ),
)

#toc(break-page: true)
#tof(break-page: true)
#tot(break-page: true)

= Introduction

This example composes the components into a complete report. The cover,
outlines, body, and bibliography are all explicit; nothing is hidden in a
preset.

== Background

A report is easier to read when each section answers a question the reader
actually has. The components in this package only handle layout.

= Theory

== Query parameters

Query parameters are key-value pairs sent after the question mark in a URL.
Typst can format the explanation and the citation @typst.

= Results

== A code block

#codeblock(
  ```php
  <?php
  $projects = Project::query()
      ->published()
      ->paginate(9)
      ->withQueryString();
  ```,
  file: "ProjectController.php",
)

The block above uses codly 2.x with the `thesis` theme, line numbers, and a
file badge.

== A table

#tbl(
  caption: [Example data.],
  columns: (0.5fr, 2fr, 1fr),
  header: ([No.], [Project], [Category]),
  [1], [Sift], [Web],
  [2], [Journey], [Web],
)

== A figure

#img(
  image("assets/logo.png", width: 30%),
  caption: [The institution logo.],
)

= Conclusion

The package provides components, not a report skeleton. The caller decides
the structure and the labels.
