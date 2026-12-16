// Code block component. Zebraw is the default: line numbers, zebra rows,
// plain file header, language label, no border. Codly remains available for
// projects that need richer syntax highlighting.

#import "@preview/zebraw:0.6.3": zebraw
#import "@preview/codly:2.0.0" as codly

#let _code-header(file, lang) = {
  if file == none and lang == none { none } else {
    grid(
      columns: (1fr, auto),
      align: (left, right),
      if file != none { text(size: 8pt, fill: luma(110), file) } else { [] },
      if lang != none { text(size: 8pt, fill: luma(120), lang) } else { [] },
    )
  }
}

#let codeblock(
  body,
  file: none,
  lang: none,
  numbering: true,
  caption: none,
  engine: "zebraw",
  breakable: false,
  ..args,
) = {
  let body = if type(body) == str {
    raw(body, lang: if lang != none { lang } else { "text" }, block: true)
  } else if type(body) == content and body.func() == raw and lang != none {
    raw(body.text, lang: lang, block: body.block)
  } else { body }
  let inferred-lang = if lang != none { lang } else if type(body) == content and body.func() == raw {
    body.at("lang", default: none)
  } else { none }
  let numbering = if file != none and file in ("terminal", "test output") { false } else { numbering }
  let content = if engine == "codly" {
    block(
      breakable: breakable,
      above: 0.8em,
      below: 0.8em,
      {
        if file != none {
          block(below: 2pt, text(size: 8pt, fill: luma(110), file))
        }
        codly.new(body, lang: lang, ..args)
      },
    )
  } else {
    block(
      breakable: breakable,
      above: 0.8em,
      below: 0.8em,
      zebraw(
        numbering: numbering,
        lang: false,
        header: _code-header(file, inferred-lang),
        comment-color: luma(245),
        background-color: (white, luma(247)),
        inset: (x: 5pt, y: 4pt),
        radius: 0pt,
        hanging-indent: true,
        numbering-font-args: (size: 7.5pt, fill: luma(120)),
        ..args,
        body,
      ),
    )
  }

  if caption == none {
    content
  } else {
    figure(content, caption: caption, supplement: [Kode])
  }
}
