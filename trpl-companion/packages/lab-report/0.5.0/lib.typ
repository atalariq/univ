// @atalariq/lab-report 0.5.0 — component-based entrypoint.
//
// Components: report, cover, toc, tof, tot, codeblock, img, tbl, appendix,
// diagram. Code blocks use Zebraw by default; Codly is an optional engine.

#import "src/labels.typ": default-labels
#import "src/report.typ": report
#import "src/cover.typ": cover
#import "src/outline.typ": toc, tof, tot
#import "src/codeblock.typ": codeblock
#import "src/diagram.typ": dnode, flow, edge
#import "src/figure.typ": img
#import "src/table.typ": tbl
#import "src/appendix.typ": appendix

// Continuation of a paragraph after display math. Typst ends the paragraph at
// a block equation, so the following text needs an explicit unindented start.
#let noindent(body) = {
  set par(first-line-indent: 0pt)
  body
}
