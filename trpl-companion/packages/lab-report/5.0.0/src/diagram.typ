// Uniform flow diagrams on top of fletcher. Node size is fixed so every
// diagram has the same visual weight; the outer block always spans the text
// column and centers the diagram.

#import "@preview/fletcher:0.6.0": diagram, node, edge

#let ink = rgb("#1f3a5f")
#let soft = rgb("#eef3fb")
#let node-width = 3.6cm
#let node-height = 1.6cm

#let dnode(pos, body, sub: none) = node(
  pos,
  align(center, {
    text(size: 8.5pt, weight: "bold", body)
    if sub != none {
      linebreak()
      text(size: 7.5pt, fill: luma(70), sub)
    }
  }),
  width: node-width,
  height: node-height,
  fill: soft,
  stroke: 0.6pt + ink,
  corner-radius: 3pt,
)

#let flow(..args) = block(
  width: 100%,
  above: 0.8em,
  below: 0.8em,
  align(center, diagram(
    spacing: (1.2em, 1.2em),
    node-stroke: 0.6pt + ink,
    node-fill: soft,
    ..args,
  )),
)
