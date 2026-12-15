// Appendix: a page break, an unnumbered heading, and unnumbered subsections.
// It is rendered after the bibliography by `report`.

#import "labels.typ": default-labels

#let appendix(body, title: default-labels.appendix, break-page: true) = {
  if break-page { pagebreak() }
  heading(level: 1, numbering: none)[#title]
  [
    #set heading(numbering: none)
    #body
  ]
}
