---
name: lab-report-research
description: >
  Find, verify, and map credible sources for Indonesian computer science, IT,
  and software engineering lab reports. Use before drafting theory or
  discussion, and again before final citation review. For general research
  notes outside a lab report, use the global research skill instead.
---

# Research

This skill keeps the report credible. It decides which sources are acceptable,
how to search, how to extract evidence from the module and code, and how to
record the claim-to-source map.

## Source hierarchy

Use sources in this order:

1. **The module and the repository at the cited commit.** They define what was
   built. Read the module pages and the code, not a summary of them.
2. **Official documentation and standards.** PHP Manual, Laravel docs, MDN,
   MySQL/MariaDB reference, Android/Kotlin/Gradle docs, Java docs, RFCs, W3C.
3. **Peer-reviewed papers and textbooks.** IEEE, ACM, Springer, Elsevier,
   university press. Use them for concepts that official docs do not explain.
4. **Maintainer blogs, changelogs, issue trackers, and release notes.** Use
   them for version-specific behavior; verify against the code.
5. **Reputable tutorials and community answers.** Use only when the higher
   tiers do not cover the point, and cite the specific page.

Do not cite content farms, AI-generated summaries, SEO listicles, or
unattributed “expert” claims. A source that cannot be opened and checked is not
a source.

## Search strategy

- Search the exact version used by the project: “Laravel 13 pagination”,
  “PHP 8.5 closures”, “Android Gradle Plugin 9.3 ViewBinding”, not just
  “Laravel pagination”.
- Prefer the official reference page over a tutorial. If the official page is
  too abstract, use the tutorial only for an example and cite the official page
  for the rule.
- For error messages, search the exact string and read the maintainer issue or
  the framework source. Record the version and the resolution.
- For Android, use the Android Developers reference, Kotlin docs, Gradle docs,
  and the AndroidX release notes. For Compose, use the Compose documentation
  and the BOM/version mapping.
- For web, use MDN for HTTP/HTML/CSS/JS and the framework docs for framework
  behavior. Do not use MDN for Laravel-specific behavior.

## Evidence extraction

For each section, record:

| Field | Content |
|---|---|
| Claim | The sentence or fact the report will assert |
| Source | Official page, module page, code path, test name, command output |
| Version | PHP/Laravel/Android/Gradle/library version, if relevant |
| Date | Access date for web sources |
| Verification | How the claim was checked (read, ran, tested, screenshot) |
| Limits | What the source does not prove |

The module is authoritative for scope and steps. The repository is
authoritative for how the application actually runs. When they differ, describe
the difference and follow the repository, with the reason.

## Citation map

- Every framework, standard, security, or version-specific claim gets a
  citation. A command, test result, or screenshot is evidence; it does not need
  a bibliographic citation unless it comes from a source.
- Cite the repository at a full 40-character commit SHA. Do not cite a branch
  name as the source of behavior.
- Do not cite the module in the PDF if the report is self-contained; use the
  module for scope and keep the mapping outside the PDF. Cite official docs for
  the concepts.
- Use IEEE for PPWL and for computer science unless the course says otherwise.
  Use the course-specific config for the exact style.
- Every entry in the bibliography must be cited in the text. Every citation
  must resolve to an entry. Remove unused entries.
- Include access dates for web sources. Include version numbers for software
  documentation.

## Parallel research with subagents

Use parallel subagents when the report has independent research areas:

- one subagent for the module and assignment scope;
- one for the code paths and tests;
- one for official documentation and standards;
- one for Android/Compose or web-specific references, depending on the course.

Give each subagent a narrow question, the exact files or URLs to read, and the
output format (claim, source, version, verification, limits). Merge the results
into one citation map. Do not let a subagent invent a source or a version.

## Quality checks

- [ ] Every factual claim has a named source, command, test, or screenshot.
- [ ] Official docs are preferred over tutorials.
- [ ] Versions match the project and the module.
- [ ] Web sources have access dates.
- [ ] The repository citation uses the full SHA.
- [ ] No “para ahli”, “banyak penelitian”, or unattributed authority.
- [ ] No source is cited that was not opened and checked.
- [ ] The bibliography has no unused entries and no missing entries.
- [ ] The report does not depend on the module to explain a concept.
