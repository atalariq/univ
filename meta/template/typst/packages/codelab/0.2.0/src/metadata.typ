// Grouped metadata table for codelab headers. `groups` is an array of
// dictionaries: (title: "Aplikasi", rows: ([Nama project], [Notes App], ...)).
// Identity belongs below the title, not in this table.

#let metadata(groups) = table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 6pt, y: 4pt),
  align: (left, left),
  table.hline(stroke: 0.8pt),
  ..groups.map(group => (
    table.cell(
      colspan: 2,
      fill: luma(238),
      inset: (x: 6pt, y: 4pt),
    )[#text(weight: "bold", size: 9pt)[#group.title]],
    ..group.rows,
  )).flatten(),
  table.hline(stroke: 0.8pt),
)
