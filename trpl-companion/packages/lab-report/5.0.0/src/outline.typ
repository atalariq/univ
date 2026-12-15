// Outlines: table of contents, list of figures, list of tables.

#import "labels.typ": default-labels

#let _outline(title, target: none, break-page: true, depth: none) = {
  show outline: it => {
    show heading: set align(center)
    it
  }
  set outline.entry(fill: repeat([.], gap: 0.15em))
  show outline.entry: set block(above: 1.1em)
  show outline.entry: it => link(
    it.element.location(),
    it.indented(it.prefix(), it.inner()),
  )
  if target != none {
    if depth != none {
      outline(title: title, target: target, depth: depth)
    } else {
      outline(title: title, target: target)
    }
  } else {
    if depth != none {
      outline(title: title, depth: depth)
    } else {
      outline(title: title)
    }
  }
  if break-page { pagebreak() }
}

#let toc(title: default-labels.toc, break-page: true, depth: 2) = {
  _outline(title, break-page: break-page, depth: depth)
}

#let tof(title: default-labels.tof, break-page: true) = {
  _outline(title, target: figure.where(kind: image), break-page: break-page)
}

#let tot(title: default-labels.tot, break-page: true) = {
  _outline(title, target: figure.where(kind: table), break-page: break-page)
}
