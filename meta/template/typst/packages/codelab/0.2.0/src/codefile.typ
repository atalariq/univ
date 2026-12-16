// Read a source file and render it with a short file badge. `read()` resolves
// relative to this module, so callers in another file pass a path value from
// their own file: codefile(path("src/MainActivity.kt"), file: "MainActivity.kt").
// A string source reads relative to this package (legacy only).

#import "@atalariq/lab-report:0.5.0": codeblock

#let codefile(source, file: none, lang: none, ..args) = {
  let text = read(source)
  let badge = if file != none {
    file
  } else if type(source) == str {
    source.split("/").last()
  } else { "source" }
  codeblock(text, file: badge, lang: lang, ..args)
}
