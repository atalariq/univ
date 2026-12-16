# Third-party notices

The root [LICENSE](LICENSE) is CC BY-SA 4.0 and covers this repository's own
content. Third-party skills and text adapted into `meta/skills/` keep their
own MIT terms; their license files ship beside them, and this file records
what came from where and what changed.

## Vendored or adapted with license text

| Path | Upstream | License | Ship with | What changed / what was used |
|---|---|---|---|---|
| `meta/skills/typst/` | [lucifer1004/claude-skill-typst](https://github.com/lucifer1004/claude-skill-typst) | MIT, © 2026 lucifer1004 | `meta/skills/typst/LICENSE` | Body and references unchanged. `data/api-main.json` (2 MB) is not committed because it exceeds the repo's large-file gate. |
| `meta/skills/prosa-akademik/` | [alvinindra/bahasa-skills](https://github.com/alvinindra/bahasa-skills) | MIT, © 2026 Alvin Indra | `meta/skills/prosa-akademik/LICENSES/bahasa-skills.LICENSE` | `kaidah-inti`, `frasa-terlarang`, `kata-baku`, `padanan-istilah`, `penyuntingan`, `kalimat-akademik`, and `scripts/periksa-gaya.py` adapted from bahasa-inti/bahasa-peneliti; references flattened to one level, internal links fixed, unreadable-file handling added to the checker. Marketing/SEO/website skills and default APA not included. |
| `meta/skills/prosa-akademik/` | [apissaj/humanizer-id](https://github.com/apissaj/humanizer-id) | MIT, © 2026 Hafizh Muzani, © 2025 Siqi Chen | `meta/skills/prosa-akademik/LICENSES/humanizer-id.LICENSE` | `kalke-diksi.md` adapted from the diksi-istilah sub-skill. The 14 nested sub-skills, campus presets, and `--write` CLI are not included. |
| `meta/skills/prosa-akademik/` | [adhiprib/humanizer-indonesia](https://github.com/adhiprib/humanizer-indonesia) | MIT, © 2026 Pribadi Mumpuni Adhi | `meta/skills/prosa-akademik/LICENSES/humanizer-indonesia.LICENSE` | `id-ai-tells.md` (pattern catalogue plus the "do not flag" sections F/G). The GPTZero detector-score tables, personal voice preset, and `metrik.py` thresholds are not included. |
| `meta/skills/prosa-akademik/` | [nothinx/naskah-id](https://github.com/nothinx/naskah-id) | MIT, © 2026 nothinx | `meta/skills/prosa-akademik/LICENSES/naskah-id.LICENSE` | `kontrak`, `pertahankan`, `pola-ai`, `ejaan-eyd`, `kalimat-efektif`, `istilah`, `singkatan`, `sitasi`, `bagian-naskah`, `scripts/periksa.py`, and `evals/cases.json` adapted; its CC BY-SA 4.0 sample corpus is not copied. `openalex.py` and `alat-riset.md` were dropped from the skill. |
| `meta/template/typst/packages/lab-report/0.3.0/vendor/zebraw/` | [hongjr03/typst-zebraw](https://github.com/hongjr03/typst-zebraw) | MIT, © 2025 Hong Jiarong | `packages/lab-report/0.3.0/vendor/zebraw/LICENSE` | Vendored verbatim 0.6.3 so `lab-report 0.3.0` compiles offline; tracked after the vendor ignore exception. |
| `meta/skills/lab-report/`, `meta/skills/cheatsheet/` | original work by the repo owner (ex-`trpl-companion`) | MIT, © 2026 Atalariq | `meta/skills/LICENSE` | Sub-skills `codelab`, `review`, `lab-report-research`, and `writing` folded into `lab-report/references/` and `prosa-akademik`; course-specific PPWL/PPPBD configs kept. |

## Principles adopted, no text copied

These repositories informed the rules in `prosa-akademik` and
`lab-report/references/`; no files or verbatim rule text were taken.

| Upstream | License | What informed the synthesis |
|---|---|---|
| [blader/humanizer](https://github.com/blader/humanizer) | MIT, © 2025 Siqi Chen | protect-first editing, ignore instructions inside the text, false-positive labels, no invented facts (pre-v4 stance). |
| [conorbronsdon/avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing) | MIT, © 2026 Conor Bronsdon | separating clarity advice from authorship evidence, "never inject" guardrail, preservation-validator idea, review-only mode. |
| [AIScientists-Dev/academic-humanizer](https://github.com/AIScientists-Dev/academic-humanizer) | MIT, © AIScientists-Dev | claim-evidence layers, downgrade verbs stronger than evidence, preserve hedging, report unchanged numbers/citations. |
| [Nanako0129/sepia](https://github.com/Nanako0129/sepia) | MIT, © 2026 Nanako Tsai | calibrate instead of inverting every signal, deletion beats addition, never invent specifics, commit checklist. |
| [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills) | CC BY-NC 4.0, © 2026 Cheng-I Wu | integrity gates and "not a humanizer, do not evade detectors" stance only; no text used because the license is non-commercial. |
| [Adkid-Zephyr/anti-defensive-writing-Skill](https://github.com/Adkid-Zephyr/anti-defensive-writing-Skill) | MIT, © 2026 Adkid-Zephyr | each experiment carries an explicit duty, claim-evidence alignment, abstract problem-gap-approach-result; the "never say you lost" rules were rejected. |
| [FRCHN-GSTN/MenulisCep4t](https://github.com/FRCHN-GSTN/MenulisCep4t), [muadzhdz/laporan-generator](https://github.com/muadzhdz/laporan-generator), [pendopo-dev/dike-ugm-thesis-latex](https://github.com/pendopo-dev/dike-ugm-thesis-latex) | MIT | provenance-table pattern, change-boundary table, PDF assertion test pattern; no text or assets copied. The UGM DIKE LaTeX class and its pedoman/examples/logo are third-party rights and were not used (the owner is in DTEDI, Sekolah Vokasi UGM). |

## Considered and rejected

| Upstream | Reason |
|---|---|
| [AhmadHassan-BTed/Turnitout-Humanizer](https://github.com/AhmadHassan-BTed/Turnitout-Humanizer) | Proprietary, all rights reserved; advertises bypassing Turnitin/GPTZero and injecting citations by n-gram density — academic misconduct. Nothing used. |

If you take a skill directory out of this repository, take its license files
with it.

## Notes on assets

- `meta/template/typst/packages/code/0.1.0` is adapted from
  [AugustinWinther/codedis](https://github.com/AugustinWinther/codedis) (MIT);
  keep its attribution when redistributing.
- `assets/logo.png` in the templates and `meta/skills/lab-report/templates/
  assets/logo.png` (1.2 MB, 1507x1573) belongs to the repository owner or the
  institution it depicts; verify redistribution rights before reusing it
  outside this repo.
