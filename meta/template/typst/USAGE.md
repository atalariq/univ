# Usage

## 1. Install

Typst membaca paket `@atalariq/*` lewat symlink
`~/.local/share/typst/packages/atalariq` ke `packages` di repo ini:

```bash
ln -sfn ~/Kuliah/meta/template/typst/packages \
  ~/.local/share/typst/packages/atalariq
```

Verify:

```bash
typst compile packages/lab-report/0.4.0/examples/ppwl.typ
typst compile packages/codelab/0.1.0/examples/pppbd-p11.typ
```

## 2. PPWL paper-style

Use `lab-report:0.4.0`:

```typst
#import "@atalariq/lab-report:0.4.0": *

#show: report.with(
  font: ("Times New Roman",),
  font-size: 11pt,
  leading: 0.9em,
  margin: (left: 3cm, right: 2cm, top: 2cm, bottom: 2cm),
  first-line-indent: 1.27cm,
  heading-numbering: "bab",
  heading-align: center,
  code-theme: "thesis",
  code-size: 9pt,
  code-padding: 4pt,
  code-numbering: "",
  bib: bibliography("references.yaml", style: "ieee"),
  bib-title: [Daftar Pustaka],
  appendix: appendix-content,
)
```

Structure: `Pendahuluan`, `Dasar Teori`, `Hasil dan Pembahasan`,
`Kesimpulan dan Saran`, `Daftar Pustaka`, optional `Lampiran` after the
references. No header/footer/page numbers. Tables use booktabs. Code blocks
use codly `thesis`, 9pt, no line numbers, no border. Figures are 70–80%.

The report is self-contained: explain concepts in prose, do not write “Modul
meminta…”, “Latihan modul”, or `module_pN`.

## 3. PPPBD codelab

Use `codelab:0.1.0`:

```typst
#import "@atalariq/codelab:0.1.0": *

#show: codelab.with(
  footer-center: context align(
    right,
    text(size: 9pt, fill: luma(100))[Codelab · #counter(page).display("1 / 1", both: true)],
  ),
)

#text(size: 24pt, weight: "bold")[Judul]

#metadata(
  [Nama project], [Counter Compose],
  [Bahasa dan antarmuka], [Kotlin dan Jetpack Compose],
  [Minimum SDK], [API 24],
  [Repository], [#link("https://github.com/atalariq/pppbd-p11")],
)
```

Structure: title, metadata, `Sebelum mulai`, numbered steps, code blocks,
`Periksa hasilnya`, `Ringkasan penugasan`, optional Q&A, `Batas hasil
praktikum`. Code blocks use codly `thesis`, 9pt, no line numbers. Screenshots
are cropped and honestly sourced.

## 4. Pipeline

1. **Intake.** Read the module, `TASK.md`, and the code at the target commit.
   Extract the assignment, files, commands, tests, screenshots, versions, and
   gaps.
2. **Outline.** Write the section outline for the reader, not the module's
   table of contents. Get approval before a long draft.
3. **Research.** Use the `research` skill. Build a claim-source map with
   versions, verification, and limits.
4. **Draft.** Use the `prosa-akademik` skill. Write prose, not labels. Explain what,
   why, and how implicitly.
5. **Humanize.** Remove AI-slop; preserve every fact, number, command,
   citation, and code identifier.
6. **Proofread.** Check grammar, EYD V, terminology, and sentence length.
7. **Layout QA.** Compile, render every page, and inspect code blocks, tables,
   figures, headings, captions, and page flow.
8. **Final review.** Check citations, reproducibility, self-containment,
   course format, and the no-AI-slop checklist. Copy the PDF to the submission
   location. Do not push.

## 5. Model profiles

- **Cheap/small models:** sequential; one section per pass; short evidence
  maps; explicit checklists; mandatory humanize, proofread, and layout passes.
- **Frontier models:** parallel research and review; parallel drafting of
  independent sections; one merge/voice pass; the same gates.
- **Any model:** if a phase cannot be verified, say so. Never claim a test,
  screenshot, or citation that was not checked.

## 6. Subagents

Use subagents for independent work:

- explorer: module, code, tests, screenshots;
- researcher: official docs and citation map;
- writer: one section or one codelab step;
- editor/humanizer: AI-slop review;
- proofreader: grammar and EYD V;
- layout reviewer: render pages and inspect.

Do not let parallel writers change the same section. Merge with one voice pass.

## 7. Quality gates

- No explicit What/Why/How labels.
- No module references, “Latihan modul”, or `module_pN`.
- No stock AI words, fake contrasts, one-line closers, or generic significance.
- Every claim has evidence.
- Code blocks: codly `thesis`, 9pt, no line numbers, no border.
- Tables: booktabs, no overflow.
- Figures: 70–80%, readable, captioned.
- TOC/TOF/TOT correct; no header/footer/page numbers in paper-style.
- The report is reproducible from the commands and the repository.

## 8. Troubleshooting

- **Package not found:** check the symlink
  `~/.local/share/typst/packages/atalariq` points to
  `~/Kuliah/meta/template/typst/packages`.
- **Code block has line numbers:** use `code-theme: "thesis"` and the default
  `gutters: ()`; do not pass `gutters: auto`.
- **Code block has a border:** the `thesis` theme adds it; use `thesis`.
- **TOC missing in Zathura:** open the PDF in a browser; Zathura may fail to
  render the outline page. The PDF itself is fine.
- **Gradle cannot run in the sandbox:** record the limitation in `Batas hasil
  praktikum`; do not claim a passing build.
