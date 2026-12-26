---
name: writing-essay
description: >-
  Plans, drafts, and reviews academic essays in Indonesian or English. Consumes
  prose-id for Indonesian prose and prose-academic for both Indonesian and
  English academic rules. Use for argumentative essays, coursework essays,
  academic op-eds, or essay revisions (esai, esai akademik, esai argumentatif).
  Not for lab reports, theses, dissertations, or research papers.
compatibility: Works in any chat; no shell or Typst needed. Uses prose-academic and prose-id when those skills are available.
license: MIT
metadata:
  version: "0.1.0"
---

# Writing essay

An academic essay makes one arguable claim and defends it with evidence. This
skill owns the essay genre and delegates language and academic integrity to the
prose skills.

## Base skills

1. Load `prose-academic` first for academic integrity and output-language
   rules. For Indonesian, follow its `prose-id` base; for English, follow
   [english-academic.md](../prose-academic/references/english-academic.md).
2. The output language follows the user and the assignment. Ask once when the
   language or essay type is unclear; otherwise infer from the prompt.

## Boundaries

- For a lab report or paper with methods and data, use `writing-lab-report`.
- For an undergraduate thesis use `writing-thesis`; for a master's or doctoral
  dissertation use `writing-dissertation`.
- For a short opinion post or blog, use the appropriate prose skill instead of
  this academic genre.

## Workflow

1. **Clarify the task**: question or prompt, reader, length, citation style,
   language, and the course or publication constraints. Do not invent a rubric.
2. **Build the argument**: write the central claim in one sentence; list the
   reasons and the evidence for each; list the strongest counterargument and
   how the essay answers it.
3. **Outline**: introduction ending in the thesis, two to four body sections
   with one claim each, counterargument or limitation, conclusion. An outline
   is a plan, not a table of contents to paste into the essay.
4. **Evidence map**: for each claim record the source, page or data point and
   what it actually supports. Use only verified sources; mark gaps
   `[PERLU RUJUKAN: ...]` / `[NEED CITATION: ...]` rather than inventing one.
5. **Draft**: open each paragraph with a claim, support it with evidence,
   explain the link, then hand off to the next paragraph. Use `prose-academic`
   (Indonesian via `prose-id`, English via
   [english-academic.md](../prose-academic/references/english-academic.md)) for
   style.
   Do not add headings unless the genre or assignment uses them.
6. **Revise**: check thesis, evidence, reasoning, counterargument, paragraph
   unity, cohesion, citation completeness, and language. Remove any sentence
   that repeats the same point in a grander tone.

## Output

- The essay in the requested language and format, with citations that match
  the requested style.
- A short note only when something remains unverified, assumed, or missing
  (`[PERLU DATA: ...]` / `[NEED DATA: ...]`), not a general pep talk.

## Checklist

- [ ] The thesis is arguable, specific, and appears early.
- [ ] Every body paragraph has one claim and evidence; no paragraph is a
  biography of a source.
- [ ] The strongest objection is stated fairly and answered.
- [ ] Citations are real and consistent; quotations preserve exact wording.
- [ ] No fabricated statistics, anecdotes, or references.
- [ ] No stock AI phrasing, forced triads, or empty significance claims.

## Gotchas

- A literature summary is not an argument; connect every source to the claim.
- Do not turn the essay into a list of headings unless the assignment wants
  headings.
- Do not switch languages halfway; a bilingual abstract belongs to a paper,
  not an essay.
- Do not invent a source to fill a gap; mark it and ask.
