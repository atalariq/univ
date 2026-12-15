---
name: review
description: >
  Final quality gate for Indonesian computer science, IT, and software
  engineering lab reports. Checks layout, citations, reproducibility,
  self-containment, course format, and AI-slop before handoff.
---

# Review

Review is a gate, not a rewrite. Fix what fails; do not polish what already
passes. Run the checks in order. A successful compile is not a layout pass.

## 1. Course format

- **PPWL paper-style**: compact cover, plain page number centered, cover
  unnumbered, Times New Roman 11pt, 1.5 spacing, margins 3/2/2/2, “Bab 1.”
  numbering, booktabs tables, Zebraw code, TOC only, figures 70–80%, appendix
  before references (IEEE order), raw data only.
- **PPPBD codelab**: Arial 11pt, 2.5cm margins, numbered steps, Zebraw code,
  check boxes, screenshots, identity inline, plain centered page number, and a
  self-contained `Penutup` instead of meta checklist sections.
- **Other courses**: follow the course-specific config. If there is no config,
  use the course template; otherwise use the UGM SV DTEDI guideline.

## 2. Build and layout

```bash
typst compile report.typ report.pdf
typst compile --format png --ppi 110 report.typ "/tmp/opencode/report-{p}.png"
```

Inspect every page:

- no table overflow; tables use booktabs, not grid lines;
- every diagram uses the same node size and a consistent canvas;
- dense sections have a useful visual every two or three paragraphs, not
  decorative color;
- code blocks use Zebraw, line numbers, light zebra, plain file header, no border;
- no orphan header/label; no code block split across pages; no line wrapped in
  the middle of a chain;
- no heading stranded at the bottom;
- no unexplained half-empty page; a chapter break or a full-page figure is a
  reason;
- captions stay with figures/tables; figure captions below, table captions
  above;
- TOC starts on its own page and page numbers match; TOF/TOT only when
  justified by the threshold above;
- page number is plain and centered; cover unnumbered; content starts at 1;
- no “Daftar Gambar”/“Daftar Tabel” pages that are almost empty; TOC only
  unless there are more than five figure/table entries;
- figures are 70–80% and readable at print size; paired phone screenshots
  use 2-up at about 30% width and 10.7 cm height; captions are not justified;
- code blocks are 8.5–9pt; line numbers are PDF artifacts and do not enter a
  copied code selection; diagrams use uniform node sizes;
- paper paragraphs use 17pt first-line indent and 0.65em spacing; no paragraph
  boundary overlaps;
- captions, table cells, and bibliography entries are not first-line indented;
- bibliography access dates render; `references.yaml` uses `url: { value, date }`,
  not `urldate`;
- the appendix comes before the bibliography and holds raw data only.

## 3. Self-containment

- No “Modul meminta…”, “lihat modul”, “Latihan modul”, or `module_pN` in the
  PDF.
- No `Cocokkan kode akhir`, `Ringkasan penugasan`, `Tabel sembilan konsep`,
  `Batas hasil praktikum`, or duplicated `Lampiran` unless the course requires
  them. The report must make sense without the module.
- Every concept the reader needs is explained in the report, not deferred to
  the module.
- The appendix contains raw data only; reproduction commands and test evidence
  appear once, not duplicated between body and appendix.
- The module mapping, if any, stays outside the PDF.

## 4. Citations and evidence

- Every framework, standard, version, or security claim has a citation.
- The repository citation uses the full 40-character SHA.
- Official docs are preferred over tutorials.
- Every bibliography entry is cited; every citation resolves.
- Web sources have access dates; software docs have versions.
- No “para ahli”, “banyak penelitian”, or unattributed authority.
- Test results, commands, and screenshots match what was actually run.

## 5. No-AI-slop pass

Use the `writing` skill checklist:

- no explicit What/Why/How labels;
- no “bukan sekadar”, fake contrasts, one-line closers, forced triads,
  decorative bold, or stock AI words;
- no “Dapat disimpulkan bahwa”, “Pada akhirnya”, or document narration;
- no generic significance claims; every paragraph has a concrete subject,
  mechanism, or result;
- technical terms in English where natural; formal Indonesian, impersonal;
- read aloud: it sounds like a person explaining the work.

## 6. Reproducibility

- The reproduction commands are complete and match the repository.
- Versions, services, and environment are stated.
- Tests pass, or the report states what was not run and why.
- Screenshots have a clear provenance.
- A reader with the module and the repository can reach the same result.

## 7. Parallel review

Use subagents when the report is large:

- one subagent renders and inspects layout;
- one checks citations and bibliography;
- one runs the writing/no-AI-slop checklist;
- one checks reproducibility and test evidence.

Merge the findings, fix only the justified issues, and re-render. Do not let a
review subagent rewrite the whole report; it reports findings, the orchestrator
fixes them.

## Ship gate

Do not hand off until:

- [ ] the PDF compiles with no warnings that affect layout;
- [ ] every page passes the layout checks;
- [ ] no meta checklist sections, no duplicated appendix, no empty TOC/TOF/TOT page;
- [ ] code, diagrams, figures, and page numbers follow the current template;
- [ ] the report is self-contained;
- [ ] citations and evidence are complete;
- [ ] the writing checklist passes;
- [ ] the course format is correct;
- [ ] the artifact is copied to the submission location.
