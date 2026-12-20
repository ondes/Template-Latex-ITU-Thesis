# Plan: align with the March 2026 ITU manual and LEE template v2.0.0

- **Date:** 2026-12-20
- **Branch:** `bar/itu_lee_updates_2026march`
- **Baseline:** `main` @ [`ab19fbb`][base]
- **Status:** in progress on this branch, not pushed. Recommendations D1(a), D2 and D3 are applied; section 9 lists the commits and what is still open.
- **Updated:** 2026-12-20, after ten issues were closed (section 5) and after the first fixes (section 9).
- **Related:** [open issues review](2026-12-20_open-issues-review.md)

## 1. Sources

| Ref | Document | Version | Where |
|---|---|---|---|
| **M** | *ITU Thesis and Dissertation Writing Manual* (English) | March 2026; valid after Senate meeting 908 of 26 March 2026; 67 pages | <https://lee.itu.edu.tr/belgeler>; local copy in `.official_docs/` |
| **O** | Official LaTeX thesis template | v2.0.0, October 2026; MIT licence, © 2026 Tolga Ovatman | Same page; local copy in `.official_docs/` |

- **M** is cited by body section and PDF page, e.g. "§2.5 (p. 20)". Its contents page numbers some sections differently from the body (see U5).
- **O** is cited by line of `ituthesis.cls` in the folder `ITU Graduate Thesis Template/APA Style Bib Template`, unless another file is named.
- Our files are linked at the baseline commit. "TT" is `Template-Thesis`, "V2" is `Template-Thesis-V2`.

## 2. Findings in short

- The 2026 manual changes the front matter (covers, approval page, a new declaration page), captions, equation numbers, section names and the reference style. **Neither TT nor V2 follows it.**
- **O** implements most of these rules and builds without errors (English APA 57 pages, English numeric 55 pages).
- **O** has defects of its own: headings can be stranded at a page bottom (U3, U6) and the Turkish list of tables collides at table 100 (U4). All three are fixed in our copy, `Template-Thesis-2026`.
- V2's class differs from the official Turkish class in 2,863 changed lines, so bringing V2 up to date is close to a rewrite.

## 3. Decisions needed first

