// Minimal 16:9 slide starter for the Kuliah repo.
// Copy this file to the target deck path (for example pxx-uas/slides.typ),
// then replace the sample slides. Keep one idea per slide and one visual.
// Compile: typst compile slides.typ dist/<deck>.pdf

// --- Deck settings ---------------------------------------------------------
#let accent = rgb("#0F4C91")
#let ink = rgb("#111111")
#let muted = rgb("#6B7280")
#let rule = rgb("#E5E7EB")
#let code-fill = rgb("#F8FAFC")

#set page(
  paper: "presentation-16-9",
  margin: (x: 1.55cm, y: 1.25cm),
  fill: white,
  footer: context {
    let p = counter(page).get().first()
    if p > 1 {
      align(right, text(size: 9pt, fill: muted)[#p])
    }
  },
)
#set text(font: "New Computer Modern", size: 20pt, fill: ink, lang: "id")
#set par(leading: 0.85em, spacing: 0.8em)
#set list(marker: [•], indent: 0pt, body-indent: 0.55em, spacing: 0.55em)
#set heading(numbering: none)
#show heading.where(level: 2): it => {
  set text(size: 30pt, weight: "bold", fill: ink)
  block(width: 100%, below: 11pt, it)
}
#show raw: set text(font: "New Computer Modern Mono", size: 0.86em)
#show raw.where(block: true): it => block(
  width: 100%,
  fill: code-fill,
  stroke: (left: 2pt + accent, rest: 0.5pt + rule),
  inset: (x: 12pt, y: 10pt),
  radius: 0pt,
  it,
)

// --- Slide vocabulary ------------------------------------------------------
#let slide(title, body, kicker: none, source: none) = {
  pagebreak(weak: true)
  if kicker != none {
    text(size: 10pt, weight: "bold", fill: accent, kicker)
    v(2pt)
  }
  heading(level: 2, title)
  body
  if source != none {
    v(8pt)
    text(size: 10pt, fill: muted, source)
  }
}

#let cover(title, subtitle: none, author: none, detail: none) = {
  pagebreak(weak: true)
  v(1fr)
  text(size: 44pt, weight: "bold", fill: ink, title)
  if subtitle != none {
    v(7pt)
    text(size: 21pt, fill: muted, subtitle)
  }
  v(1fr)
  if author != none { text(size: 15pt, weight: "bold", author) }
  if detail != none {
    v(2pt)
    text(size: 13pt, fill: muted, detail)
  }
}

#let section(title, note: none) = {
  pagebreak(weak: true)
  v(1fr)
  text(size: 42pt, weight: "bold", fill: ink, title)
  if note != none {
    v(5pt)
    text(size: 15pt, fill: muted, note)
  }
  v(1fr)
}

#let statement(body, attribution: none) = {
  pagebreak(weak: true)
  v(1fr)
  block(width: 92%)[#text(size: 34pt, weight: "bold", fill: ink, body)]
  if attribution != none {
    v(10pt)
    text(size: 14pt, fill: muted, attribution)
  }
  v(1fr)
}

#let node(label) = block(
  width: 100%,
  height: 2.8cm,
  stroke: 0.7pt + rule,
  inset: 10pt,
  radius: 0pt,
)[#align(center + horizon, text(size: 16pt, weight: "bold", label))]

// --- Sample deck: replace everything below ---------------------------------
#cover(
  "Respons cepat, notifikasi menyusul",
  subtitle: "Memindahkan pekerjaan lambat ke antrean",
  author: "Nama · NIM · Kelas",
  detail: "Mata kuliah · 2026",
)

#section(
  "Masalah",
  note: "Notifikasi tidak perlu memblokir halaman.",
)

#slide(
  "Pekerjaan lambat berjalan di luar request",
  kicker: "Satu gagasan",
)[
  #grid(
    columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
    column-gutter: 10pt,
    node[Request],
    align(center + horizon, text(size: 22pt, fill: accent)[→]),
    node[Controller],
    align(center + horizon, text(size: 22pt, fill: accent)[→]),
    node[Job],
    align(center + horizon, text(size: 22pt, fill: accent)[→]),
    node[Worker],
  )
  #v(10pt)
  #text(size: 15pt, fill: muted)[Response dikirim lebih dulu; worker memproses job di belakang.]
]

#slide(
  "Response selesai sebelum notifikasi terkirim",
  kicker: "Kode",
)[
  ```php
  $message = ContactMessage::create($validated);
  SendContactNotification::dispatch($message);

  return back()->with('success', 'Pesan terkirim.');
  ```
  #v(8pt)
  #text(size: 15pt, fill: muted)[Satu snippet, satu hal yang ingin ditunjukkan.]
]

#statement(
  [Satu slide, satu gagasan.],
  attribution: "Jika perlu dua bukti, pakai dua slide.",
)
