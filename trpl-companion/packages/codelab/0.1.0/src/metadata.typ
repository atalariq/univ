// Two-column metadata table for the codelab header. Pass label/value cells
// positionally: [Label], [Value], [Label], [Value], ...

#let metadata(..cells) = {
  table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    align: (left, left),
    ..cells,
  )
}
