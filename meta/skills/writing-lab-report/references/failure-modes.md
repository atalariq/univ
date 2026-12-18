# Failure Modes to Avoid

| Failure | Consequence | Prevention |
|---|---|---|
| Writing for the rubric | Checklist-shaped report | Write for the reader; use task-based subsections |
| Module TOC as report structure | Meta sections such as Pengujian/Latihan/Adaptasi | Integrate testing, Latihan, and adaptations into the task |
| Meta table in the PDF | Report reads like completion proof | Keep the module checklist in `NOTES.md` |
| Forced translation | Awkward prose | Keep technical terms in English when that is what practitioners read |
| Code header orphan | Broken page flow | `codeblock` is non-breakable by default; split long code |
| Line numbers in the code selection | Copying code also copies the numbers | Use Zebraw; line numbers are PDF artifacts |
| Border around every code block | Looks like a widget, not a paper | Use Zebraw `clean`; no border |
| Explicit “Apa itu / Mengapa / Bagaimana” labels | Reads like a checklist, not prose | Explain the concept in flowing paragraphs |
| Long identifier in a narrow table | Table overflow | Put it in a code block or a full-width paragraph |
| Compile-only QA | Overflow and orphan headers unnoticed | Render every page to PNG and inspect |
| Missing citation | Grading deduction | `@citekey` for every framework claim |
| Missing `repo_pN` | Unverifiable claim | Full 40-character SHA and access date |
| `saya` / `kita` in prose | Register violation | Run the pronoun checklist before output |
| No editorial pass | Bloated, repetitive report | Cut 20–30%, merge overlapping subsections |
| Over-abstracted template | Unpredictable layout | Use the 0.5.0 components directly |
| Module references in the PDF | Report depends on an external document | Explain the concept in `Dasar Teori`; keep mapping in `NOTES.md` |
| Long code header | Collides with the language label | Use a short basename header; put the full path in prose |
| Grid tables | Looks like a spreadsheet, not a paper | Use booktabs |
| Header/footer text in a paper-style report | Looks generic and wastes space | Leave header/footer `none`; the page number stays a plain centered number as the profile requires |
| Oral-exam or process docs in the report folder | Clutter; the report is the deliverable | Keep `NOTES.md`, `TASK.md`, `LESSONS.md`, `REPORT_GUIDE.md` on disk; do not put them in the PDF or submission bundle |
| Using 0.3.0 `full`, `minimal`, `col`, `code-figure`, or `#include-code` | 0.5.0 compile fail | Use `report`, `cover`, `#codeblock`, `#fig`, `#tab`, `#flow`, `appendix` |
| Redefining `img` / `tbl` | Infinite recursion | Use `img.with(...)` / `tbl.with(...)` |
| One giant code block | Hard to read; page overflow | Split into logical chunks with a short badge each |
| Missing `#pagebreak()` before Hasil/Kesimpulan | Cramped chapter flow | Add the break before the main sections |
| Hex `#` in prose | Compile fail | Strip `#` in prose |
| `<` in prose | “Unclosed label” | Use words or `\<` |
| Missing image path | Compile fail | Check every `image("...")` path |
| Heading stranded at page bottom | Broken flow | Re-render and adjust the page break |
| Half-empty page without a reason | Looks unfinished | Chapter break or full-page figure is a reason; otherwise fix it |
