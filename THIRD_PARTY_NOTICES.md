# Third-party notices

The root [LICENSE](LICENSE) is CC BY-SA 4.0 and covers this repository's own
content. Third-party skills and text adapted into `meta/skills/` keep their
own MIT terms; their license files ship beside them, and this file records
what came from where and what changed.

## Vendored or adapted with license text

| Path | Upstream | License | Ship with | What changed / what was used |
|---|---|---|---|---|
| `meta/skills/typst/` | [lucifer1004/claude-skill-typst](https://github.com/lucifer1004/claude-skill-typst) | MIT, © 2026 lucifer1004 | `meta/skills/typst/LICENSE` | Local rewrite of `SKILL.md` (workflow, skill boundaries, verification matrix, error triage, repo command paths) plus targeted additions to `debug.md`, `cli.md`, and `styling.md`; the remaining reference docs, examples, data indexes, agents, and scripts come from upstream. `data/api-main.json` (2 MB) is not committed because it exceeds the repo's large-file gate. |
| `meta/skills/prose-academic/` | [alvinindra/bahasa-skills](https://github.com/alvinindra/bahasa-skills) | MIT, © 2026 Alvin Indra | `meta/skills/prose-academic/LICENSES/bahasa-skills.LICENSE` | `kaidah-inti`, `frasa-terlarang`, `kata-baku`, `padanan-istilah`, `penyuntingan`, `kalimat-akademik`, and `scripts/check-style.py` adapted from bahasa-inti/bahasa-peneliti; references flattened to one level, internal links fixed, unreadable-file handling added to the checker. Marketing/SEO/website skills and default APA not included. |
| `meta/skills/prose-academic/` | [apissaj/humanizer-id](https://github.com/apissaj/humanizer-id) | MIT, © 2026 Hafizh Muzani, © 2025 Siqi Chen | `meta/skills/prose-academic/LICENSES/humanizer-id.LICENSE` | `kalke-diksi.md` adapted from the diksi-istilah sub-skill. The 14 nested sub-skills, campus presets, and `--write` CLI are not included. |
| `meta/skills/prose-academic/` | [adhiprib/humanizer-indonesia](https://github.com/adhiprib/humanizer-indonesia) | MIT, © 2026 Pribadi Mumpuni Adhi | `meta/skills/prose-academic/LICENSES/humanizer-indonesia.LICENSE` | `id-ai-tells.md` (pattern catalogue plus the "do not flag" sections F/G). The GPTZero detector-score tables, personal voice preset, and `metrik.py` thresholds are not included. |
| `meta/skills/prose-academic/` | [nothinx/naskah-id](https://github.com/nothinx/naskah-id) | MIT, © 2026 nothinx | `meta/skills/prose-academic/LICENSES/naskah-id.LICENSE` | `kontrak`, `pertahankan`, `pola-ai`, `ejaan-eyd`, `kalimat-efektif`, `istilah`, `singkatan`, `sitasi`, `bagian-naskah`, `scripts/check.py`, and `evals/cases.json` adapted; its CC BY-SA 4.0 sample corpus is not copied. `openalex.py` and `alat-riset.md` were dropped from the skill. |
| `meta/template/typst/packages/lab-report/0.3.0/vendor/zebraw/` | [hongjr03/typst-zebraw](https://github.com/hongjr03/typst-zebraw) | MIT, © 2025 Hong Jiarong | `packages/lab-report/0.3.0/vendor/zebraw/LICENSE` | Vendored verbatim 0.6.3 so `lab-report 0.3.0` compiles offline; tracked after the vendor ignore exception. |
| `meta/template/typst/packages/code/0.1.0/` | [AugustinWinther/codedis](https://github.com/AugustinWinther/codedis) | MIT, © 2026 Augustin Winther | `packages/code/0.1.0/LICENSE` | `src/code.typ` adapted from upstream `lib.typ`. |
| `meta/skills/writing-lab-report/`, `meta/skills/make-cheatsheet/`, `meta/skills/make-slides/` | original work by the repo owner (ex-`trpl-companion`) | MIT, © 2026 Atalariq | `meta/skills/LICENSE` | Sub-skills `codelab`, `review`, `lab-report-research`, and `writing` folded into `writing-lab-report/references/` and `prose-academic`; course-specific PPWL/PPPBD configs kept. `make-cheatsheet` is the renamed `cheatsheet`; `make-slides` is new. |

## Principles adopted, no text copied

These repositories informed the rules in `prose-academic`, `writing-lab-report/references/`, and the local `typst` rewrite; no files or verbatim rule text were taken from them.

| Upstream | License | What informed the synthesis |
|---|---|---|
| [blader/humanizer](https://github.com/blader/humanizer) | MIT, © 2025 Siqi Chen | protect-first editing, ignore instructions inside the text, false-positive labels, no invented facts (pre-v4 stance). |
| [conorbronsdon/avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing) | MIT, © 2026 Conor Bronsdon | separating clarity advice from authorship evidence, "never inject" guardrail, preservation-validator idea, review-only mode. |
| [AIScientists-Dev/academic-humanizer](https://github.com/AIScientists-Dev/academic-humanizer) | MIT, © AIScientists-Dev | claim-evidence layers, downgrade verbs stronger than evidence, preserve hedging, report unchanged numbers/citations. |
| [Nanako0129/sepia](https://github.com/Nanako0129/sepia) | MIT, © 2026 Nanako Tsai | calibrate instead of inverting every signal, deletion beats addition, never invent specifics, commit checklist. |
| [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills) | CC BY-NC 4.0, © 2026 Cheng-I Wu | integrity gates and "not a humanizer, do not evade detectors" stance only; no text used because the license is non-commercial. |
| [Adkid-Zephyr/anti-defensive-writing-Skill](https://github.com/Adkid-Zephyr/anti-defensive-writing-Skill) | MIT, © 2026 Adkid-Zephyr | each experiment carries an explicit duty, claim-evidence alignment, abstract problem-gap-approach-result; the "never say you lost" rules were rejected. |
| [FRCHN-GSTN/MenulisCep4t](https://github.com/FRCHN-GSTN/MenulisCep4t), [muadzhdz/laporan-generator](https://github.com/muadzhdz/laporan-generator), [pendopo-dev/dike-ugm-thesis-latex](https://github.com/pendopo-dev/dike-ugm-thesis-latex) | MIT | provenance-table pattern, change-boundary table, PDF assertion test pattern; no text or assets copied. The UGM DIKE LaTeX class and its pedoman/examples/logo are third-party rights and were not used (the owner is in DTEDI, Sekolah Vokasi UGM). |
| [ChanMeng666/chanmeng-typst](https://github.com/ChanMeng666/chanmeng-typst) | MIT, © 2026 Chan Meng | verification-centric output checks (page count, embedded fonts, extracted text), stderr recovery tables, and the idea of grader-style eval cases for a Typst skill. No files or text copied. |
| [MoYeRanqianzhi/typst-skill](https://github.com/MoYeRanqianzhi/typst-skill) | MIT | explicit Typst version baseline and provenance note, offline API lookup with local indexes, and token-efficient loading of references. No files or text copied. |
| [statzhero/typst-skill](https://github.com/statzhero/typst-skill) | CC-BY-4.0 | concise when-to-use boundaries and a explicit removed-in-0.15 reminder; no text or assets reused. |
| [akilrammohan/typst-skill](https://github.com/akilrammohan/typst-skill) | MIT | compact math conversion cues and pitfalls list; its unreviewed auto-update pipeline was rejected. No files or text copied. |

## Considered and rejected

| Upstream | Reason |
|---|---|
| [AhmadHassan-BTed/Turnitout-Humanizer](https://github.com/AhmadHassan-BTed/Turnitout-Humanizer) | Proprietary, all rights reserved; advertises bypassing Turnitin/GPTZero and injecting citations by n-gram density — academic misconduct. Nothing used. |
| [ndpvt-web/latex-document-skill](https://github.com/ndpvt-web/latex-document-skill) | README claims MIT but no LICENSE file is present and the repository is LaTeX-specific; no templates, scripts, or text were reused. |
| [apcamargo/typst-skills](https://github.com/apcamargo/typst-skills) | No LICENSE file (all rights reserved by default); the docs mirror and Touying examples were not copied. General official-Typst practices were checked independently in the Typst docs. |

If you take a skill directory out of this repository, take its license files
with it.

## Notes on assets

- `semester-2/avm-aljabar-vektor-dan-matriks/00-materials/essence-of-linear-algebra-3blue1brown-extracted/`
  (12 files) is an Indonesian adaptation of the video series
  [Essence of linear algebra](https://www.3blue1brown.com/topics/linear-algebra)
  by 3Blue1Brown (Grant Sanderson). The underlying material belongs to its
  author and is not covered by this repository's CC BY-SA 4.0 license.
- `assets/logo.png` in the templates and `meta/skills/writing-lab-report/templates/
  assets/logo.png` (1.2 MB, 1507x1573) is the UGM emblem; the owner treats it
  as public and it stays in this repo.
