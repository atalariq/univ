# Slide patterns and deck profiles

Use this when choosing how a single idea should look, when adapting a deck to a
different venue, or when a draft slide is too dense. The default is the
minimal academic style in `assets/minimal-slides.typ`.

## Slide archetypes

Pick one archetype per slide. If a slide tries to be two, split it.

| Need | Archetype | Copy rule | Visual center |
|---|---|---|---|
| Open the talk | Cover | Short title, one-line promise, author/context | Nothing else; no logo grid |
| Change topic | Section divider | One word or short question | Whitespace, one accent label |
| Make an argument | Assertion + evidence | Claim title; at most 3 short labels | One chart, diagram, screenshot, photo, or output |
| Define a term | Definition / quote | One sentence; attribution if quoted | The sentence itself, set large |
| Explain code | Code explainer | One snippet of the relevant lines, one optional output/line | Full-width monospace block |
| Show a mechanism | Diagram | Labels are 1–3 words; arrows only for real flow | Full-width boxes/arrows or a clean SVG |
| Enumerate closed choices | Table | Few columns, short cells, one message | Table with light rules; no colored grid |
| Emphasize a result | Metric / big number | Number + unit + one-line meaning + source | One number at display size |
| Compare two options | Two-column comparison | Same rows for both sides; no prose walls | Two aligned columns with a dividing rule |
| Close | Takeaway / ask | One action or one conclusion | One line plus contact or next step |

### Assertion + evidence

The default for arguments and results. Write the conclusion as the title, then
show the evidence as the dominant element. Keep labels as annotations, not
paragraphs.

```typst
#slide(
  "Antrean memangkas waktu tunggu response",
  kicker: "HASIL",
)[
  - Notifikasi dipindahkan ke job.
  - Request hanya menunggu database.
  // Satu grafik/diagram/screenshot di sini, bukan tiga.
  #v(8pt)
  #text(size: 14pt, fill: muted)[Sumber: hasil pengukuran atau file yang dirujuk.]
]
```

If the evidence is a chart, show one relationship, label series directly, and
remove titles, gridlines, or legends that do not add meaning.

### Code explainer

One snippet, trimmed to the lines that support the slide's claim. Keep the
snippet readable from the back row; prefer 8–12 lines over a whole file. Use an
output line or caption to say what the snippet proves. Put the full file in the
repository or backup slides, not on the stage.

```typst
#slide(
  "Response selesai sebelum notifikasi terkirim",
  kicker: "KODE",
)[
  ```php
  $message = ContactMessage::create($validated);
  SendContactNotification::dispatch($message);
  return back()->with('success', 'Pesan terkirim.');
  ```
]
```

Highlight only one detail. A comment, a single colored token, or a one-line
caption is enough; do not color half the snippet.

### Diagram

Use native boxes and arrows for simple relationships; export a clean SVG from
a drawing tool for anything complex. Keep labels to 1–3 words and show only the
relationships the audience must remember. A diagram that needs a key is
probably two slides.

The starter's `node` and grid pattern shows the native-box recipe. Always give
the diagram a source or say that it is a schematic.

### Table

Tables are for closed enumerations, not for narrative. Remove vertical
borders, keep few rows and columns, and make the comparison obvious with
alignment or weight.

```typst
#slide("Tiga mode cache berbeda pada cakupannya", kicker: "TABEL")[
  #table(
    columns: (1fr, 1fr, 1fr),
    stroke: none,
    inset: (x: 6pt, y: 8pt),
    align: left + horizon,
    table.hline(stroke: 0.6pt + rgb("#9CA3AF")),
    [Mode], [Cakupan], [Risiko],
    table.hline(stroke: 0.4pt + rgb("#E5E7EB")),
    [Cache halaman], [Satu response], [Data basi],
    [Cache kategori], [Lintas user], [Sulit dibuang saat data berubah],
    [Tanpa cache], [Selalu segar], [Lebih lambat],
  )
]
```

If the table needs more than about five data rows, split it or move detail to a
handout.

### Statement, quote, and metric

- **Statement:** one sentence at display size, centered or left in a generous
  margin. No bullet list around it. Use it for the thesis, a turn in the
  argument, or a memorable closing line.
- **Quote:** keep it short, keep the author and year, and make the words the
  visual. Do not put a quote over a busy photo.
- **Metric:** one number, its unit, one line saying what it means, and a
  source. Never invent a number; if the source is weak, use a chart or omit the
  metric.

## Deck profiles

Choose the profile from the occasion; the counts are starting points, not
rules. The supporting sources and conflicts are in `references/evidence.md`.

| Profile | Typical time | Slides | Spine | Ending |
|---|---:|---:|---|---|
| Course demo / UAS | 5–15 min | 8–15 | Context → problem → what was built → evidence/demo → limits → takeaway | One takeaway or demo cue |
| Short pitch / demo day | 2.5–5 min | 5–7 | Purpose → problem → solution → why now → evidence/traction → ask | The ask or one-line purpose |
| Seminar / conference talk | 15–20 min | ~15–20 | Question → method → evidence → interpretation → limits → conclusion | One claim + source/contact |
| Lecture / tutorial | flexible | many small slides | Section divider → concept (2–5 bullets) → `Kode :` / `Diagram :` evidence → next | Next topic or exercise |

If the course has a storyboard or video script, treat each segment as a slide
cluster: one slide for the segment's claim and one or more evidence/demo slides.
Do not copy the narration onto the slide.

### PZN-style technical tutorial rhythm

Use this when the deck teaches a language, framework, or tool:

- Open each module with a bare section divider carrying the module name.
- Follow with a short concept slide of 2–5 bullets, then a `Kode : <topic>` or
  `Diagram : <topic>` slide that proves or shows the concept.
- Keep titles to 1–3 short noun phrases; one snippet or diagram per slide.
- Put a source URL on the slide when citing documentation or a claim.
- Seed later concepts briefly, then close with a short next-topics divider and
  list instead of a generic thank-you slide.

### CSSE-minimal academic talk

Use the starter template for this profile: white page, dark ink, one deep-blue
accent, a serif family, large diagrams, and short claims. Definition or quote
pages can carry one sentence alone; bullets stay under three short lines and
the diagram gets the remaining space. No logos, colored cards, or slide
footers beyond a page number.

## Pacing and revision moves

- Plan about **1–2 slides per speaking minute**; a pitch moves faster, a
  lecture can pause longer. If a slide takes more than a minute to explain, it
  is carrying too much.
- Count words and visible elements. A useful starting ceiling is 3 bullets,
  about 20 words of body copy, and about 6 visible elements. A full-width code
  block, diagram, table, or quote can replace bullets, but still show one
  object.
- **Reduce by changing the visual form**, not by shrinking type: turn a bullet
  list into a diagram, a paragraph into a chart, a long list into a table, or
  split the slide in two.
- When a draft is too long, cut in this order: decorative elements, repeated
  context, generic agenda, speaker notes accidentally pasted as bullets,
  secondary examples, then split what remains.
- Use `Kode :`, `Diagram :`, or a bare section title only when the visual is
  the idea. Do not use those labels as an excuse to dump a file or a screenshot
  that the audience cannot read.
- Keep citations on the slide when a number or claim needs proof. Put the full
  citation in the speaker notes or accompanying document if the slide only
  needs a short source line.
