---
name: writing
description: >
  Write and revise Indonesian academic prose for computer science, IT, and
  software engineering lab reports. Removes AI-slop, keeps technical terms in
  English, and enforces specific, evidence-based, human-sounding prose. Use
  before proofreading and before the final review.
---

# Writing

This skill is the prose layer of the lab-report pipeline. It does not decide
the report structure; it makes the prose specific, readable, and free of the
patterns that make text sound machine-generated.

## Non-negotiables

1. **Do not use explicit What/Why/How labels.** No “Apa itu”, “Mengapa”,
   “Bagaimana”, “Troubleshooting”, or “Pembahasan” as bold lead-ins. The
   explanation must flow as prose. A reader should learn what it is, why it
   matters, and how it works without being told the labels.
2. **No meta-commentary about the document.** Do not write “Laporan ini
   menjelaskan…”, “Bagian ini membahas…”, “Pada bagian sebelumnya…”, or “Dapat
   disimpulkan bahwa…”. Start with the subject.
3. **No module references.** Do not write “Modul meminta…”, “Latihan modul”,
   “lihat modul”, or `module_pN`. The report must stand alone.
4. **Specific over generic.** Replace “beberapa”, “berbagai”, “signifikan”,
   “optimal”, and “penting” with a number, a name, a command, a file path, or a
   test result.
5. **Technical terms stay in English when that is what practitioners read.**
   Keep `query`, `query builder`, `filter`, `sorting`, `pagination`, `slug`,
   `eager loading`, `route model binding`, `migration`, `seeder`, `pivot`,
   `controller`, `request`, `view`, `draft`, `published`, `state`, `ViewModel`.
   Translate only when the Indonesian term is the natural one.
6. **Formal Indonesian, impersonal.** Use passive voice for procedures. Use an
   active subject when the actor changes the explanation (for example,
   “Laravel mengembalikan 404” when the framework is the actor). Do not use
   “saya”, “aku”, “kita”, “kami”, “penulis”, or “praktikan” unless the course
   explicitly asks for first person.
7. **No fabricated detail.** Do not invent versions, commands, test results,
   screenshots, citations, or user experience. If the source does not provide
   it, leave it out or state the gap.
8. **Every claim has evidence.** Cite official documentation, the repository
   commit, the test output, or the screenshot. Do not use “para ahli”,
   “banyak penelitian”, or “dipercaya bahwa” without a named source.

## AI-slop patterns to remove

### Staging instead of stating

- “bukan X, tetapi Y”, “bukan sekadar X”, “bukan hanya X, tetapi juga Y”,
  “ini bukan tentang X, ini tentang Y”. State Y directly. Keep a contrast only
  when the reader actually believes X.
- One-line closers: “Itulah intinya.”, “Itu yang terpenting.”, “Baca ulang.”,
  “Mari kita renungkan.” Cut them unless they add a new fact.
- Staged openers: “Mari kita bahas…”, “Sebelum masuk lebih jauh…”, “Perlu
  diketahui bahwa…”, “Pada era digital yang berkembang pesat…”, “Seiring
  dengan perkembangan teknologi…”. Start with the subject.
- Fake candor: “jujur saja”, “sebenarnya”, “terus terang”, “perlu diakui”.
- Arguing with no one: “Ini bukan berarti X.”, “Tentu saja bukan X.”, “Ada
  yang mungkin mengatakan…, tetapi…”. Remove the fake objection.

### Rhythm by rule

- Forced triads: three adjectives or three parallel examples that exist only
  to sound complete. Keep three only when there are three distinct facts.
- Every paragraph the same length; every sentence the same shape. Vary.
- Em dashes and en dashes as the default connector. Use commas, colons, or
  periods. Keep dashes inside code, paths, and ranges.
- Bold labels on every list item. Use bold only for a term the reader must
  find again, and use it sparingly.

### Inflation and borrowed authority

- “menjadi tonggak”, “memainkan peran penting”, “membuka jalan”, “menunjukkan
  pentingnya”, “mencerminkan perkembangan”, “di era yang semakin…”.
- “para ahli”, “banyak penelitian”, “studi menunjukkan”, “dipercaya bahwa”
  without a citation.
- “sangat”, “amat”, “begitu”, “luar biasa”, “revolusioner”, “canggih”,
  “powerful”, “seamless”, “robust”, “cutting-edge”.
- “Dapat disimpulkan bahwa…”, “Pada akhirnya…”, “Yang terpenting adalah…”.
  End on a concrete fact or implication.

### Stock words and phrases

