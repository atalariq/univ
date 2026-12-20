# Usage

Short operator guide for the Typst packages and the repo CLI. The agent skills
in `meta/skills/` (`writing-lab-report`, `writing-codelab`, `prose-academic`, `make-cheatsheet`, `make-slides`, `typst`) carry
the full workflow; the API reference lives in
`meta/skills/writing-lab-report/references/typst-reference.md`.

## 1. Install

Typst reads `@atalariq/*` from a symlink in the platform package directory:

```bash
mkdir -p ~/.local/share/typst/packages
ln -sfn ~/Kuliah/meta/template/typst/packages \
  ~/.local/share/typst/packages/atalariq
```

Replace `~/Kuliah` with the checkout path. Verify from the repo root:

```bash
typst compile meta/template/typst/packages/lab-report/0.5.0/examples/minimal.typ /tmp/minimal.pdf
typst compile meta/template/typst/packages/codelab/0.2.0/examples/pppbd-p11.typ /tmp/codelab.pdf
```

## 2. Packages (zero-versioning)

Versions stay `0.x.y`; old reports keep compiling because every version
directory stays in `packages/`.

| Package | Current | Frozen (kept for old reports) |
|---|---|---|
| `lab-report` | `0.5.0` | `0.4.0`, `0.3.0` (vendors zebraw), `0.2.0`, `0.1.0` |
| `codelab` | `0.2.0` (on `lab-report 0.5.0`) | `0.1.0` |
| `code` | — | `0.1.0` (pairs with `lab-report 0.1.0`) |

Course format and overrides: `meta/skills/writing-lab-report/references/course-specific/`
(`ppwl.md`, `_template.md`). Codelab profile and PPPBD:
`meta/skills/writing-codelab/references/codelab.md` and `pppbd.md`.

## 3. New report

Ask the agent to write the report (it loads `writing-lab-report`, or
`writing-codelab` for a codelab), or scaffold a folder first:

```bash
bash meta/skills/writing-lab-report/scripts/new-report.sh --help
bash meta/skills/writing-lab-report/scripts/new-report.sh \
  --author 'Nama' --id 'NIM' --class 'Kelas' --course 'Matkul' \
  --course-code 'KODE' --lecturer 'Dosen' --meeting 8 --title 'Judul' \
  pertemuan-8-topik
```

Without flags the script asks interactively (or reads one value per stdin
line when stdin is not a TTY). It copies `references.yaml` (and the logo when
present) and writes `report.typ` from
`meta/skills/writing-lab-report/templates/report.typ`.

## 4. Pipeline

1. **Intake** — read the module/TASK, repository at the target commit, build a
   claim-evidence map.
2. **Outline** — reader's outline: question per section plus the visual
   evidence it needs.
3. **Sources** — follow `meta/skills/writing-lab-report/references/research.md`.
4. **Draft** — use `prose-id` then `prose-academic`: prose, not labels; every claim
   has evidence.
5. **Compile and layout QA** — `typst compile report.typ report.pdf`, render
   every page with `typst compile report.typ 'page-{p}.png' --format png`,
   inspect using
   `meta/skills/writing-lab-report/references/compile-gate.md`.
6. **Review** — run the gate in
   `meta/skills/writing-lab-report/references/review.md` (profile-conditional:
   a codelab has no TOC and ends with `Penutup`).
7. **Handoff** — copy the PDF to the submission location, record verification
   and remaining limits. Do not push.

Keep `NOTES.md`, `TASK.md`, and `REPORT_GUIDE.md` on disk; do not put them in
the PDF or submission bundle unless the course asks.

## 5. Checks

```bash
python3 scripts/check-skills.py     # skills + .agents/skills symlinks
python3 scripts/check-links.py .    # markdown links (also reference definitions)
python3 scripts/check-links.py . && python3 scripts/check-skills.py
```

For prose checks on a draft (not the PDF):
`python3 meta/skills/prose-academic/scripts/check.py <file>` and
`python3 meta/skills/prose-academic/scripts/check-style.py --ragam resmi
<file>`.

## 6. Troubleshooting

- **Package not found** — check the symlink above; for `lab-report 0.3.0`
  make sure `packages/lab-report/0.3.0/vendor/` exists (it is tracked in Git).
- **Old reports use `references.bib`** — valid; Typst reads `.bib` and
  `.yaml`. New reports use Hayagriva `references.yaml` unless the course says
  otherwise.
- **Typography differs by course** — read the course-specific file; PPWL is
  Times New Roman 11pt / 3-2-2-2 margins, PPPBD is codelab Arial 11pt / 2.5 cm.
- **TOC missing in Zathura** — open the PDF in a browser; Zathura may fail to
  render the outline page. The PDF is fine.
- **Typst version** — the repo pins Typst 0.15.1 (`mise.toml`, `flake.nix`);
  `fletcher 0.6.0` needs 0.15.
