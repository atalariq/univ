---
name: make-slides
license: MIT
description: >-
  Builds, designs, and trims minimalist presentation slides and pitch decks as
  Typst decks. Use for "buatkan slide", "bikin presentasi", "make a presentation",
  "create slides", slide deck, presentasi UAS/UTS, seminar, demo produk, pitch
  deck, or trimming an existing deck to one idea per slide with visual evidence.
  Not for fixing Typst syntax or compile errors (even in slide.typ — use typst),
  cheatsheets (use make-cheatsheet), lab reports, or essays.
compatibility: Needs Typst 0.15+, bash, pdfinfo, pdffonts, pdftotext, pdftoppm, and python3. ImageMagick montage is optional for the contact sheet.
---

# Make slides

One job: turn source material into a short, readable Typst deck in which every
slide makes one point and shows evidence instead of prose. Use it for course
presentations, project demos, seminar talks, and pitch decks.

## Boundaries

- Load `typst` before nontrivial syntax, layout, compile work, or package
  questions. That skill owns how Typst behaves; this one owns the story,
  slide copy, composition, and review.
- Load `prose-id` before writing Indonesian slide copy, and `prose-academic`
  when the talk uses academic terminology or claims. Keep English copy plain
  technical English. Use one language and term per deck.
- Use `make-cheatsheet` for A4 exam sheets, `writing-lab-report` or
  `writing-codelab` for reports. Slides are not reports or cheatsheets.
- Read the source first: `NOTES.md`, `TASK.md`, `STORYBOARD.md`, module PDFs,
  code, tests, screenshots. For source PDFs, load the shared `read-pdf` skill;
  report when it or its tools are unavailable. Never invent numbers, versions,
  data, quotes, or screenshots. Do not edit source material or files outside
  the requested course/deck folder.
- Write to the target folder the task names. If no target is named, use the
  course's `pxx-uas/` folder when it exists and name the file `slides.typ`;
  otherwise ask for the folder. Keep generated PDFs in `dist/` (git-ignored),
  for example `dist/<deck>.pdf`; never commit generated PDFs.

## Decide before writing

1. **Occasion, audience, length.** Is this a course demo, seminar talk, or
   pitch? How many minutes? What does this audience already know? Default to
   Indonesian unless the material or user asks for English; default to 16:9.
2. **Throughline.** Write one declarative sentence for what the audience must
   remember. If it needs "and", the deck has two stories; pick one.
3. **Slide budget.** Plan 1–2 slides per speaking minute, with at most about
   one minute on any slide. A 2.5-minute pitch fits 5–7 slides; a 10-minute
   demo fits about 8–12; a 20-minute talk fits roughly 15–20. The venue sets
   the count, not a magic "10 slides".
4. **Arc.** Order slides as a story, not a feature list:
   - Course demo: context → problem → approach → evidence/demo → limits → takeaway.
   - Pitch: purpose → problem → solution → why now → traction/evidence → ask.
   - Seminar: question → method → evidence → interpretation → limits → conclusion.
   - Lecture/tutorial: section divider → concept → `Kode :` or `Diagram :` evidence → next.
   If the course already has `STORYBOARD.md` or a script, map each segment to
   one or more slides instead of repeating the narration.

## Default visual contract

The starter at [assets/minimal-slides.typ](assets/minimal-slides.typ) follows
the sparse academic style of the local CSSE6400 Beamer decks:

- White page, dark ink, one deep-blue accent (`#0F4C91`); no gradients,
  shadows, cards, logos, decorative bars, or background images.
- One serif family for text and one monospace family for code (swap both
  for one sans family in a technical or demo deck and keep the rest of the
  system). Do not use all caps, underlines, or italics for emphasis; use
  weight and space.
- Type scale: title about 28–30 pt, body about 18–20 pt, footer/page number
  about 9 pt. Do not shrink body text below 16 pt to keep extra content; split
  the slide. Source or attribution notes may be smaller, but the point must
  read from the back row.
- 16:9 page, modest margins, deliberate whitespace. Footer is only a page
  number; no repeated course logo or full page title.
- No animation, transitions, or sound unless the venue explicitly asks; the
  default artifact is a static PDF.

### One slide, one idea

- Each slide carries one takeaway. If two claims need separate evidence, use
  two slides.
- **Title = claim** on argument and evidence slides: write the conclusion, not
  the topic. "Antrean memangkas waktu tunggu" beats "Hasil". Short 1–3 noun
  titles are fine on definition, code, diagram, and section slides; name the
  evidence with a label such as `Kode : ...`, `Diagram : ...`, or a one-word
  section divider in PZN's technical style.