Remove or replace: `delve`, `leverage`, `robust`, `pivotal`, `crucial`,
`seamless`, `landscape`, `tapestry`, `testament`, `underscore`, `showcase`,
`intricate`, `meticulous`, `vibrant`, `enhance`, `foster`, `navigate`, `realm`,
`moreover`, `furthermore`, `additionally`, `in conclusion`,
`it is important to note`, `needless to say`, `of course`, `obviously`.

Indonesian equivalents: “mendalam”, “krusial”, “penting untuk dicatat”,
“selain itu”, “dengan demikian”, “pada akhirnya”, “tidak dapat dipungkiri”,
“merupakan”, “bertujuan untuk”, “dapat disimpulkan bahwa”, “sebagai bentuk”,
“dalam rangka”, “guna”, “yakni”, “adapun”. Use the plain verb instead.

### Chatbot residue and document narration

Remove: “Tentu”, “Baik”, “Berikut adalah”, “Semoga membantu”, “Silakan
dikembangkan”, “Jika Anda ingin…”, “Pada bagian ini akan dijelaskan…”,
“Laporan ini disusun untuk…”, “Penulis berharap…”.

## Sentence and paragraph rules

- One idea per paragraph. Start with a claim or a fact, then add the mechanism,
  then the consequence.
- Average 15–22 words per sentence. Split sentences over 30 words. One
  subordinate clause is usually enough.
- Use concrete nouns and strong verbs. Replace “melakukan pengujian” with
  “menguji”, “memberikan penjelasan” with “menjelaskan”, “membuat keputusan”
  with “memutuskan”.
- Prefer a direct verb over a nominalization: “mengubah” not “melakukan
  perubahan”, “mengurutkan” not “melakukan pengurutan”.
- Vary openings. Do not start five paragraphs with “Pada”, “Dalam”, or
  “Selain itu”.
- Connect paragraphs by content: repeat the key noun, answer the question the
  previous paragraph raised, or state the consequence. Do not rely on
  “Pertama, kedua, ketiga” or “Selain itu” as the default transition.
- Do not use bullet lists for prose. Use a list only for steps, requirements,
  or a set of independent items. A codelab may use numbered steps.

## What “implicit What/Why/How” looks like

Bad:

> **Apa itu.** Validasi memeriksa input.
>
> **Mengapa.** Validasi mencegah data tidak valid.
>
> **Bagaimana.** `$request->validate([...])` mengembalikan data.

Good:

> Validasi memeriksa input sebelum data mencapai database. Pada aplikasi ini,
> `$request->validate([...])` mengembalikan array yang sudah lolos aturan
> `required`, `nullable`, `in`, `url`, dan `exists`; jika ada aturan yang
> gagal, Laravel mengembalikan pengguna ke form dengan pesan kesalahan. Aturan
> `in:published,draft`, misalnya, menjaga status proyek tetap berada di dua
> nilai yang dikenal aplikasi, sehingga query `published()` tidak pernah
> menemukan status lain.

The reader learns what validation is, why it matters, and how it works without
three labels.

## Multimodal balance

Dense explanation needs a visual: a flow diagram for a mechanism, a table for
parameters or versions, a screenshot for a UI state, or a code block for the
implementation. Aim for one useful visual every two or three dense paragraphs.
The visual must add information; a colored ornament, decorative divider, or
icon that only fills space is noise. Do not replace an explanation with a
checklist of section names.

Do not create sections that exist only to satisfy a checklist: no
`Cocokkan kode akhir`, `Ringkasan penugasan`, `Tabel sembilan konsep`,
`Batas hasil praktikum`, or duplicated `Lampiran` unless the course requires
them. End with a `Penutup` that explains the components and any real limitation
in prose.

## Revision workflow

1. Read the whole section. Mark every staged label, generic claim, stock word,
   and unsupported assertion.
2. Rewrite the paragraph around its main claim. Do not patch word by word.
3. Check that every fact, number, name, command, citation, and code identifier
   survives the rewrite. A lost fact is an error.
4. Read the result aloud. If a sentence is hard to say, rewrite it.
5. Run the checklist below.

## Checklist

- [ ] No “Apa itu / Mengapa / Bagaimana / Troubleshooting” labels.
- [ ] No “bukan sekadar”, “bukan hanya … tetapi juga”, or fake contrasts.
- [ ] No one-line closers, forced triads, or decorative bold.
- [ ] No stock AI words or generic significance claims.
- [ ] No “Dapat disimpulkan bahwa”, “Pada akhirnya”, or document narration.
- [ ] Every paragraph has a concrete subject, mechanism, or result.
- [ ] Technical terms are in English where natural; no forced translations.
- [ ] Formal Indonesian, impersonal, EYD V; no first/second person.
- [ ] Every claim has a citation, command, test, or screenshot.
- [ ] Read aloud: the prose sounds like a person explaining the work.
