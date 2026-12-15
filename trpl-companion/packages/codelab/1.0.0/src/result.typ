// Captioned result figure. `body` is content, e.g. `image("screen.png")`.

#import "@atalariq/lab-report:4.0.0": img

#let result(body, caption: none, ..args) = {
  img(body, caption: caption, supplement: [Gambar], ..args)
}