- **Show, don't tell.** Give the slide one visual center: chart, diagram,
  screenshot, code snippet, output, photo, table, big number, or quote. Labels
  explain the visual; they do not repeat the spoken narration.
- **Density ceiling.** Default to at most 3 bullets and about 20 words of body
  copy. A full-width code snippet, diagram, table, or quote replaces bullets;
  show one object per slide and never scroll. Keep visible elements to about
  6. A paragraph belongs in speaker notes or another document.
- **Tables** only for a closed enumeration, not narrative. **Code** shows one
  short relevant snippet per slide with an optional one-line output or
  takeaway. **Charts** show one relationship, label directly, hide chart
  junk, and cite the source. **Quotes/numbers** stand alone and are short;
  attribute them.
- **No slideuments.** Slides are not the report. Put detail and caveats in
  speaker notes, a separate document, or backup slides that are not shown
  unless asked.

## Workflow

1. **Intake.** Read the brief and source material. Record the throughline, talk
   length, target path, language, and required artifacts.
2. **Plan.** List slides as `title/claim | one idea | visual evidence | source
   cue`. Check the count against the speaking time. Cut agendas, repeated
   context, and filler before drafting. Write out the plan only when the brief
   asks for one or scope is ambiguous; otherwise draft the deck.
3. **Build.** Copy [assets/minimal-slides.typ](assets/minimal-slides.typ) to
   the target path, or edit the existing deck in place. Keep its small
   vocabulary: `cover`, `section`, `slide`, `statement`. Replace sample
   content but keep the visual system. Put local images next to the `.typ`
   file; never move or alter course source PDFs. Compile early:
   `typst compile slides.typ dist/<deck>.pdf`.
4. **Review.** Run the checker on the target:
   `bash .agents/skills/make-slides/scripts/check-slides.sh slides.typ`.
   Read the printed page count, font check, and word warnings. Open the
   contact sheet and at least two pages at higher resolution. Apply the
   three-second glance test to every slide: can a stranger name its one idea?
   Check claim titles, density, contrast, clipping/overflow, image quality,
   and source notes.
5. **Revise in this order.** Cut text → split the slide → replace prose with
   a visual → enlarge the visual → rewrite the title as a claim → remove
   decoration. Never shrink type to fit. Recompile and rerun the checker
   after the last edit; inspect changed pages again.
6. **Hand off.** Report source path, PDF path, slide count, throughline,
   checks run, and any unverified claim or asset. Leave changes uncommitted
   unless the user asks; do not push.

## Reference files

- [references/patterns.md](references/patterns.md) — read when choosing a
  slide archetype, building a table/comparison/quote/metric slide, or
  adapting the deck to a pitch, seminar, or tutorial profile.
- [references/evidence.md](references/evidence.md) — read when someone asks
  why a rule exists, audits a deck, or needs the local CSSE/PZN observations
  and source citations behind the defaults.
- [assets/minimal-slides.typ](assets/minimal-slides.typ) — copy for a new
  deck; it compiles on Typst 0.15.1 with no external packages.
- `scripts/check-slides.sh` — compile, font, aspect, density, and thumbnail
  check. Use `--help` for flags.

## Gotchas

- Do not fill whitespace with cards, logos, icons, or colored panels. White
  is the background; `#0F4C91` is an accent, not a section fill.
- A title that wraps to three lines is too long, not an invitation to shrink
  it. Shorten the claim or split the slide.
- Images resolve relative to the `.typ` file and may not escape the project
  root. Use `typst compile --root .` only when the file layout requires it.
- In Typst markup, `@` and `<` can start a reference or label. Wrap emails,
  handles, and literal `<` in backticks or escape them.
- The checker's word warning is a density signal, not a law for code, table,
  or diagram slides. Inspect every warning and only accept it when the visual
  itself is the content; never hide text with smaller type.
- Keep the default template package-free so it compiles offline. If the user
  asks for Touying or animation, pin the package version and smoke-test a
  compile first; load `typst` for package guidance.
- Physical projection contrast and the back-row test cannot be checked from
  the PDF. State that limit instead of claiming print or projector proof.
- `pdfinfo`, `pdffonts`, `pdftotext`, or `pdftoppm` may be missing outside
  this repo; the checker says which command is missing. Use `typst compile`
  plus PNG export as a fallback and report what could not be verified.