| ID | Decision | Recommendation |
|---|---|---|
| D1 | Base for the 2026 thesis template: (a) add **O** as a new folder and port our fixes, (b) patch V2, (c) drop thesis templates and point to **O** | (a). **O** already covers most of G1–G6. What remains is U1–U4 and porting our additions (single-source Turkish/English text, landscape handling) |
| D2 | TT and V2 after that: keep as "pre-2026", or remove | Keep one release marked "pre-2026", then remove |
| D3 | Report templates (Proposal, Progress Report, Interim Report): apply thesis rules such as regular equation numbers? | Only the shared defects in G7. **M** covers theses and dissertations only |
| D4 | Undergraduate options and faculty names ([#1][i1]) | Keep in the Interim Report only. **O** is graduate-only |
| D5 | Report U1–U5 to the Graduate School (lee@itu.edu.tr, named in **O**'s README) | Yes, after D1 |

## 4. Gaps by group

### G1. Front matter — covers [#9][i9], [#11][i11]

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Outer cover: emblem, fixed block positions, 2.5 cm side margins | §2.7.2.1 (pp. 30–31) | Yes, L1099 | Old layout, [L1043][tt-cover] | Old layout, [L861][v2-cover] |
| Two inner covers: Author/Advisor lines, degree statement, student number | §2.7.1.2 (pp. 25–29) | Yes, L1116 | Old layout, [L1116][tt-inner] | Old layout, [L999][v2-inner] |
| Approval page: new text, italic title, solid signature lines, only "Date of Defense" | §2.8 (pp. 32–35) | Yes, L1169 | Old page, [L1266][tt-onay] | Old page, [L1203][v2-onay] |
| Declaration of academic integrity page | §2.9 (pp. 36–37) | Yes, L1203 | Missing | Missing |
| Dedication vertically centred, right-aligned, bold italic | §3.2 (p. 41) | 130 mm from top, L1144 | Upper third, [L1401][tt-ded] | Not checked, [L1358][v2-ded] |
| No printed page number before the preface; preface is xi (ix without dedication) | §2.5 (p. 19) | Yes (measured) | Prints v–viii on the approval and dedication pages and their backs; preface is ix | Same as TT |

### G2. Headings and section names — covers [#14][i14]

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| "PREFACE", not "FOREWORD" | §3.3 (p. 42) | L602 | FOREWORD, [L516][tt-pref] | FOREWORD, [L522][v2-pref] |
| "ABSTRACT" and "ÖZET"; thesis language first | §3.6 (pp. 43–44) | L604–605, L1505 | SUMMARY, [L519][tt-sum] | SUMMARY, [L516][v2-sum] |
| A heading is never the last line of a page | §3.1 (p. 40) | Numbered: 0 of 34 stranded. Starred: 12 of 34 (U3). Heading followed directly by a sub-heading: 25 of 144 (U6). **Fixed in our copy** | 13 of 34, [L808][tt-good]. **Fixed** | 0 of 34 |
| Spacing before/after: L1 72/18 pt, L2 18/12, L3–L4 12/6, L5 6/0 | §3.1 (p. 40) | Set in L785–L895 | Not measured | Not measured |
| Level 5 headings unnumbered and not in the contents | §3.1 (p. 40) | `\subsubsubsection`, L884 | Not checked | Not checked |

Automatic upper case for Level 1 headings ([#3][i3]) is in none of the three; optional.

### G3. Floats, equations and lists — covers [#8][i8], [#18][i18]

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Figure caption **above** the figure | §2.6.2 (p. 22) | L80 | Below, [L76][tt-cap] | Below, [L614][v2-cap] |
| Caption text italic, label bold, centred, ends with a period | §2.6.1–2.6.2 (pp. 20–22) | L79–80 | Text upright | Text upright |
| Equation numbers in regular style | §2.6.3 (p. 23) | Regular | Bold, [defs.tex L79][tt-tag] | Regular |
| Bold only where listed; list-of-tables/figures entries are not listed | §2.3 (p. 17) | Regular, `thesis.tex` L172–175 | Bold label and page number, [L646][tt-lofbold] | Bold |
| List labels do not collide with captions | — | Turkish collides at table x.100 (U4). **Fixed in our copy** | Turkish collides from x.10, [L717][tt-ltab]. **Fixed** | Turkish collides from x.100, [L744][v2-ltab]. **Fixed** |
| Tables without gridlines, three horizontal rules | §2.6.1 (p. 20) | Samples have no vertical rules | Samples have no vertical rules; rule count not checked | Not checked |

### G4. Page layout

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Page number 1.3 cm above the bottom edge | §2.5 (p. 20) | 12.5 mm (U1) | 18.7 mm | 14.1 mm |
| Margins 4 cm inside, 2.5 cm elsewhere | §2.2 (figures, p. 16); §2.7.1.2 (p. 25) | L528–537 | Same, [L446–453][tt-margin] | Not checked |

Page-number values are the bottom of the number's text box in the committed sample PDFs, measured with `pdftotext -bbox`.

### G5. References

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Author–date, APA 7, is the default | §3.10 (pp. 49–55) | `apacite`, `thesis.tex` L168 | Numeric only, `thesis_itubib.bst` | Author–date, `itubib_name.bst` |
| Numeric system only with department approval; entries still in APA 7 form | §3.10.2 (pp. 55–57) | `itubib.bst` | ITU-specific style | `itubib_num.bst` |
| Hanging indent 1.25 cm; entry never split across pages | §3.10.1.3 (pp. 54–55) | L1418–1420 | Not checked | Not checked |

APA 7 conformance of our `.bst` output was not checked.

### G6. Back matter and sample content — relates to [#2][i2]

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Each appendix is a Level 2 heading "Appendix A: Title" under "APPENDICES" | §3.11 (pp. 57–58) | `backmatter/ekler.tex` L1 | "APPENDIX A.1", [appendices.tex][tt-app] | Titles only ("Maps"), [ekler.tex][v2-app] |
| CV: four fixed headings, no photo or personal data | §3.12 (pp. 59–60) | `backmatter/ozgecmis.tex` | Old headings, [resume.tex][tt-cv] | Old headings, [ozgecmis.tex][v2-cv]; `fig/photo.*` still shipped |
| Abbreviations: term and colon bold; non-English full form in italics with translation | §3.5 (p. 43) | `\kisaltma`, `\sembol`, L1362–1366 | Hand-written table | Hand-written table |
| Sample text has an "Ethics Statement" section, a generative AI disclosure and the BAP sentence | §3.9 (pp. 46–49), §4 (p. 61), §6 (p. 67) | `chapters/ch1.tex` | Missing | Missing |

### G7. Report templates

- Not covered by **M**. They stay on the LEE forms, which were not reviewed again here.
- Shared defects, both **fixed** (section 9): stranded headings ([#14][i14]; same macros in all three) and the Turkish table-list width ([#8][i8]).

### G8. Repository

- **Options:** **O** uses `LisansustuEgitim` and `karton`; we use `lisansustu`, `fenbilimleri` and `dijital`. Accept the official names as aliases. *Open.*
- **Licence:** this repository has no licence file. **O**'s MIT notice is kept in `Template-Thesis-2026/LICENSE`. A licence for the rest is *open*.
- **README:** *done* — links, status note and folder table.
- **Sample PDFs:** *done* for all templates; the TT PDFs were stale after [#24][pr24] and [#25][pr25]. `folder_summary.pdf` is *open*: its generator is not in the repository.
- **Checks on pull requests:** build every template in both languages; run the heading and list stress tests; probe the page-number position. The scripts exist locally in `.tmp/scripts/`.

## 5. Old issues against this plan

Eight issues are open. Ten were closed on 2026-12-20.

| Open issue | Outcome |
|---|---|
| [#9][i9], [#11][i11] | Resolved for theses by `Template-Thesis-2026` (G1). TT and V2 keep the old pages as pre-2026 templates |
| [#14][i14] | **Fixed** in all templates (`ec25eb7`, `3f6b085`). Close when the branch is merged |
| [#8][i8] | **Fixed** in all templates (`626b083`, `dbd4768`). Close when the branch is merged |
| [#18][i18] | Resolved for theses by `Template-Thesis-2026` (regular equation numbers). TT stays bold as a pre-2026 template; the reports stay bold (D3) |
| [#2][i2] | Partly by G6 (list macros); automation stays open |
| [#1][i1] | Decision D4 |
| [#3][i3] | Not covered; stays open |

Closed, each with a comment that links to `main` @ `ab19fbb`: [#4][c4], [#6][c6], [#7][c7], [#10][c10], [#12][c12] (not planned), [#13][c13], [#16][c16], [#17][c17], [#19][c19], [#22][c22].

## 6. Points to raise upstream

| ID | Point | Evidence |
|---|---|---|
| U1 | Page number sits 12.5 mm above the bottom edge; **M** says 1.3 cm | M §2.5 (p. 20); O L549 |
| U2 | Heading is "CONTENTS" in **M**, "TABLE OF CONTENTS" in **O** | M p. 5 and §3.1 (p. 40); O L610 |
| U3 | `\section*`, `\subsection*`, `\subsubsection*` can leave a heading as the last line of a page: 12 of 34 in the test. Fix: `3f6b085` | M §3.1 (p. 40); O L806, L840, L881 |
| U4 | Turkish list of tables: "Çizelge 3.100" runs into the caption. Fix: `dbd4768` | `tez.tex` L184 (`\cfttabnumwidth` 5em) |
| U6 | A numbered heading followed directly by a sub-heading can be split across pages: 25 of 144 in the test. The contents then shows the wrong page for the sub-heading (7 cases). Fix: `3f6b085` | M §3.1 (p. 40); O L785–L789 (`\goodbreak` before every heading, contents line outside the heading paragraph) |
| U5 | **M**'s contents page lists 2.7 Equations, 2.8 Covers, 2.9 Approval Page; the body has 2.6.3, 2.7, 2.8. Cross-references such as "see subsection 2.8.1.2" follow the contents numbering | M pp. 5, 23–32 |

## 7. Proposed GitHub issues (not created yet)

1. **Decide base and scope for the 2026 rules** — D1 to D5.
2. **Front matter for the 2026 manual** — G1. Closes #9, #11.
3. **Headings and section names** — G2. Closes #14.
4. **Captions, equation numbers and lists** — G3. Closes #8, #18.
5. **Page layout** — G4.
6. **APA 7 references** — G5.
7. **Back matter and sample content** — G6. Relates to #2.
8. **Report templates: shared fixes** — G7.
9. **Repository: options, licence, README, PDFs, checks** — G8.

## 8. Not reviewed

- The Turkish manual.
- The LEE forms behind the Proposal, Progress Report and Interim Report.
- The official Word templates.
- Heading spacing and reference-list details in our output (marked "not measured" or "not checked" above).

## 9. Progress on this branch

Commits are local on `bar/itu_lee_updates_2026march`.

| Commit | Change | Plan item |
|---|---|---|
| `2cf1a59` | **O** added unmodified as `Template-Thesis-2026` | D1(a) |
| `3f6b085` | `Template-Thesis-2026`: headings stay with the text that follows | U3, U6 |
| `dbd4768` | `Template-Thesis-2026`: list labels fit | U4 |
| `ec25eb7` | TT and the three report classes: headings stay with the text that follows | G2, G7, [#14][i14] |
| `626b083` | TT, V2 and the three report classes: list labels fit | G3, G7, [#8][i8] |
| `52991ee`, `5836e43` | Sample PDFs: ten rebuilt, four added | G8 |
| `0f1420a`, `6d13967` | `Template-Thesis-2026/CHANGES.md`; README | G8, D2 |

Checks, before → after. Headings: stranded as the last line of a page, in a sweep of 34 positions (`\section*`) and 3 × 48 positions (heading directly followed by sub-headings).

| Template | `\section*` | Heading + sub-heading | List labels, 104 tables per chapter |
|---|---|---|---|
| `Template-Thesis-2026`, English | 12 → 0 | 25 → 0 | Touches at x.100 → fits; overfull boxes 16 → 0 |
| `Template-Thesis-2026`, Turkish | 12 → 0 | not built before → 0 | Overlaps at x.100 → fits; overfull boxes 98 → 0 |
| TT | 13 → 0 | 29 → 0 | Turkish: colon collides from x.10 → fits |
| Progress Report | 15 → 0 | 25 → 0 | Turkish: fits after (same code as TT) |
| Proposal, Interim Report | not built before → 0 | not built before → 0 | Same code as TT; not stress-built |
| V2 | 0, unchanged | 0, unchanged | Turkish: overflows at x.100 → fits |

- Every template builds in English and Turkish with 0 errors and 0 undefined references. Page counts are unchanged.
- Contents page numbers of all 280 test headings are correct after the fix (7 were wrong in **O** before).
- Scripts and snippets are local: `.tmp/scripts/`, `.tmp/stress-tests/`.

Still open:

- TT and V2 are not brought to the 2026 rules (G1–G6); `Template-Thesis-2026` replaces them (D1a, D2). Maintainers to confirm.
- Our additions are not ported to `Template-Thesis-2026`: one source for Turkish and English, landscape handling.
- G8: option aliases, repository licence, `folder_summary.pdf`, checks on pull requests.
- D5: U1–U6 are not sent upstream.

[base]: https://github.com/ondes/Template-Latex-ITU-Thesis/tree/ab19fbb
[pr24]: https://github.com/ondes/Template-Latex-ITU-Thesis/pull/24
[pr25]: https://github.com/ondes/Template-Latex-ITU-Thesis/pull/25
[i1]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/1
[i2]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/2
[i3]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/3
[i8]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/8
[i9]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/9
[i11]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/11
[i14]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/14
[i18]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/18
[c4]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/4#issuecomment-7890388337
[c6]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/6#issuecomment-7890406392
[c7]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/7#issuecomment-7890406989
[c10]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/10#issuecomment-7890407692
[c12]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/12#issuecomment-7890408402
[c13]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/13#issuecomment-7890408922
[c16]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/16#issuecomment-7890409520
[c17]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/17#issuecomment-7890410075
[c19]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/19#issuecomment-7890410601
[c22]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/22#issuecomment-7890411140
[tt-cover]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L1043
[tt-inner]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L1116
[tt-onay]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L1266
[tt-ded]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L1401
[tt-pref]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L516
[tt-sum]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L519
[tt-good]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L808
[tt-cap]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L76
[tt-tag]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/defs.tex#L79
[tt-lofbold]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L646
[tt-ltab]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L717
[tt-margin]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L446-L453
[tt-app]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/appendices.tex#L1
[v2-app]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/ekler.tex#L2
[tt-cv]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/resume.tex#L12-L53
[v2-cover]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L861
[v2-inner]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L999
[v2-onay]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L1203
[v2-ded]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L1358
[v2-pref]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L522
[v2-sum]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L516
[v2-cap]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L614
[v2-ltab]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L744
[v2-cv]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/ozgecmis.tex#L8-L50
