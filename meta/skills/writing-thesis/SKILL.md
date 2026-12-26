---
name: writing-thesis
description: >-
  Plans, outlines, drafts, and reviews an undergraduate thesis or skripsi in
  Indonesian or English. Consumes prose-id for Indonesian prose and
  prose-academic for Indonesian and English academic rules. Use for proposal,
  chapter drafting, literature review, methods, results, discussion, abstract,
  revisions, or defense preparation (skripsi, tesis S1, proposal skripsi). Not
  for lab reports, codelabs, essays, or a doctoral dissertation.
compatibility: Works in any chat; no shell or Typst needed. Uses prose-academic and prose-id when those skills are available.
license: MIT
metadata:
  version: "0.1.0"
---

# Writing thesis

An undergraduate thesis or skripsi answers a bounded research question with
transparent method and verifiable evidence. This skill owns the thesis genre
and delegates prose, language, and academic integrity to the prose skills.

## Base skills

1. Load `prose-academic` first for integrity, academic register, and output
   language. Indonesian output follows `prose-id` via the extension; English
   output follows
   [english-academic.md](../prose-academic/references/english-academic.md).
2. For report layout and Typst compilation, use `writing-lab-report` when the
   thesis uses that report pipeline; this skill owns the argument and chapters,
   not page geometry.

## Boundaries

- `writing-lab-report` owns practical lab reports and paper profiles.
- `writing-essay` owns shorter argumentative essays.
- `writing-dissertation` owns master's and doctoral dissertations.
- For empirical data analysis, use the user's data and tools; never fabricate
  data, results, or ethics approvals.

## Workflow

1. **Read the assignment and campus guide**: program, language, citation style,
   chapter structure, word limits, ethics requirements, and deadlines. Campus
   rules are variables, not hardcoded assumptions. Mark unknown rules
   `[CHECK: campus guide]`.
2. **Define the research frame**: problem, gap, question or hypothesis,
   objective, scope, and contribution. Distinguish what is known from what is
   claimed. A topic is not a research problem until the gap is stated.
3. **Outline the chapters** (typically I–V or the campus's structure): write
   the question each chapter answers and the evidence it needs. Confirm the
   outline before a long draft when the user is available.
4. **Literature**: synthesise thematically, compare findings, name the gap,
   and cite only verified sources. Do not list one paper per paragraph without
   connecting them.
5. **Method**: design, population/sample, instruments, procedure, analysis,
   ethics, and limitations; enough detail to reproduce or audit. Keep claims
   matching the design (no causal claim from a correlational design).
6. **Draft and review**: write chapter by chapter; for prose use
   `prose-academic`; for numbers, citations, and modality preserve the source.
   Audit claims against evidence before polishing language.
7. **Defense preparation**: produce a short cue card with the research
   question, gap, method, key findings, limitations, contribution, and two
   likely questions; do not write a script to memorise.

## Bilingual rules

- The language is chosen by the program or user, not by the model's default.
  An English thesis still follows the same integrity contract.
- A bilingual abstract must be equivalent, not a second summary with different
  claims or numbers; check decimal separators and terminology.

## Output

- Chapter drafts, an outline, an audit report, or a specific section as asked.
- An evidence/citation gap list with `[NEED DATA]` or `[NEED CITATION]` markers
  where the author must supply something.
- State what is assumed and what still needs campus confirmation.

## Checklist

- [ ] Research gap, question, objective, and contribution align.
- [ ] Every method claim matches the actual design and data.
- [ ] Literature is synthesised by theme with real citations.
- [ ] Results report findings; discussion interprets without overclaiming.
- [ ] Campus format and citation style are checked, not assumed.
- [ ] No fabricated numbers, references, or ethics approval.
- [ ] Abstract ID and EN versions agree if both are required.

## Gotchas

- Do not start Chapter I with a generic "Di era digital" or "In today's
  world"; start from the concrete problem and evidence.
- Do not hide missing data with a confident sentence; mark the gap.
- Do not copy the module or campus guide wording into the thesis.
- Do not use `prose-id` rules for English orthography; switch to
  [english-academic.md](../prose-academic/references/english-academic.md).
