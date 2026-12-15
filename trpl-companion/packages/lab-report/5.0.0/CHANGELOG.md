# Changelog — lab-report 5.0.0

- Default code engine is Zebraw 0.6.3: line numbers are PDF artifacts, rows are
  zebra, the file header and language label are plain, and there is no border.
- Codly 2.0 remains available as `codeblock(engine: "codly")`.
- Added `flow`, `dnode`, and `edge` diagram components on fletcher 0.6.0.
  Nodes use a fixed size so diagrams share the same visual weight.
- Page numbers are plain and centered by default (`page-number: true`).
- Cover resets the page counter so content starts at 1.
- Figure captions are not justified; table captions stay above.
- `toc`, `tof`, `tot` remain exported, but paper reports use TOC only unless a
  figure/table threshold justifies a list.
- `par-spacing` defaults to `0.65em`. Typst `0pt` collapses paragraph
  boundaries with Times New Roman; 0.65em is the practical minimum.
- Captions, table cells, and bibliography entries reset `first-line-indent` to
  `0pt`; the bibliography grid keeps a 1.2em row gap.
- Added `appendix-position` (`"before"` default for IEEE order; `"after"` for
  the local convention) and the `noindent` helper for equation continuations.
- Code blocks and diagrams use explicit above/below spacing, so a paper with
  compact paragraph spacing does not collide with a block.
