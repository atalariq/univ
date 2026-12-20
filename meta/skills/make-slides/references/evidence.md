# Evidence behind the slide rules

This note records the research and local observations behind `make-slides`.
Use it when auditing a deck or when a rule seems to conflict with the venue.
The rules are defaults grounded in the sources below, not universal laws.

## Local CSSE6400 decks

The folder `semester-3/apl-arsitektur-perangkat-lunak/00-materials/csse.uq.local/`
contains mixed lineages. Measurements below used `pdfinfo`, `pdffonts`,
`pdftotext -layout`, and rendered PNGs read on 2026-12-20.

| Deck | Producer | Page geometry | Pages | Words per page (min / median / mean / max) | What it shows |
|---|---|---:|---:|---:|---|
| `w11b-deployment.slides.pdf` | LaTeX Beamer (`pdfTeX-1.40.29`) | 453.543 × 255.118 pt, 16:9 | 23 | 4 / 16 / 19.0 / 71 | Sparse bullets, boxed definition sentences, simple diagrams, lots of white space |
| `w6b-microservices.slides.pdf` | LaTeX Beamer | 453.543 × 255.118 pt, 16:9 | 60 | 1 / 7 / 9.4 / 33 | One idea or one full-slide diagram per page; one-word section/slide labels |
| `w8b-monitoring-logging.slides.pdf` | PowerPoint (Acrobat PDFMaker) | 720 × 540 pt, 4:3 | 39 | 7 / 34 / 34.5 / 79 | Dense bullet slides; **not** the minimalist model |

The two Beamer decks are the style reference: white page, dark text, sparse
copy, large diagrams and few words. A render histogram from the Beamer pages
showed white `#FFFFFF`, ink near `#000000`/`#2C2C2C`, a deep-blue accent around
`#0F4C91`, and a lighter blue around `#5C91E5` (approximate samples from
rendered PNGs, not theme source files). Word counts include titles, footers,
and URL fragments, so they are rough comparisons.

Limits: only three of the CSSE files were measured; the folder also contains
other Beamer and PowerPoint decks. The style defaults reproduce the sparse
Beamer lineage, not every file in that folder.

## Programmer Zaman Now: Slide Rust Dasar

Public deck: `https://docs.google.com/presentation/d/1Z3u_470twXmqxo9YmpTYHYYae8lKwVnb0czvXvdTn4I/edit`
(public access checked on 2026-12-20 through the Google Slides `export/txt`
and `export/pdf` endpoints; the edit page needs JavaScript).

Observed structure: 451 slides. A module opens with a bare divider carrying the
module name, then concept slides with mostly 2–5 short bullets, then a visual
evidence slide. Code slides are named `Kode : <topic>` and diagrams
`Diagram : <topic>`; titles are short 1–3 word noun phrases. Code slides have
only a title in the extractable text layer, so the snippet is rendered visually
(likely an image or non-text shape) rather than as text. The deck closes with a
`Materi Selanjutnya` divider and a short next-topics list, after seeding forward
references earlier.

Limits: the text export exposed structure and wording, not colors, exact font
sizes, or visual composition. The `pptx` export was too large to fetch. Treat
this as structural evidence for the "one idea, then show the evidence" rhythm,
not as a visual palette specification. The local Typst starter copies the
sparse academic look, not PZN's exact colors or branding.

## External guidance

