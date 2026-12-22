---
name: writing-lab-report
description: >-
  Automate Indonesian lab reports, papers, and coursework reports in Typst. Use
  when a task mentions laprak, laporan praktikum, paper, PPWL, Typst report, or
  revising an existing report. Orchestrates profile selection, claim-evidence
  mapping, visual layout, review, compile, and artifact handoff. For codelab
  reports use writing-codelab; for prose-only editing use prose-id and
  prose-academic.
license: MIT
compatibility: Requires Typst 0.15+ and the @atalariq/lab-report 0.5.0 or codelab 0.2.0 package.
metadata:
  version: "0.6.0"
---

# Writing lab report

This is the single entry point for report work. Load it before reading or
writing report files. It selects the course profile, loads the matching
reference, and enforces the gates below.

## Non-negotiables

- Self-contained: no module references, no “lihat modul”, no `module_pN`, no
  “Laporan ini menjelaskan…” narration.
- No meta checklist sections: no `Cocokkan kode akhir`, `Ringkasan penugasan`,
  `Tabel sembilan konsep`, `Batas hasil praktikum`, or duplicate `Lampiran`
  unless the course explicitly requires them.
- Page number is a plain number centered at the bottom. Cover is unnumbered;
  content starts at 1. No “Codelab · x/y”, no header text.
- Dense explanation carries a visual: diagram, table, screenshot, or code.
  Visuals add information; no decorative colors or ornaments.
- Every claim has evidence: command output, test result, screenshot, repository
  commit, or citation. Never invent a version, result, or screenshot.
- Do not push. Copy the artifact to the submission location and write a handoff.

## Profiles

Choose the profile from the course config and the requested deliverable.

| Profile | Use | Structure | Code | Outline | Read first |
| --- | --- | --- | --- | --- | --- |
| `paper` | PPWL and course report | Pendahuluan, Teori, Metode, Hasil, Penutup | Zebraw, line numbers, zebra | TOC only | `references/course-specific/ppwl.md` |
| `article` | journal/conference draft | abstract, intro, related, method, results, discussion, conclusion | plain listing, optional numbers | venue style | `references/course-specific/_template.md` |
| `docs` | how-to/reference/explanation | Diátaxis type, topic-based | code samples, copy button, no numbers | nav/TOC | — |

For codelab reports, use `writing-codelab`; it loads this skill for the shared
pipeline and gates and adds the codelab profile and PPPBD course config.

For `paper`, do not add `Daftar Gambar` or `Daftar Tabel` unless there are more
than five figure/table entries; combine them into one page if needed. The
appendix holds raw data only; do not duplicate reproduction commands or test
evidence already in the body.

## Pipeline

### 0. Intake

Read the module/TASK, repository at the target commit, and any prior review.
Build a claim-evidence map: claim, file/command, evidence, gap. Do not write
prose yet.

### 1. Outline

Write the reader's outline. For each section, name the question it answers and
the visual evidence it needs (diagram, table, screenshot, code). Get approval
before a long draft when the user is present.

### 2. Sources

Follow `references/research.md`. Official documentation first, then the
repository, module, and reputable articles. Record versions, access dates, and
verification limits. Every bibliography entry must be cited.

### 3. Draft

Use the `prose-id` skill first, then `prose-academic` for academic Kuliah
prose; for English output use the English academic reference in
`prose-academic`. Explain mechanisms in prose; no What/Why/How
labels, no document narration, no stock AI phrases. Keep technical terms in
English where natural. Add the visual before a dense section becomes a wall of
text.

### 4. Visual and layout

- Code: `codeblock` from `lab-report >=0.5.0`; Zebraw default, Codly optional.
  Zebraw uses PDF artifacts for line numbers so copied code stays clean.
  Light zebra, plain file header, language label, no border, non-breakable.
  Split blocks over roughly 35–40 lines. Terminal/test output has no numbering.
- Diagrams: `flow` / `dnode` from `lab-report >=0.5.0` (fletcher). Fixed node
  size for every diagram; 1/2/3 columns stay centered; no decorative color.
