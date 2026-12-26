---
name: typst
license: MIT
description: >-
  Typst 0.15 technical reference for syntax, layout, tables, fonts, heading
  numbering, templates, packages, conversion, and CLI diagnostics. Always use
  when editing `.typ` files, fixing Typst syntax/compile/layout errors ("perbaiki
  error sintaks typst", "tabel keluar dari margin", "atur column width", "ganti
  font dan numbering heading"), converting Markdown/LaTeX to Typst ("convert
  markdown ke typst"), setting page margins, building templates or `typst.toml`
  packages, or running `typst compile`/`query`/PNG export. Not for slide story
  design (use make-slides), report prose structure (use writing-lab-report or
  writing-codelab), or exam sheets (use make-cheatsheet).
compatibility: Targets Typst 0.15+ (the repo pins 0.15.1). Python 3 stdlib is sufficient for the bundled search and validation scripts (markdown-it-py optional); poppler-utils helps with PDF text and page checks when available.
---

# Typst

Typst authoring, layout debugging, templates, packages, and CLI work for Typst
0.15+. The core language compiles offline; the bundled API and package search
scripts query local indexes.

## First moves

1. **Match the compiler.** Run `typst --version` first. This repo pins
   `typst = "0.15"` (`mise.toml`; 0.15.1 installed). For 0.14.2, use the
   `typst-0.14.2` tag snapshot of this skill. Read [migration.md](migration.md)
   before touching a document that uses removed 0.15 syntax. Never upgrade the
   compiler, packages, or dependencies unless the user asks.
2. **Route the task.** Load the owning skill first when the request is
   report structure, slide storytelling, exam sheets, or prose:

   | Request | Load first | Then use this skill for |
   |---|---|---|
   | Lab report or paper layout | `writing-lab-report` | Typst syntax, compile errors, package API |
   | Codelab report | `writing-codelab` | Same; `lab-report 0.5.0` / `codelab 0.2.0` |
   | Presentation slides or pitch deck | `make-slides` | Syntax, CLI, and compile debugging only |
   | Exam cheatsheet | `make-cheatsheet` | Two-column/three-column layout fixes |
   | Indonesian or academic prose | `prose-id`, then `prose-academic` | Formatting, tables, citations, math |
   | Typst document, template, package, CLI | nothing else | This skill owns the task |

3. **Read the closest example and one topic doc.** Do not read the whole skill
   for a one-line fix. Use this router:

   | Need | Read |
   |---|---|
   | Syntax, modes, imports, paths, functions, content vs strings | [basics.md](basics.md) |
   | Types, operators, strings, arrays, dictionaries | [types.md](types.md) |
   | Page layout, fonts, set/show rules, figures, counters, columns | [styling.md](styling.md) |
   | Tables, column sizing, spanning, borders | [tables.md](tables.md) |
   | Math, equations, paper structure, bibliography | [academic.md](academic.md) |
   | Markdown or LaTeX to Typst, package map, mitex | [conversion.md](conversion.md) |
   | CLI flags, deterministic builds, PDF standards, bundles | [cli.md](cli.md) |
   | Typst 0.15 removals and behavior changes | [migration.md](migration.md) |
   | `typst eval`, `query()`, metadata, multi-pass builds | [query.md](query.md) |
   | State, XML, custom counters, context internals | [advanced.md](advanced.md) |
   | Reusable templates, configuration, testing | [template.md](template.md) |
   | Package structure, `typst.toml`, imports, publishing | [package.md](package.md) |
   | Compile errors, math gotchas, verification methods, repr/measure | [debug.md](debug.md) |
   | Timing traces and profiling | [perf.md](perf.md) |

4. **Work in small compile-verify loops.** See [Workflow](#workflow).

## Workflow

1. **Baseline before edits.** For an existing `.typ` file, compile it once and
   note the starting error or output (`typst compile doc.typ /tmp/before.pdf`).
   For a new document, start from [examples/basic-document.typ](examples/basic-document.typ),
   [examples/styled-document.typ](examples/styled-document.typ),
   [examples/template-report.typ](examples/template-report.typ), or the owning
   skill's template. Do not invent a template when a repo package exists.
2. **Make the smallest change.** Respect markup/code mode boundaries, put
   `set`/`show` rules before the content they target, and use the installed
   package version instead of copying a snippet from another Typst release.
   When a symbol or parameter is uncertain, search the bundled local API index
   instead of guessing.
3. **Compile and read the first error line.** Fix that error before looking at
   later ones. Quote the exact error message when reporting a blocker; use
   [debug.md](debug.md) for the full error catalog and math gotchas.
4. **Verify the claim you changed.** A clean compile proves syntax, not
   layout, text, or page count. Choose the cheapest check from the verification
   table below; render a PNG and inspect it when the change is visual.
5. **Format only what you changed.** If `typstyle` is installed, run
   `typstyle --check <file>`; inspect `typstyle --diff <file>` and apply only to
   lines you edited. Never reformat an entire file as a side effect. If it is
   absent, skip and say so.
6. **Leave the artifact where the repo expects it.** Generated PDFs in this
   repo are ignored; write compiled reports to `dist/` or the target path the
   owning skill names. Do not commit generated PDFs or push unless asked.

## Compilation and verification

```bash
typst compile document.typ                  # compile to document.pdf
typst compile document.typ output.pdf       # explicit output path
typst compile src/main.typ --root .         # project root for /path imports
typst compile document.typ "page-{p}.png" -f png --pages 1-3 --ppi 144
typst eval --in document.typ 'query(heading).len()'
typst eval '1 + 2'                           # file-less expression probe
```

| Claim to verify | Cheapest method | What it misses |
|---|---|---|
| Compiles, correct types/values | `typst compile`; `typst eval` for expressions | Layout, overflow, visual quality |
| Headings, text, tables, figure presence, citations resolved text | `typst compile doc.typ /dev/stdout -f html --features html 2>/dev/null` or `pdftotext doc.pdf -` | HTML ignores page-specific features (headers, footers, page numbers, backgrounds); PDF text loses visual layout |
| Page count, page size, embedded fonts | `pdfinfo doc.pdf`, `pdffonts doc.pdf` (when poppler is installed) | Overflow can still be clipped inside the page |
| Visual layout, spacing, fonts, page breaks, headers/footers | PNG export + inspect the image: `typst compile doc.typ "page-{p}.png" -f png --pages 1-3 --ppi 144` | Requires image inspection; say when you cannot inspect it |
| Structure without rendering | `typst eval --in doc.typ 'query(heading).len()'` (0.15+) | Requires elements/labels in the document; `--in` is needed for labeled metadata |

- `typst eval --in file.typ` uses labels and metadata defined in the source.
  Probe with a standalone expression when unsure about a type or function.
- HTML export is experimental and ignores page-specific features; use PNG for
  anything that depends on page geometry.
- For slide decks, the `make-slides` checker renders a contact sheet and checks
  aspect, page count, fonts, and words per page. It lives at
  `.agents/skills/make-slides/scripts/check-slides.sh`.
- When visual inspection is impossible in the current agent, report which
  claims remain unverified instead of claiming a visual check.

## Search local docs and packages

Run from the repository root; if your cwd differs, point at the skill
directory or its absolute path. Scripts resolve their bundled `data/`
directory relative to themselves.

```bash
python3 .agents/skills/typst/scripts/search-api.py "image width fit"
python3 .agents/skills/typst/scripts/search-api.py "color lighten" --kind method
python3 .agents/skills/typst/scripts/search-api.py --name str.position -v
python3 .agents/skills/typst/scripts/search-api.py "rightarrow" --kind symbol
python3 .agents/skills/typst/scripts/search-api.py --list-categories

python3 .agents/skills/typst/scripts/search-packages.py "chart"
python3 .agents/skills/typst/scripts/search-packages.py --category cv --top 5
python3 .agents/skills/typst/scripts/search-packages.py --list-categories
```

`--channel 0.15.0` or `main` selects other API channels present in `data/`.
The indexes include API docs and package metadata; they are much faster than
guessing symbol names or fetching the web.

## Examples and templates

Copy the closest starter, adjust, and compile. For CVs, letters, or slides,
search Typst Universe packages with `search-packages.py --category`.
For this repo's courses, prefer the existing `@atalariq/*` packages and the
owning skill's template instead of building a lookalike.

| Example | Start here when you want | Next read |
|---|---|---|
| [basic-document.typ](examples/basic-document.typ) | A short note, memo, or minimal article | [basics.md](basics.md), [styling.md](styling.md) |
| [styled-document.typ](examples/styled-document.typ) | A multi-section report with set/show rules | [styling.md](styling.md), [tables.md](tables.md) |
| [template-report.typ](examples/template-report.typ) | A reusable template function for a report series | [template.md](template.md) |
| [tables-showcase.typ](examples/tables-showcase.typ) | A data-heavy page with tables and grids | [tables.md](tables.md), [types.md](types.md) |
| [academic-paper.typ](examples/academic-paper.typ) | A paper with citations, theorems, and equations | [academic.md](academic.md) |
| [query-export.typ](examples/query-export.typ) | Metadata export or multi-pass page counts | [query.md](query.md) |
| [package-example/](examples/package-example/) | A minimal publishable package | [package.md](package.md) |

The examples and docs are checked by `scripts/validate-examples.py` using
Python stdlib (`markdown-it-py` optional); that script skips snippets with
unresolved files or preview packages, so it is not proof every snippet runs.

## Fast error triage

Use this as a first response to a compiler error, then open
[debug.md](debug.md) for symptoms and math-specific traps.

| Error or symptom | First move |
|---|---|
| `unknown variable: X` | Check spelling, case, scope, and imports; search the API index for a renamed or misspelled identifier. |
| `unknown symbol modifier` | A math symbol path is wrong; paste literal Unicode or search API names (for example `caron`, not `check`). |
| `expected content, found string` (or reverse) | Keep markup and strings distinct: wrap strings with `[#value]` in markup or call `text(...)`; use `str(...)` when a string is required. |
| `expected closing delimiter` / unclosed block | Match `[]`, `()`, and `{}`; check fenced raw blocks and `#[...]`; fix the first reported location. |
| `file not found` / `would escape the project root` | Paths resolve from the `.typ` file and must stay under the project root; move assets under the root or pass `--root .` from a common ancestor. |
| `missing argument: body` with a trailing content block | The call mixes named args with a content argument; pass the body explicitly or use positional parameters (common in custom slide/report helpers). |
| `set`/`show` rule has no effect | Move the rule before the affected content or scope it with a block; check selector specificity. |
| `can only be used when context is known` | Wrap the expression in `context { ... }` or move it to a place Typst resolves context. |
| `maximum function call depth exceeded` | Stop recursion; use a loop, state accumulation, or a template hook from [advanced.md](advanced.md). |
| Variables captured outside cannot be mutated | Reassign via loop accumulation or `state(...)`; see the mutability pitfall in [basics.md](basics.md). |
| Compiles cleanly but renders wrong | Render the page as PNG and inspect; math subscripts/superscripts and fraction binding have silent traps in [debug.md](debug.md). |

Typst 0.15 changed `typst query` and several commands; use `typst eval`
according to [migration.md](migration.md) and [query.md](query.md).

## Packages, templates, and offline builds

- Package authoring: read [package.md](package.md) for `typst.toml`, entrypoint
  layout, imports, template sections, and publishing. `typst init` and
  `--package-path` are covered in [cli.md](cli.md). For package QA, use the
  protocol in [agents/typst-package-qa.md](agents/typst-package-qa.md).
- Template authoring: [template.md](template.md) covers default config
  dictionaries, `configure(...)`, scoped show rules, counter resets, and tests.
  Keep the API small and document required parameters with plain examples.
- `@preview/*` packages download on first compile and are cached afterward;
  imports of a cached package work offline. Do not add a package dependency
  for a trivial layout fix. Pin versions when a package is needed, and state
  if the environment is offline so the user can decide.
- `@local/*` packages require `--package-path` or the platform package
  directory; see [package.md](package.md) and [cli.md](cli.md).
- For subagent-assisted verification, read
  [agents/typst-verify.md](agents/typst-verify.md). It requires running the
  commands and reading the rendered evidence, not trusting a clean compile.

## Gotchas

- The bundled search scripts must be invoked with their path from the repo
  root (or an absolute path); bare `scripts/search-api.py` fails when the cwd is
  the document folder.
- A successful compile does not mean the page is visually correct. Overflow,
  clipped equations, missing glyphs, and bad page breaks need PNG or
  `pdftotext`/`eval` evidence.
- HTML export is not a substitute for page layout: headers, footers, page
  numbers, and backgrounds are page-specific and ignored.
- `--root` is a security boundary, not a convenience flag. It defaults to the
  `.typ` file's directory; a path outside it fails even if the file exists.
- Labels and references are two different syntaxes: define with `<label>`, cite
  with `@label`; use backticks or escaping for literal `@` and `<` in text.
- Do not report a visual check you did not run. If no image tool or vision is
  available, state which layout claims remain unverified.
- Reference material here is local and versioned with the skill. Do not fetch
  random snippets from the web when the local index or a versioned doc answers
  the question.
