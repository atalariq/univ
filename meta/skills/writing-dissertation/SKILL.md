---
name: writing-dissertation
description: >-
  Plans, drafts, and reviews a master's or doctoral dissertation in English or
  Indonesian. Consumes prose-id for Indonesian prose and prose-academic for
  both languages. Use for dissertation proposals, literature synthesis,
  theoretical framing, methodology, findings, contribution, publication
  planning, and defense preparation (disertasi, tesis S2, proposal riset). Not
  for undergraduate theses, lab reports, or short essays.
compatibility: Works in any chat; no shell or Typst needed. Uses prose-academic and prose-id when those skills are available.
license: MIT
metadata:
  version: "0.1.0"
---

# Writing dissertation

A master's or doctoral dissertation makes a defensible, original contribution
and demonstrates command of the field. This skill owns the dissertation genre
and delegates language and integrity to `prose-academic`.

## Base skills

1. Load `prose-academic` first: integrity contract, academic register, output
   language, and hedging rules. Indonesian output uses `prose-id` via the
   extension; English output uses
   [english-academic.md](../prose-academic/references/english-academic.md).
2. For a master's thesis (S2), adapt chapter depth and contribution to the
   program's requirements rather than copying PhD structure.

## Boundaries

- `writing-thesis` handles undergraduate skripsi/S1.
- `writing-essay` handles short essays; `writing-lab-report` handles report
  layout and practical reports.
- This skill does not invent a theoretical contribution, data, or findings. It
  structures, challenges, and edits what the researcher can defend.

## Workflow

1. **Frame the contribution**: research problem, field-level gap, question,
   theoretical or practical contribution, scope, and audience. State why the
   contribution matters beyond describing a case.
2. **Map the argument**: link research question to framework, method, evidence,
   analysis, and conclusion. Record assumptions and rival explanations.
3. **Literature synthesis**: organise by debate, concept, or method; show
   convergence and disagreement; identify the unresolved gap; do not produce an
   annotated bibliography disguised as a review.
4. **Design and method**: justify design choices, sampling/recruitment, data
   sources, instruments, analysis, validity or trustworthiness, ethics, and
   limits. Include data management and reproducibility where relevant.
5. **Chapter drafting**: follow the program's chapter convention; use
   `prose-academic` for prose and citations. Keep claims, statistics, and
   quotations traceable to sources or data; mark gaps instead of filling them.
6. **Critical review**: check whether each chapter answers its research
   sub-question and whether the conclusion is supported by evidence. Run a
   pre-defense audit with likely examiner questions and limits.
7. **Publication planning**: for article-based dissertations, map each paper to
   a research question and contribution; keep one citation style and avoid
   salami slicing or duplicate publication.

## Language and venue

- English is the default for international submission when the user asks for
  English; Indonesian follows the program conventions. Match the exact target
  style (APA, IEEE, Harvard, Chicago) and keep one spelling system.
- Do not use Indonesian orthography rules for English output. Quote
  technical terms accurately; define them at first use.

## Output

- The requested chapter, synopsis, proposal, outline, or audit, with a clear
  distinction between claim, evidence, assumption, and open gap.
- A concise record of unresolved methodological or citation gaps.

## Checklist

- [ ] The gap is specific and the contribution is defensible.
- [ ] Research question, method, data, analysis, and conclusion connect.
- [ ] Literature covers disagreement, not only supporting studies.
- [ ] Ethics, limitations, and rival explanations are addressed honestly.
- [ ] Citations are real, consistent, and complete.
- [ ] Language, spelling, and citation style are uniform.

## Gotchas

- Grand claims ("bridges the gap between A and B") need evidence; do not let
  the conclusion outrun the design.
- A literature review is an argument about the state of the field, not a list
  of summaries.
- Do not translate a dissertation into English mechanically; rewrite to the
  English academic register while preserving claims and citations.
- A proposal is not a paper; do not report invented results.
