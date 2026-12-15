// Inline identity below the title/subtitle, e.g.
// Atalariq Barra Hadinugraha - B2 - 25/557554/SV/26192

#let identity(name, class, id) = text(
  size: 10pt,
  fill: luma(85),
  [#name - #class - #id],
)