| Source | Key passage or finding | Applied as |
|---|---|---|
| Guy Kawasaki, "The 10/20/30 Rule of PowerPoint", `https://www.guykawasaki.com/the_102030_rule/`, undated article, accessed 2026-12-20 | A pitch should have "ten slides", last no more than "twenty minutes", and use no font smaller than "thirty points"; small text makes audiences read ahead of the speaker | Default to large type, short decks for pitches, and legibility from the back row; treat the exact numbers as a pitch heuristic, not a law |
| Kevin Hale / Y Combinator, "How to Design a Better Pitch Deck", `https://www.ycombinator.com/blog/how-to-design-a-better-pitch-deck/`, accessed 2026-12-20 | "A simple slide, therefore, expresses one idea. Do not crowd your slides with multiple ideas." Demo Day decks ideally have about "5-7 slides"; test a slide by showing it to a stranger and asking what it means | One idea per slide; obviousness/glance test; count slides from the speaking time; show the deck to a stranger during review |
| K. M. Naegle, "Ten simple rules for effective presentation slides", PLOS Computational Biology 17(12): e1009554, 2021-12-02, DOI `10.1371/journal.pcbi.1009554` | Rule 1: "Include only one idea per slide"; Rule 2: spend about one minute per slide, so a 20-minute talk has roughly 20 slides; Rule 3: write the heading as the message, e.g. "CTNND1 is central to metastasis" instead of "Results"; Rule 7: keep total elements on a slide to 6 or less and avoid full sentences that compete with speech | Claim titles; time-based slide budgets; density ceiling; one visual focus; practice transitions |
| Duarte, "Get the Point Across Fast with The Glance Test", `https://www.duarte.com/resources/guides-tools/the-glance-test/`, accessed 2026-12-20 | The test asks whether an audience can "discern the meaning of your slides in three seconds or less"; focus each slide on "a single, precise point" using contrast, whitespace, and one supporting visual | The three-second glance test in the review gate; remove noise and decoration; let one visual carry the point |
| Sequoia Capital, "Writing a Business Plan", `https://www.sequoiacap.com/article/writing-a-business-plan/`, accessed 2026-12-20 | "Company purpose: Start here: define your company in a single declarative sentence." The outline continues with Problem, Solution, Why now?, Market, Competition, Business model, Team, Financials, Vision | Write the throughline as one declarative sentence before making slides; use the pitch profile as an arc, not a fixed slide count |
| Garr Reynolds, "How to Design a Great Presentation", `https://www.garrreynolds.com/design-tips`, accessed 2026-12-20 | Avoid creating "slideuments"; aim for a high signal-to-noise ratio; "Make the text large enough for the person in the very last row to see easily"; make images large, often full screen | Keep slides separate from documents; remove decoration; use one dominant visual; do not shrink type to preserve words |

## How the rules combine

- **One idea per slide** is the strongest consensus across YC, PLOS, and local
  Beamer decks. If a slide needs two claims, split it.
- **A claim title** (PLOS Rule 3, YC obviousness, Duarte focus) is the default
  for argument and evidence slides. Short noun labels are a deliberate
  exception for code, diagrams, and section dividers, where PZN's `Kode :` /
  `Diagram :` pattern makes the visual the statement.
- **Show, don't tell** follows from Duarte, Reynolds, and PZN: the visual is
  the evidence, while spoken words carry the explanation. A visual that only
  decorates the slide is noise.
- **Slide count depends on time** rather than a universal number. Kawasaki's
  10 slides for 20 minutes, PLOS's ~20 slides for 20 minutes, and YC's 5–7
  slides for 2.5 minutes are different pacing regimes. Plan 1–2 slides per
  speaking minute and check the venue.
- **Density is a judgment, not a single threshold.** PLOS names 6 elements;
  YC allows deliberate complexity when "complex" is the point. The starter's
  3-bullet and ~20-word body target is a practical planning ceiling, not an
  empirical constant; code, diagram, table, and quote slides may exceed it
  because one visual object carries the content.
- **Large type and contrast** recur everywhere (Kawasaki, Reynolds, PLOS).
  The starter uses a serif face to match the local Beamer style; switch to a
  clean sans family if the venue or accessibility needs call for it. Never use
  capitalization or italics for emphasis; use weight and space.

## Known limits

- Practitioner guidance is not a controlled experiment; treat percentages and
  hard slide counts in popular articles as heuristics.
- Local observations cover three CSSE decks, not the whole course archive.
- PZN colors and exact typography were not visually verified from the public
  export; only structure and wording were observed.
- Physical projection, room lighting, and the back-row readability test remain
  unverified until someone checks the deck in the actual venue.
