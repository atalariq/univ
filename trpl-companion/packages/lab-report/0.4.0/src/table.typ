// Booktabs-style table: three horizontal rules, no vertical lines, bold
// header. `header` is an array of header cells; body cells are positional.

#let tbl(
  caption: none,
  columns: auto,
  header: (),
  align: auto,
  inset: (x: 5pt, y: 3pt),
  size: 10pt,
  supplement: [Table],
  ..args,
) = {
  let header-cells = header.map(cell => text(weight: "bold", cell))
  let header-args = if header-cells.len() > 0 {
    (table.header(..header-cells), table.hline(stroke: 0.4pt))
  } else {
    ()
  }
  figure(
    kind: table,
    caption: caption,
    supplement: supplement,
    text(
      size: size,
      table(
        columns: columns,
        stroke: none,
        inset: inset,
        align: align,
        table.hline(stroke: 0.8pt),
        ..header-args,
        ..args,
        table.hline(stroke: 0.8pt),
      ),
    ),
  )
}
