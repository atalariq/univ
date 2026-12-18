---
name: writing-codelab
description: >-
  Automates Indonesian codelab reports in Typst for guided practicum courses
  such as PPPBD. Consumes prose-id and prose-academic for prose, and uses
  writing-lab-report for the shared report pipeline, layout, compile, and review
  gates. Use for codelab, laporan codelab, or guided-practicum reports. For
  paper-style lab reports use writing-lab-report.
license: MIT
compatibility: Requires Typst 0.15+ and the @atalariq/lab-report 0.5.0 or codelab 0.2.0 package.
metadata:
  version: "0.1.0"
---

# Writing codelab

Codelab writing is a guided build: the reader should be able to follow the
steps and reach the same screen. This skill owns the codelab profile for the
Kuliah repo; it consumes the general prose skills and the shared report
machinery instead of copying them.

## Base skills

1. **Prose:** load and apply `prose-id` first, then `prose-academic` for
   academic Kuliah prose. The prose skill owns general rules, slop checks,
   integrity, and the local academic register.
2. **Shared report pipeline:** load `writing-lab-report` for the report
   pipeline, Typst layout rules, compile gate, and review gate. This skill
   adds only the codelab profile and the PPPBD course override.
3. **Profiles and references:** read `references/codelab.md` and
   `references/pppbd.md` before drafting. A course config wins over this file
   when it differs.

## Non-negotiables

- Self-contained: no module references, no "lihat modul", no `module_pN`, no
  "Laporan ini menjelaskan…" narration.
- No meta checklist sections: no `Cocokkan kode akhir`, `Ringkasan penugasan`,
  `Tabel sembilan konsep`, `Batas hasil praktikum`, or duplicate `Lampiran`
  unless the course explicitly requires them.
- Page number is a plain number centered at the bottom. Cover is unnumbered;
  content starts at 1. No "Codelab · x/y", no header text.
- Identity sits below the subtitle as one line; metadata uses group headers
  (`Aplikasi`, `Build`, `Library`, `Repository`) and does not include identity.
- Dense explanation carries a visual: diagram, table, screenshot, or code.
  Visuals add information; no decorative colours or ornaments.
- Every claim has evidence: command output, test result, screenshot, repository
  commit, or citation. Never invent a version, result, or screenshot.
- Do not push. Copy the artifact to the submission location and write a handoff.

## Pipeline

### 0. Intake

Read the course module/TASK, repository at the target commit, and any prior
review. Build a claim-evidence map: claim, file/command, evidence, gap. Do not
write prose yet.

### 1. Structure

Use the codelab skeleton in `references/codelab.md` and the course override in
`references/pppbd.md`: title, subtitle, inline identity, metadata, `Sebelum
mulai`, numbered steps, `Hasil`, `Penutup`. A codelab has no table of contents
and no first-line indent.

### 2. Sources and evidence

Follow the source hierarchy in `writing-lab-report` and record versions,
access dates, and verification limits. Every bibliography entry must be cited.
Screenshots must come from a run you actually observed.

### 3. Draft

Use `prose-id` and `prose-academic` for the prose (the latter also carries the English academic reference when the report is in English). Explain mechanisms in
paragraphs; keep technical terms in English where natural. Each numbered step
contains one task, the exact file path, the code or action, and a concrete
check so the reader knows what should appear or compile.

### 4. Visual and layout

Apply the codelab rules in `references/codelab.md` and the PPPBD overrides in
`references/pppbd.md`, plus the shared Typst rules in `writing-lab-report`:

- Zebraw code blocks with line numbers, light zebra rows, plain file header,
  no border, non-breakable; terminal and test output without line numbers.
- Fletcher `flow`/`dnode` diagrams with uniform node size.
- Cropped screenshots; paired phone screenshots use the course grid and
  honest captions.
- Plain centred page numbers; no header text; no meta sections.

### 5. Review

Run the shared compile and review gates from `writing-lab-report`. Then check
the codelab checklist in `references/codelab.md`. Compile and render every page;
a successful compile is not a layout pass.

### 6. Ship

Compile the final PDF, copy it to the submission location, and update the task
with paths, verification results, and remaining limits. Do not push.

## References

- `references/codelab.md` — codelab structure, identity, metadata, steps, code
  blocks, diagrams, screenshots, and checklist.
- `references/pppbd.md` — PPPBD course profile and Android/Kotlin specifics.

## Gotchas

- This is not a paper-style lab report; for paper profiles use
  `writing-lab-report`.
- Do not repeat general prose rules here; update `prose-id` or
  `prose-academic` for those.
- Do not use screenshots or Gradle results that were not observed.
- Do not turn a codelab into a module summary or a task checklist.
- Do not push artifacts.
