# Plan: align with the March 2026 ITU manual and LEE template v2.0.0

- **Date:** 2026-12-20
- **Branch:** `bar/itu_lee_updates_2026march`
- **Baseline:** `main` @ [`ab19fbb`][base]
- **Status:** in progress on this branch, pull request [#26](https://github.com/ondes/Template-Latex-ITU-Thesis/pull/26). Recommendations D1(a), D2 and D3 are applied; section 9 lists the commits and what is still open.
- **Updated:** 2026-12-20, after ten issues were closed (section 5) and after the audit fixes in `Template-Thesis-2026` (section 9).
- **Related:** [open issues review](2026-12-20_open-issues-review.md); [audit of the official template against the manual](2026-12-20_manual-vs-official-template-audit.md) (IDs A1–A28 below)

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
- **O** implements most of these rules and builds without errors (English APA 57 pages, English numeric 55 pages). The [audit](2026-12-20_manual-vs-official-template-audit.md) checked 73 rules: 35 match, 28 deviate (7 High), 8 are not implemented, 2 cannot be verified.
- **O** has defects of its own: headings can be stranded at a page bottom (U3, U6) and the Turkish list of tables collides at table 100 (U4). These and five more audit findings are fixed in our copy, `Template-Thesis-2026` (section 9).
- V2's class differs from the official Turkish class in 2,863 changed lines, so bringing V2 up to date is close to a rewrite.

## 3. Decisions needed first

| ID | Decision | Recommendation |
|---|---|---|
| D1 | Base for the 2026 thesis template: (a) add **O** as a new folder and port our fixes, (b) patch V2, (c) drop thesis templates and point to **O** | (a). **O** already covers most of G1–G6. What remains is U1–U4 and porting our additions (single-source Turkish/English text, landscape handling) |
| D2 | TT and V2 after that: keep as "pre-2026", or remove | Keep one release marked "pre-2026", then remove |
| D3 | Report templates (Proposal, Progress Report, Interim Report): apply thesis rules such as regular equation numbers? | Only the shared defects in G7. **M** covers theses and dissertations only |
| D4 | Undergraduate options and faculty names ([#1][i1]) | Keep in the Interim Report only. **O** is graduate-only |
| D5 | Report U2–U7 and the audit to the Graduate School (lee@itu.edu.tr, named in **O**'s README) | Yes, after D1. Not sent |

## 4. Gaps by group

### G1. Front matter — covers [#9][i9], [#11][i11]

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Outer cover: emblem, fixed block positions, 2.5 cm side margins | §2.7.2.1 (pp. 30–31) | Yes, L1099 | Old layout, [L1043][tt-cover] | Old layout, [L861][v2-cover] |
| Two inner covers: Author/Advisor lines, degree statement, student number | §2.7.1.2 (pp. 25–29) | Yes, L1116; centred on the page, not the column (A1). **Fixed in our copy** | Old layout, [L1116][tt-inner] | Old layout, [L999][v2-inner] |
| Approval page: new text, italic title, solid signature lines, only "Date of Defense" | §2.8 (pp. 32–35) | Yes, L1169; the date line moved with the number of rows (A2). **Fixed in our copy** | Old page, [L1266][tt-onay] | Old page, [L1203][v2-onay] |
| Declaration of academic integrity page | §2.9 (pp. 36–37) | Yes, L1203 | Missing | Missing |
| Dedication vertically centred, right-aligned, bold italic | §3.2 (p. 41) | Fixed at 130 mm, L1144: 10.5 mm above the centre (A4). **Fixed in our copy** | Upper third, [L1401][tt-ded] | Not checked, [L1358][v2-ded] |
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
| Page number 1.3 cm above the bottom edge | §2.5 (p. 20) | 12.5 mm: matches (U1 withdrawn) | 18.7 mm | 14.1 mm |
| Margins 4 cm inside, 2.5 cm elsewhere | §2.2 (figures, p. 16); §2.7.1.2 (p. 25) | L528–537 | Same, [L446–453][tt-margin] | Not checked |

Page-number values are the bottom of the number's text box, measured with `pdftotext -bbox`. For **O** the ink of the digits ends 13.4–13.5 mm above the edge, and the manual's own pages give the same two values; so TT is about 6 mm and V2 about 1.6 mm too high.

### G5. References

| Rule | M | O | TT | V2 |
|---|---|---|---|---|
| Author–date, APA 7, is the default | §3.10 (pp. 49–55) | `apacite`, `thesis.tex` L168: behaves as APA 6 (A21). **Fixed in our copy**, except the points in the [audit][audit-status] | Numeric only, `thesis_itubib.bst` | Author–date, `itubib_name.bst` |
| Numeric system only with department approval; entries still in APA 7 form | §3.10.2 (pp. 55–57) | `itubib.bst`: old entry form (A22); "[1,3]" instead of "[1], [3]" (A23). Both **fixed in our copy** | ITU-specific style | `itubib_num.bst` |
| Hanging indent 1.25 cm; entry never split across pages | §3.10.1.3 (pp. 54–55) | Indent L1418–1420; entries were split (A20). **Fixed in our copy** | Not checked | Not checked |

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
- **README:** *done* — links, status note, and a table that starts with the choice of folder (`4273d56`). `Template-Thesis` and `Template-Thesis-V2` have their own READMEs (`9a1714f`, `f13a539`).
- **Sample PDFs:** *done* for all templates; the TT PDFs were stale after [#24][pr24] and [#25][pr25]. `folder_summary.pdf` is *removed* (`c06161e`): its generator was never in the repository; the root README carries what it added.
- **Checks on pull requests:** *done* — [`maintenance/checks/run.sh`](checks/run.sh) builds every template in both languages and runs the heading, list and citation tests (32 checks); [`.github/workflows/checks.yml`](../.github/workflows/checks.yml) runs it on pull requests. The workflow passed on [#26](https://github.com/ondes/Template-Latex-ITU-Thesis/pull/26) ([run](https://github.com/ondes/Template-Latex-ITU-Thesis/actions/runs/50691143422)).

## 5. Old issues against this plan

Eight issues are open. Ten were closed on 2026-12-20.

| Open issue | Outcome |
|---|---|
| [#9][i9] | **Fixed** in `Template-Thesis-2026` (`66aa5d9`): dedication centred. TT and V2 keep the old position as pre-2026 templates |
| [#11][i11] | `Template-Thesis-2026` has the new approval page, with the date line fixed (`a84cfbb`). TT and V2 keep the old page |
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
| U1 | **Withdrawn.** 12.5 mm is the bottom of the line box; the digits end 13.4–13.5 mm above the edge, as on the manual's own pages | [audit](2026-12-20_manual-vs-official-template-audit.md), "Points already in the plan" |
| U2 | Heading is "CONTENTS" in **M**, "TABLE OF CONTENTS" in **O**. Fix: `3cee2c1` | M p. 5 and §3.1 (p. 40); O L610 |
| U3 | `\section*`, `\subsection*`, `\subsubsection*` can leave a heading as the last line of a page: 12 of 34 in the test. Fix: `3f6b085` | M §3.1 (p. 40); O L806, L840, L881 |
| U4 | Lists of tables and figures: the Turkish label nearly touches the caption from table x.10 and overlaps at x.100; English touches at x.100. Fix: `dbd4768` | `tez.tex` L210 (`\cfttabnumwidth` 5.5em); A6 |
| U6 | A numbered heading followed directly by a sub-heading can be split across pages: 25 of 144 in the test. The contents then shows the wrong page for the sub-heading (7 cases). Fix: `3f6b085` | M §3.1 (p. 40); O L785–L789 (`\goodbreak` before every heading, contents line outside the heading paragraph) |
| U7 | Contents: a section number from x.10 overprints the heading. Fix: `ddc9558` | `thesis.tex` L194–196; A5 |
| U5 | **M**'s contents page lists 2.7 Equations, 2.8 Covers, 2.9 Approval Page; the body has 2.6.3, 2.7, 2.8. Cross-references such as "see subsection 2.8.1.2" follow the contents numbering | M pp. 5, 23–32 |

The audit adds 22 more findings on **O** (A1–A4, A7–A11, A13–A28) and two questions for the Graduate School: paragraph spacing (I1) and appendix equation numbers (I3). All 28 are fixed in our copy, A21 in part: see the [audit][audit-status].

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
10. **`Template-Thesis-2026`: what the audit leaves** — the APA 7 points that `apacite` cannot produce (A21) and six decisions for the maintainers or the Graduate School, both in the [audit][audit-status].

Items 3 and 4 are done on this branch; items 2, 5, 6 and 7 are done in `Template-Thesis-2026` as far as the audit goes.

## 8. Not reviewed

- The Turkish manual.
- The LEE forms behind the Proposal, Progress Report and Interim Report.
- The official Word templates.
- Heading spacing and reference-list details in our output (marked "not measured" or "not checked" above).

## 9. Progress on this branch

Commits are on `bar/itu_lee_updates_2026march`; pull request [#26](https://github.com/ondes/Template-Latex-ITU-Thesis/pull/26).

| Commit | Change | Plan item |
|---|---|---|
| `2cf1a59` | **O** added unmodified as `Template-Thesis-2026` | D1(a) |
| `3f6b085` | `Template-Thesis-2026`: headings stay with the text that follows | U3, U6 |
| `dbd4768` | `Template-Thesis-2026`: list labels fit | U4 |
| `ec25eb7` | TT and the three report classes: headings stay with the text that follows | G2, G7, [#14][i14] |
| `626b083` | TT, V2 and the three report classes: list labels fit | G3, G7, [#8][i8] |
| `52991ee`, `5836e43` | Sample PDFs: ten rebuilt, four added | G8 |
| `0f1420a`, `6d13967` | `Template-Thesis-2026/CHANGES.md`; README | G8, D2 |
| `a2f8c23`, `ddc9558` | Contents: a wide section number no longer overprints its title, all templates | U7, A5 |
| `9febda0`, `86c4630` | `maintenance/checks/` and a workflow that runs it on pull requests | G8 |
| `fa2ba72` | Audit of **O** against **M** | D5 |
| `048de52` | `Template-Thesis-2026`: inner covers centred within the column | G1, A1 |
| `a84cfbb` | `Template-Thesis-2026`: date of defense at 25 cm | G1, A2, [#11][i11] |
| `66aa5d9` | `Template-Thesis-2026`: dedication centred | G1, A4, [#9][i9] |
| `ca0f28f` | `Template-Thesis-2026`: reference entries not split | G5, A20 |
| `7b7024e` | `Template-Thesis-2026`: "[1], [3]" | G5, A23 |
| `b9651c1` | `Template-Thesis-2026`: sample PDFs rebuilt | G8 |
| `ab5dc60`, `d6a8c17`, `99b31d3` | `Template-Thesis-2026`: README says the copy is unofficial and modified; the changes are under the MIT licence | G8 |
| `3cee2c1` | "CONTENTS" as heading and contents entry | U2, A8 |
| `2c9cbb4` | Contents: bold leader dots for Level 1 entries | G1, A7 |
| `16f3294` | Preface: author name aligned to the right | G1, A9 |
| `ae32c5e` | Abbreviations and symbols: aligned colon column | G6, A10 |
| `ae6bef0` | Lists of tables and figures: "Page" on the page-number column | G1, A11 |
| `2a2b3bb` | `tekyonlu` declared, with a warning: drafts only | G4, A19 |
| `dc65131` | CV sample without photo, birth and e-mail lines | G6, A28 |
| `e79bd7d` | The class places the page number of landscape pages | G4, A18 |
| `2b681d3` | Sample: "Equation (3.1)"; landscape table with three rules | G3, A17 |
| `230bc13` | 6 pt around lists; paragraph distance around block quotes | G3, A16 |
| `9bdfaa8` | Headings in 1.5-line spacing, full space above L2 to L4 | G2, A13 |
| `b2811e8` | 12 pt above and below equations | G3, A14 |
| `f108a63` | Full space above the caption of a float | G3, A15 |
| `3306e09` | Appendix text in single spacing | G6, A26 |
| `8d0fba7` | Appendix equations numbered "(B.1)" | G6, A27 |
| `061939e` | Subtitle on the covers and in the abstract titles: `\subtitle`, `\altbaslik` | G1, A3 |
| `35b90f4` | APA 7 citations and author lists; new `ituapa7.bst` | G5, A21 |
| `5f5b567` | Numeric list: number at the margin, text 12.5 mm in | G5, A24 |
| `af17277` | Numeric folders: entries in APA 7 form, order of first citation; new `ituapa7num.bst` | G5, A22 |
| `f390ed9`, `2e62cd6` | Sample entries cite and sort correctly; notes and usage guide name APA 7 and the new style files | G5, A25 |
| `ac800da` | `maintenance/checks/`: citation forms and reference list of the four folders | G8 |
| `e3f6988` | `Template-Thesis-2026`: sample PDFs rebuilt | G8 |
| `8287343`, `927afbd` | `CHANGES.md` lists changes 11 to 31; the audit records the status of each finding | G8 |
| `b103994` | Turkish text hyphenated by the Turkish rules, as in V2 | G8 |
| `198878b` | Tables longer than one page: `longtable`, `\continuedcaption`, as in TT and V2 | G3 |
| `1a9e63c` | Landscape pages shown upright on screen (`pdflscape`), as in V2 | G4 |
| `d069777`, `c372958` | `Template-Thesis-2026`: sample PDFs rebuilt; `CHANGES.md` lists changes 32 to 34 | G8 |

Rows from `3cee2c1` to `f390ed9` and from `b103994` to `1a9e63c` change `Template-Thesis-2026` only, in its four folders.

Checks, before → after. Headings: stranded as the last line of a page, in a sweep of 34 positions (`\section*`) and 3 × 48 positions (heading directly followed by sub-headings).

| Template | `\section*` | Heading + sub-heading | List labels, 104 tables per chapter |
|---|---|---|---|
| `Template-Thesis-2026`, English | 12 → 0 | 25 → 0 | Touches at x.100 → fits; overfull boxes 16 → 0 |
| `Template-Thesis-2026`, Turkish | 12 → 0 | not built before → 0 | Overlaps at x.100 → fits; overfull boxes 98 → 0 |
| TT | 13 → 0 | 29 → 0 | Turkish: colon collides from x.10 → fits |
| Progress Report | 15 → 0 | 25 → 0 | Turkish: fits after (same code as TT) |
| Proposal, Interim Report | not built before → 0 | not built before → 0 | Same code as TT; not stress-built |
| V2 | 0, unchanged | 0, unchanged | Turkish: overflows at x.100 → fits |

- Every template builds in English and Turkish with 0 errors and 0 undefined references. Page counts are unchanged, except in the two numeric folders of `Template-Thesis-2026`: 55 → 57, because their sample now lists the 48 example entries of the APA folders. The sample table of `198878b` then adds two pages: 59 in all four.
- `maintenance/checks/run.sh` repeats these tests: 32 checks pass on `927afbd` and again on `1a9e63c`, in about one minute with `JOBS=8`. Four are new (`check_cite.py`): APA 7 citation forms, author lists and numeric lists of the four folders of `Template-Thesis-2026`. The pull-request workflow passed on [#26](https://github.com/ondes/Template-Latex-ITU-Thesis/pull/26).
- Audit fixes, measured: inner covers centred at 112.5 mm (105.0 before); date of defense at 250.0 mm with four and with seven signature rows (190 with four before); dedication line centre at 148.5 mm (138.0 before); reference list shifted in 13 steps: 0 with a split entry (5 APA, 4 numeric before); "[1], [3]" ("[1,3]" before). The other 23 findings, each with its before → after value: [audit][audit-status].
- Contents page numbers of all 280 test headings are correct after the fix (7 were wrong in **O** before).
- Features taken from TT and V2 (`b103994`, `198878b`, `1a9e63c`), measured on the four samples: 0 errors, 0 warnings, 0 overfull boxes. Turkish samples: line breaks change on 4 of 57 pages ("bulunuy-or" → "bulunu-yor"), English samples: none. Long table: caption 31.6 pt below the text and text 36.7 pt below the last row (table float: 31.7 and 36.7); the second page starts with "Table 3.4 (continued): …" and the column headers. Landscape pages 38, 41 and 42 carry the rotation mark; their content is unchanged.
- Scripts and snippets are local: `.tmp/scripts/`, `.tmp/stress-tests/`.

Still open:

- TT and V2 are not brought to the 2026 rules (G1–G6); `Template-Thesis-2026` replaces them (D1a, D2). Maintainers to confirm.
- Not taken over from TT and V2, on purpose: one source for Turkish and English and the switch between citation styles (they would end the folder-by-folder match with upstream), the undergraduate, old-institute and `dijital` options, fonts. The spine: V2's `\sirt` only stores its argument and prints nothing; TT draws a spine page by hand at the end of `resume.tex`. The manual (§2.7.1.1) puts the spine on the bound cover, which the bindery prints, so no spine page is added.
- `Template-Thesis-2026`, A21: seven APA 7 points are not met with `apacite` (conference presentations, unpublished manuscripts, comma inside quotation marks, repeated publisher, numeric months, order of Turkish letters and UTF-8 names in `.bib`, source types without an entry type). Meeting them would need `biblatex-apa` with `biber`, or more changes to the style file (not tried).
- `Template-Thesis-2026`: six decisions for the maintainers or the Graduate School, among them the LPPL style files in an MIT folder, the form of appendix equation numbers (I3) and the paragraph spacing (I1). List: [audit][audit-status].
- G8: option aliases, repository licence.
- D5: nothing is sent upstream.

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
[audit-status]: 2026-12-20_manual-vs-official-template-audit.md#status-in-our-copy