- Figures: 2-up grid at about 30% width and 10.7 cm height for phone
  screenshots; 70–80% for a single figure. Captions are below and not
  justified.
- Tables: booktabs, caption above, no vertical grid, no overflow.
- Page numbers: centered, plain. Cover unnumbered; content starts at 1.
- Paragraphs: paper uses a 17pt first-line indent (≈0.6 cm, matching the local
  `book` template), `par-spacing: 0.65em`, and `justify: true`; the first
  paragraph after a heading is indented (`all: true`). A strict IEEE article
  uses 1em; 1.27 cm only when the course rubric requires it.
- Typst `par.spacing: 0pt` makes paragraph boundaries overlap with Times New
  Roman. Use 0.65em; do not copy LaTeX's `\parskip 0pt` literally. Captions,
  table cells, and bibliography entries stay unindented.
- Appendix order follows IEEE: `Lampiran` before `Daftar Pustaka`
  (`appendix-position: "before"`). The appendix holds raw data only.
- Bibliography access dates use Hayagriva `url: { value: ..., date: ... }`,
  not `urldate`. The CSL language follows the document `lang`: Indonesian
  reports produce `Diakses`, `[Daring]`, `Tersedia pada`.

### 5. Review

Run the gate in `references/review.md`. Compile, render every page, inspect:
- no code overflow, no orphan header, no page-breaking code block;
- no half-empty page without a reason; no empty TOF/TOT page;
- diagrams share node size; captions and tables stay with their content;
- no meta sections, no module references, no duplicated appendix;
- citations resolve; artifacts are copied.

### 6. Ship

Compile the final PDF, copy it to the submission location, update the task with
paths, verification results, and remaining limits.

## After editing

Compile with `typst compile report.typ report.pdf` and render every page with
`typst compile report.typ 'page-{p}.png' --format png`. A successful compile is
not a layout pass.

## Automatic workflow

- This skill is the report entry for lab reports and papers; for codelab reports
  use `writing-codelab`. The profile references, `prose-id`, `prose-academic`,
  and `references/review.md` are loaded by the pipeline.
- `AGENTS.md` in the report workspace tells every agent to load this skill
  before touching a report file.
- `/laprak` is an optional shortcut; it is not required.
- Keep a golden example for each profile and a QA script that compiles and
  renders pages.

## Typst environment

- Current package line: `lab-report 0.5.0` and `codelab 0.2.0`.
- Requires Typst `0.15.1`; `fletcher 0.6.0` requires Typst 0.15.
- `zebraw 0.6.3` requires Typst 0.14 and is the default code engine.
- Keep the `mise.toml` Typst pin aligned with the package requirement.

## References

- `references/typst-reference.md` — package API and pitfalls.
- `references/compile-gate.md` — pre-compile checks and layout QA.
- `references/review.md` — final quality gate.
- `references/research.md` — source hierarchy and claim-to-citation map.
- `references/language-rules.md` — Indonesian register and terminology.
- `references/failure-modes.md` — patterns that produce bad reports.
- `references/screenshot-splitting.md` — cropping long screenshots.
- `references/course-specific/` — course overrides (PPWL and template; PPPBD
  codelab profile lives in `writing-codelab`).
- Diátaxis (tutorial, how-to, reference, explanation) for document modes.
- DITA topic-based authoring for reusable content; do not implement DITA XML
  unless the deliverable requires it.

## Hard rules

- No fabricated evidence, citations, versions, commands, or screenshots.
- No module references or process docs in the PDF.
- No AI-slop, no decorative filler, no meta checklist sections.
- No push.

## Gotchas

- A successful `typst compile` is not a layout pass; render every page and
  inspect overflow, orphan headers, and half-empty pages.
- `par.spacing: 0pt` makes paragraph boundaries overlap with Times New Roman;
  use 0.65em instead of copying LaTeX's `\parskip 0pt` literally.
- Do not copy module wording, meta checklist sections, or `module_pN`
  references into the PDF; the report must stand alone.
- Zebraw uses PDF artifacts for line numbers; keep copied code clean and split
  blocks over roughly 35–40 lines so they do not break across pages.
