// Read a source file and render it with a short file badge. The path is
// resolved relative to the calling file.

#import "@atalariq/lab-report:4.0.0": codeblock

#let codefile(path, file: none, lang: none, ..args) = {
  let source = read(path)
  let badge = if file != none { file } else { path.split("/").last() }
  codeblock(source, file: badge, lang: lang, ..args)
}
