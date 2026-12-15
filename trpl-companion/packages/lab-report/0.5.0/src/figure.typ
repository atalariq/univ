// Captioned image figure. `body` is content, e.g. `image("a.png")`.

#let img(body, caption: none, supplement: [Figure], ..args) = {
  figure(
    kind: image,
    caption: caption,
    supplement: supplement,
    ..args,
    body,
  )
}
