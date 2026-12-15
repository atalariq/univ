// Subtle check box for a codelab step. This is a convention, not a decorative
// callout: it states what the reader should see after the step.

#let check(body) = block(
  inset: 9pt,
  fill: luma(247),
  stroke: (left: 2pt + rgb("2457a7")),
  width: 100%,
)[*Periksa hasilnya.* #body]
