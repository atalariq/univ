# Typst lab report packages

Typst packages for Indonesian lab reports in computer science, IT, and
software engineering. Supports paper-style reports (PPWL) and codelab-style
reports (PPPBD), and is designed to work with frontier and cheap models alike.
The agent skills that drive the reports live in `meta/skills/`.

## Packages

| Package | Version | Use |
|---|---|---|
| `lab-report` | 0.5.0 | Component-based paper-style reports: compact cover, booktabs tables, Zebraw/Codly code blocks, diagrams, appendix. |
| `lab-report` | 0.4.0 | Frozen; old reports keep using it. |
| `lab-report` | 0.3.0 | Frozen; vendors zebraw in `vendor/`. |
| `lab-report` | 0.2.0 | Frozen; modular 2.0 layout. |
| `lab-report` | 0.1.0 | Frozen; earliest single-file layout, pairs with `code 0.1.0`. |
| `codelab` | 0.2.0 | Android/Kotlin codelab on top of `lab-report 0.5.0`: steps, check boxes, code files, result figures, metadata table. |
| `codelab` | 0.1.0 | Frozen; old codelabs keep using it. |
| `code` | 0.1.0 | Frozen; code-block wrapper for the 0.1.0 reports. |

## Skills

Skills live in `meta/skills/`; `.agents/skills/<name>` links to them:

| Skill | Role |
|---|---|
| `writing-lab-report` | Orchestrator laporan Typst: profil, riset, draft, layout QA, review, handoff. |
| `writing-codelab` | Laporan codelab PPPBD di atas `lab-report`: langkah, kode, figur hasil. |
| `prose-academic` | Prosa akademik Indonesia: kaidah, anti-slop, kontrak integritas, periksa otomatis. |
| `make-cheatsheet` | Cheatsheet ujian padat siap cetak (Typst, 3 kolom, A4). |
| `make-slides` | Slide presentasi dan pitch deck minimalis (Typst, satu ide per slide). |
| `typst` | Skill Typst umum (vendored, MIT). |

## Quick start

```bash
# Paper-style example
typst compile packages/lab-report/0.5.0/examples/ppwl.typ

# Codelab example
typst compile packages/codelab/0.2.0/examples/pppbd-p11.typ
```

## Design

- **No AI-slop.** Explicit What/Why/How labels, stock AI words, fake
  contrasts, and generic significance claims are removed.
- **Self-contained.** The PDF explains every concept the reader needs; it does
  not depend on the module.
- **Evidence-first.** Every claim has a citation, command, test, or
  screenshot.
- **Model-agnostic.** The same pipeline works for frontier and cheap models;
  cheap models use smaller scopes and more checkpoints.
- **Paper-style or codelab.** The course config decides the structure and
  format.

## License

MIT. See `LICENSE`.
