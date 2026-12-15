// Code block wrapper over codly 2.x. `file` is the badge; `lang` overrides
// the raw block's language. The wrapper is non-breakable by default, so the
// badge does not orphan at the bottom of a page. Pass `breakable: true` for a
// listing that is taller than the remaining page; the badge stays on the first
// page and the code continues without repeating it.

#import "@preview/codly:2.0.0" as codly

#let codeblock(
  body,
  file: none,
  lang: none,
  gutters: (),
  breakable: false,
  ..args,
) = {
  block(
    breakable: breakable,
    codly.new(body, file: file, lang: lang, gutters: gutters, ..args),
  )
}
