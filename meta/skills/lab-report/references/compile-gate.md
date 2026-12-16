# Compile Gate

## 1. Bibliography checker

```bash
if [ -f references.yaml ]; then
  grep -E '^[A-Za-z0-9_-]+:' references.yaml | sed -E 's/:.*//' | sort > /tmp/bib-keys.txt
elif [ -f references.bib ]; then
  grep -E '^\s*@[A-Za-z]+\{' references.bib | sed -E 's/^\s*@[A-Za-z]+\{([^,]+),.*/\1/' | sort > /tmp/bib-keys.txt
fi
grep -v '^#import' report.typ | grep -oE '@[A-Za-z0-9_-]+' | sed 's/^@//' | grep -v '^preview$' | sort -u > /tmp/used-keys.txt
comm -23 /tmp/bib-keys.txt /tmp/used-keys.txt  # unused entries
comm -13 /tmp/bib-keys.txt /tmp/used-keys.txt  # missing entries
```

This grep is a diagnostic, not a gate: it skips `#import` lines but still
picks up `@` inside code snippets and does not see included `.typ` files. Add
those files to the grep or rely on the Typst compiler for unresolved
references. Warn on missing entries; unused entries are acceptable only if the
report deliberately uses `bib-full: true`.

## 2. Image path checker

```bash
grep -oE 'image\("[^"]+"\)' report.typ | sed -E 's/^image\("//; s/"\)$//' | while IFS= read -r f; do
  [ -f "$f" ] || echo "MISSING: $f"
done
```

Fix missing paths or add the asset. Copy assets into `assets/` instead of
symlinking across repositories.

## 3. Structure checker

```bash
grep -nE '^= ' report.typ
grep -nE '^= (Pengujian|Latihan|Troubleshooting|Adaptasi|Mengapa)' report.typ && echo "META SECTION FOUND"
grep -nE 'Modul meminta|Latihan modul|module_p' report.typ && echo "MODULE REFERENCE FOUND"
grep -c '^#fig\|^#img' report.typ
grep -c '^#tab\|^#tbl' report.typ
grep -n 'appendix:' report.typ
```

Compare the outline against the profile, not against one fixed chapter list.
The `paper` profile uses `Pendahuluan`, `Dasar Teori`, `Hasil dan Pembahasan`,
and `Kesimpulan dan Saran`; the `codelab` profile uses the skeleton in
`references/codelab.md` (no TOC) and ends with `Penutup`; the `article` and
`docs` profiles follow their venue or Diátaxis structure; the course-specific
config wins when it differs. The bibliography is rendered by `report`; the
source may not contain a `= Daftar Pustaka` heading. `Lampiran` is optional and
is passed through `appendix:`. A top-level `Pengujian`, `Latihan`,
`Troubleshooting`, `Adaptasi`, or `Mengapa` section is a failure. A “Modul
meminta…”, “Latihan modul”, or `module_p` reference in the PDF is also a
failure: the report must be self-contained.

## 4. Compile

```bash
typst compile report.typ report.pdf
```

- Success → continue to layout QA.
- Error → read stderr, fix Typst syntax only (never prose). Max 3 iterations.
- Unresolved after 3 → stop and report stderr verbatim.

## 5. Layout QA

```bash
typst compile --format png --ppi 110 report.typ "/tmp/opencode/report-{p}.png"
```

Inspect every page:

- profile-specific items below apply only when the active profile requires
  them (codelab has no TOC and no first-line indent; see `references/codelab.md`);
- paper paragraphs use 17pt first-line indent and 0.65em spacing; no paragraph
  boundary overlaps;
- captions, table cells, and bibliography entries are not first-line indented;
- bibliography access dates render; `references.yaml` uses `url: { value, date }`,
  not `urldate`;
- appendix comes before the bibliography (IEEE order) and holds raw data only;
- code blocks have explicit above/below spacing and do not touch the preceding
  paragraph;

- no table overflows into the next column; tables use booktabs;
- no code block file badge is orphaned at the bottom of a page;
- code blocks use Zebraw with line numbers, zebra rows, plain file header, no border;
- code blocks are non-breakable and fit one page;
- no heading is stranded at the bottom of a page;
- no unexplained half-empty page (chapter break or a full-page figure is a
  reason);
- captions stay with their figures/tables;
- TOC starts on its own page; TOF/TOT only when justified by the >5 entry threshold;
- page number is plain and centered; cover unnumbered; content starts at 1;
- figures are 70–80% width and readable at print size;
- code blocks use Zebraw 8.5–9pt; line numbers are PDF artifacts and copy-safe.

Record the result in `NOTES.md`. A successful compile is not a layout pass.
