---
name: codelab
description: >
  Write Android/Kotlin codelab-style lab reports for PPPBD and similar mobile
  development courses. Use automatically as the codelab profile of
  `typst-lab-report`: steps, reproducible code, checks, screenshots, and a
  self-contained Penutup.
---

# Codelab

A codelab is a guided build. The reader should be able to open Android Studio,
follow the steps, and reach the same screen. The report is a reproducible
walkthrough with evidence, not a module summary and not a task checklist.

## Structure

Use this skeleton unless the course config says otherwise:

```text
Title
Subtitle
Identity line: Nama - Kelas - NIM
Metadata: Aplikasi / Build / Library / Repository (group headers)
Sebelum mulai
1. <Step>
2. <Step>
...
Hasil
Penutup
```

Do not add `Cocokkan kode akhir`, `Ringkasan penugasan`, `Tabel sembilan
konsep`, `Batas hasil praktikum`, `Lampiran`, or a Q&A section unless the course
explicitly requires it. The report must stand alone without the original module.

## Identity and metadata

- Identity sits below the subtitle as one line, for example
  `Atalariq Barra Hadinugraha - B2 - 25/557554/SV/26192`.
- Metadata uses group headers: `Aplikasi`, `Build`, `Library`, `Repository`.
  Do not put identity rows inside the metadata table.
- Record project name, package, UI toolkit, min SDK, compile/target SDK,
  Gradle/AGP, JDK, library versions, repository URL, and commit.

## Sebelum mulai

State what the reader will build, the starting point, the tools, and the final
result. One or two paragraphs, not a bullet dump. Explain the architecture once;
do not repeat it in every step.

## Steps

- Each numbered step is one task: open a file, add a dependency, create a
  resource, write a class, run the app.
- Put the exact file path before the code block. The code header carries the
  short file name; the prose carries the full path.
- Use imperative but polite Indonesian: “Buka…”, “Tambahkan…”, “Jalankan…”.
- End a step with a concrete check: what should appear, what should compile,
  what should not crash. Use the subtle “Periksa hasilnya” box.
- Show the smallest complete unit the step needs. Do not dump the whole file
  unless the step replaces the whole file.

## Code blocks

Use the `codeblock` component from `lab-report >=5.0.0`:

- Zebraw engine with line numbers, light zebra rows, plain file header,
  language label, and no border.
- Line numbers are PDF artifacts and do not enter a copied code selection.
- 9 pt; no line numbers for terminal output and test output.
- No first-line indent; paragraph spacing 1.2em. The IEEE paper indentation
  rules do not apply to codelabs.
- Non-breakable by default. Keep a block under about 35–40 lines; split longer
  code or move it to an appendix. Format long expressions before the report;
  never let a line wrap in the middle of a chain such as `->`.
- Do not use Carbon screenshots of code: they are images, not selectable code.

## Diagrams

Use `flow` / `dnode` from `lab-report >=5.0.0` (fletcher). Every node has the
same width and height; 1, 2, or 3 columns stay centered on the same canvas.
Diagrams explain a mechanism, not decorate a page. Add a short caption.

## Screenshots

- Prefer an actual emulator screenshot of the screen the assignment asks for.
- Crop to the screen; keep the status bar if it shows the app is running.
- A pair of screenshots uses a 2-up grid at about 30% width and 10.7 cm height.
- Captions state what the reader should see; do not justify caption text.
- Do not use a screenshot to prove something that was not run.

## Multimodal balance

Dense explanation needs a visual: a diagram for architecture/flow, a table for
parameters or versions, a screenshot for UI state, or a code block for the
mechanism. Aim for one visual every two or three dense paragraphs. Do not add
colored ornaments, chapter dividers, or decorative icons.

## Android/Kotlin specifics

- For ViewBinding, state that it is enabled and that the binding class is
  generated from the layout.
- For Compose, state the BOM, `setContent`, and where state lives (`remember`,
  `rememberSaveable`, `ViewModel`). Use the `viewModel()` factory correctly.
- For navigation, state the graph, action, argument, and Back behavior.
- For networking, state base URL, endpoint, converter, asynchronous call, and
  error path. Do not claim a live response unless observed.
- For permissions, state the manifest entry and runtime request.
- For Gradle, state the exact task and its result.

## Checklist

- [ ] Identity is below the subtitle; metadata has group headers and no identity.
- [ ] `Sebelum mulai` states the starting point and tools.
- [ ] Every step has a file path, code/action, and a concrete check.
- [ ] Code blocks use Zebraw, line numbers, zebra rows, no border, and fit one page.
- [ ] Diagrams use uniform nodes and a consistent canvas.
- [ ] Screenshots are cropped, paired, captioned, and honestly sourced.
- [ ] Dense sections have a useful visual, not decoration.
- [ ] Page number is plain and centered.
- [ ] `Penutup` explains the components and any real limitation.
- [ ] No module references and no meta checklist sections.
- [ ] The reader can reproduce the final screen from the steps.
