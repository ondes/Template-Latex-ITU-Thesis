# Manual vs official LaTeX template: audit

Date: 2026-12-20. For repo maintainers. Related: [2026 update plan](2026-12-20_lee-2026-update-plan.md).

The audit describes **O** as downloaded. In our copy, `Template-Thesis-2026`, 27 of the 28 deviations are fixed and one (A21) is fixed in part: see [Status in our copy](#status-in-our-copy). The tables G1 to G6 below still describe **O**.

## Sources

| Key | Source | Version | Local copy |
|---|---|---|---|
| **M** | ITU Thesis and Dissertation Writing Manual, English | March 2026, 67 pages | `.official_docs/itu-thesis-and-dissertation-writing-manual-(2026).pdf` |
| **O** | Official LEE LaTeX thesis template, four folders (English, Turkish × APA, numeric) | v2.0.0 (`README.md` L13) | `.official_docs/itu-lisansustu-tez-sablonu-latex7148…/` |

- **M** is cited as "§x.y (p. N)": body section number, PDF page number.
- **O** line numbers refer to the English APA folder (`ITU Graduate Thesis Template/APA Style Bib Template`). `cls` = `ituthesis.cls`. `tez.tex` is the Turkish APA main file; `itubib.bst` is in the numeric folders.
- The class is byte-identical in the APA and numeric folder of each language. `itutez.cls` differs from `ituthesis.cls` only in names and messages, so class findings hold for all four folders.

## Method

- Built the four folders unchanged (57, 55, 57, 55 pages, no errors) and six test copies (long and consecutive headings swept over a page bottom, doctoral variant without co-advisor, `tekyonlu`, numeric citation forms, reference list shifted in 13 steps) in `.tmp/audit/`. Positions come from `pdftotext -bbox` and 300 dpi ink boxes, fonts from `pdffonts`. Tolerance: ±0.5 mm, ±1 pt.
- "Spacing" is read as **M** defines it: bottom edge to bottom edge (§2.4, p. 19), with spacing after and spacing before added (§2.6.3, p. 23; see I1). Basis "code" means the rule was judged from the source only.

## Result

| Verdict | Rules |
|---|---|
| Matches | 35 |
| Deviates | 28 (7 High, 9 Medium, 12 Low) |
| Not implemented | 8 |
| Cannot verify | 2 |

Severity: **High** = breaks a stated rule in ordinary use and the author cannot avoid it without changing the class or the bibliography style. **Medium** = visible difference, limited to some theses or to a few millimetres. **Low** = cosmetic, sample content or documentation.

| ID | Deviation | Severity |
|---|---|---|
| A1 | Inner covers are centred on the page, not within the column: 7.5 mm too far left | High |
| A2 | "Date of Defense" line is at 25 cm only with seven signature rows; 19 cm with four | High |
| A3 | No subtitle support: bold on covers, no colon and no capitals in the abstract title | Medium |
| A4 | Dedication sits 10.5 mm above the vertical centre of the page | Medium |
| A5 | Contents: section numbers from x.10 touch the heading text | Medium |
| A6 | Lists of tables and figures: label touches or overlaps the caption (Turkish from x.10, English at x.100) | Medium |
| A7 | Contents: leader dots of L1 entries are not bold | Low |
| A8 | Heading and contents entry read "TABLE OF CONTENTS"; **M** has "CONTENTS" | Low |
| A9 | Preface: author name is not right-aligned unless it is long enough | Low |
| A10 | Abbreviations and symbols: colon follows the term, no aligned colon column | Low |
| A11 | "Page" label in the lists of tables and figures ends 1.1 mm before the margin | Low |
| A12 | A heading can be the last line of a page: starred headings, and numbered headings followed directly by a sub-heading | High |
| A13 | L1–L4 headings: 12 pt line pitch on two-line headings, and 9 pt too little space above L2–L4 | Medium |
| A14 | Space around equations is not controlled: 20 pt too much above in the sample | Medium |
| A15 | Space above float captions is 5–9 pt short | Low |
| A16 | 12 pt above and below lists (rule gives 6 pt); 24 pt around block quotes | Low |
| A17 | Sample: equations cited as "Equation 3.1"; landscape table has an inner vertical rule and a `\cline` | Low |
| A18 | Page number on landscape pages is placed by hand: 24.3 and 37.5 mm from the edge on two of three sample pages | Medium |
| A19 | `tekyonlu` (one-sided) is documented but not declared; **M** requires duplex | Low |
| A20 | Reference entries are split across pages (APA 5 of 13 positions, numeric 4 of 13) | High |
| A21 | APA folder runs `apacite` (APA 6): all authors at first citation, "and" in narrative citations, long author lists cut | High |
| A22 | Numeric folder prints reference entries in the old `itubib.bst` form, not APA 7 | High |
| A23 | Numeric non-consecutive citations print "[1,3]", not "[1], [3]" | High |
| A24 | Numeric list: labels right-aligned, text at 11.0 mm, not left-aligned with a 12.5 mm indent | Low |
| A25 | Sample bibliography: hand-typed `@literal` entries cite and sort wrongly; "APA 6 or APA 7" in the documentation | Low |
| A26 | Appendix text is set with 1.5-line spacing, not single | Medium |
| A27 | Appendix equation numbers are fixed to "A" with a stray space: "( A.1)" in Appendix B | Medium |
| A28 | CV sample ships commented photo, birth and e-mail lines and `fig/photo.png` | Low |

### Points already in the plan

| Plan ID | Result |
|---|---|
| U1 | **Withdraw.** The page number matches. The 12.5 mm in the plan is the bottom of the line box; the ink bottom of the digits is 13.4–13.5 mm above the page edge. The pages of **M** itself give the same two values (12.5 and 13.4 mm). 1.3 cm lies between them, within 0.5 mm |
| U2 | Confirmed (A8) |
| U3 | Confirmed: 12 of 34 for starred headings. Part of A12 |
| U4 | Confirmed and extended (A6). The effective Turkish width is `tez.tex` L210 (5.5em), not L184. Turkish labels already touch the caption from table x.10; the overlap starts at x.100 (1.75 mm). English "Table 3.100:" and "Figure 3.100:" touch as well |
| U5 | Confirmed (I2) |
| U6 | Confirmed with a separate test: L2 followed by L3, 7 of 34; L3 followed by L4, 7 of 34. Part of A12 |

## Status in our copy

`Template-Thesis-2026`, branch `bar/itu_lee_updates_2026march`. Each fix is made in the four folders and listed in [CHANGES.md](../Template-Thesis-2026/CHANGES.md). Values are measured on the English APA sample or on a test build unless marked. Pitch = bottom edge to bottom edge.

| ID | Status | Commit | Before → after |
|---|---|---|---|
| A1 | Fixed | `048de52` | Inner covers centred at 105.0 → 112.5 mm |
| A2 | Fixed | `a84cfbb` | Date of defense at 190 mm with four signature rows → 250.0 mm with four and with seven |
| A3 | Fixed | `061939e` | Covers: subtitle bold, as a title line → own line in regular 14 pt, title block still ends at 130.0 mm. Abstract titles: no colon → "TITLE: SUBTITLE" in the title font. New commands `\subtitle`, `\altbaslik`. The author types the capitals of the abstract form (see Decisions) |
| A4 | Fixed | `66aa5d9` | Dedication line centre 138.0 → 148.5 mm |
| A5 | Fixed | `ddc9558` | Section numbers from x.10 overprint the title → pushed clear |
| A6 | Fixed | `dbd4768` | List labels overlap the caption at x.100 → fit |
| A7 | Fixed | `2c9cbb4` | Leader dots of L1 entries regular (16 runs on p. 15) → bold |
| A8 | Fixed | `3cee2c1` | "TABLE OF CONTENTS" → "CONTENTS", heading and entry |
| A9 | Fixed | `16f3294` | Right edge of the author name 178.5 → 185.0 mm |
| A10 | Fixed | `ae32c5e` | Colon attached to the term → colon at 65.0 mm, definition at 67.5 mm, as in the list of **M** itself |
| A11 | Fixed | `ae6bef0` | Right edge of "Page" in the two lists 183.9 → 185.0 mm |
| A12 | Fixed | `3f6b085` | Headings as the last line of a page: 12 and 25 positions → 0 |
| A13 | Fixed | `9bdfaa8` | Pitch of a two-line heading 12.0 → 20.6 pt. Text to L2 35.8 → 44.4 pt (rule 44.7); text to L3 and L4 29.8 → 38.5 (38.7); L1 to L2 47.8 → 56.5 (56.7); L2 to L3 29.9 → 44.5 (44.7); L3 to L4 29.9 → 38.6 (38.7). Position of L1 headings unchanged |
| A14 | Fixed | `b2811e8` | Text to equation 53.2 → 32.6 pt, equation to text 36.8 → 32.6 pt (rule 32.7) |
| A15 | Fixed | `f108a63` | Text to caption 26.6 → 31.7 pt (rule 31.8) |
| A16 | Fixed | `230bc13` | Text to list and list to text 32.6 → 26.6 pt (rule 26.7); block quote 44.5 → 32.6 pt above and below |
| A17 | Fixed | `2b681d3` | "Equation 3.1" → "Equation (3.1)"; landscape table: `\cline` and the vertical rule removed |
| A18 | Fixed | `e79bd7d` | Page number 25.2, 14.2 and 38.5 mm from the long edge (ink, pp. 38, 41, 42; G4 gives the line box: 24.3, 13.3, 37.5) → 13.4 to 13.5 mm on all three (line box 12.5 mm), the values of the upright pages, placed by the class. Needs LaTeX 2020-10 or later; with an older format the number stays at the foot of the page (not tested) |
| A19 | Fixed | `2a2b3bb` | `tekyonlu`: "Unused global option" → declared, with a warning that **M** requires duplex |
| A20 | Fixed | `ca0f28f` | Split reference entries in 5 (APA) and 4 (numeric) of 13 positions → 0 |
| A21 | Fixed in part | `35b90f4` | "Yılmaz and Johnson (2004)" → "Yılmaz & Johnson (2004)"; first citation "Grady, Her, Moreno, Perez, and Yelinek (2019)" → "Grady et al. (2019)"; list: 8 to 20 authors cut to six, dots and the last → all named, from 21 the first 19, dots and the last; "Chicago: Example Press" → "Example Press"; theses as "[Doctoral dissertation, University]". What remains is listed below |
| A22 | Fixed | `af17277` | "[1] Pope, J.P. & Wall, H. (2025). …, 57(3), 239–248." → "[1] Pope, J. P., & Wall, H. (2025). … 57(3), 239–248. https://doi.org/10.1037/cbs0000411", the form of the example list of **M** (p. 57). Numbered by first citation; citation forms unchanged. The remaining points of A21 that concern entries apply here too |
| A23 | Fixed | `7b7024e` | "[1,3]" → "[1], [3]" |
| A24 | Fixed | `5f5b567` | "[1]" at 42.1 mm, "[10]" at 40.0 mm, text at 51.0 mm → numbers at 40.0 mm, text at 52.5 mm |
| A25 | Fixed | `f390ed9` | 21 of the 48 example citations change, for example "(Alfredson, T., 2008)" → "(Alfredson, 2008)", "(3458, 1938)" → the name of the law, "(Wiskunde, B. and others, 2019)" → "(Wiskunde et al., 2019)". "Regulation 3456b …" listed first → under R; the Turkish "3458 Sayılı …" under "üç bin …". Notes say APA 7 only |
| A26 | Fixed | `3306e09` | Appendix text: line pitch 20.6 → 13.7 pt, paragraph pitch 32.6 → 25.7 pt |
| A27 | Fixed | `8d0fba7` | "( A.1)" in Appendix B and C → "(B.1)", "(C.1)", the form of §2.6.3. The form "(A 1.1)" of §3.11 is not implemented (I3) |
| A28 | Fixed | `dc65131` | Commented photo, birth and e-mail lines and four copies of `fig/photo.png` removed; output unchanged |

Page counts of the samples: 57, 55, 57, 55 → 57 in all four (the numeric folders now list the 48 example entries of the APA folders). With the sample table of `198878b`: 59 in all four. `maintenance/checks/run.sh`: 32 checks pass, four of them new (`check_cite.py`, citation forms and list of the four folders).

Beyond the findings, one rule that **O** does not implement is implemented in our copy: tables over one page (§2.6.1, p. 21; G3) with `longtable` and `\continuedcaption`, `198878b`, change 33 in CHANGES.md. Figures continued on a further page can use `\continuedcaption` too; this is not in the sample. The other seven rules marked "Not implemented" are unchanged.

### A21 and A22: approach and what remains

- **Approach.** pdfLaTeX and BibTeX are kept. `apacite` 6.03 (APA 6) still writes the entries. The class turns its output into APA 7 where `apacite` offers a macro (`\th@APAAyar` in the class). One rule sits inside the style file: the number of authors in the list. `ituapa7.bst` is `apacite.bst` with that number changed from 7 to 20; `ituapa7num.bst` also switches `apacite`'s own `unsorted` flag on, for the numeric folders. Both carry a header that names the changes and stay under the LPPL. In the numeric folders `apacite` is loaded with `nocitation`; the class keeps its numbered list and the `cite` package.
- **Not needed.** `biblatex` with `biber` (`biblatex-apa` is installed) would give full APA 7, but changes the build, the `.bib` fields and the class's list code. The rules that **M** states are met without it.
- **Tested** with a purpose-built file of 32 entries, 39 in Turkish (`.tmp/apa7/`; a subset is in `maintenance/checks/snippets/citations.bib`): 1, 2, 3, 5, 6, 7, 8, 20, 21 and 25 authors; narrative and parenthetical citations; first and repeated citation; pages and chapters; several sources in one citation; same author and year; same author, two years; same surname with different initials; "et al." forms that would be ambiguous; corporate author, no author, no date; DOI and URL; article, book, edited book, chapter, doctoral and master's thesis, proceedings paper, conference paper, report, web page, unpublished manuscript; Turkish names and strings. The three entries of the example list of **M** (p. 55, p. 57) come out character for character.
- **APA 7 points still not met** (measured, unless marked):
  1. Conference presentation (`@lecture`): "Title. In Meeting, Place." APA 7: "Title [Paper presentation]. Meeting, Place."
  2. Unpublished manuscript (`@unpublished`): "Title. (Unpublished manuscript)". APA 7: "Title [Unpublished manuscript]. Department, University."
  3. An article or web page without author is cited as (“Television”, 2020); APA 7 puts the comma inside the quotation marks.
  4. A report whose publisher is its author prints the publisher again, unless the `institution` field is left out.
  5. A month given as a number prints as a number; `month = mar` prints "March" ("Mart").
  6. Alphabetical order follows BibTeX: Ç, Ğ, İ, Ö, Ş, Ü are filed as C, G, I, O, S, U. A name typed in UTF-8 in `author` or `editor` gets a broken initial (LaTeX error "Invalid UTF-8 byte sequence") and a wrong place in the list; such letters must be typed as LaTeX commands (`{\"O}`, `{\c S}`). Same as **O**.
  7. Films, laws, apps, songs, patents and similar sources have no entry type; they are typed by hand as `literal` entries, as in **O**.
  8. Not tested: translated and reprinted works beyond the sample ("Coelho, 1988/1993" works), legal references, secondary sources ("as cited in"), personal communications.

### Decisions for the maintainers or the Graduate School

| # | Decision | For |
|---|---|---|
| 1 | Two style files in each folder are modified copies of `apacite.bst` under the LPPL, inside a folder with an MIT licence file. `CHANGES.md` records the exception; upstream's `itubib.bst` is LPPL too. Accept, or fall back to `apacite.bst` (loses the 20-author rule and the numeric folders' citation order) | Maintainers |
| 2 | Appendix equations: "(B.1)" as in §2.6.3, or "(A 1.1)" as in §3.11 (I3) | Graduate School |
| 3 | Subtitle in an abstract title: capitals, as the title, or title case, as on the cover. **M** says only "the same font as the title" (§3.6). The template prints what the author types | Graduate School |
| 4 | Paragraph spacing: every spacing fix here follows the text of **M** (6 pt + 6 pt = 12 pt), not the pages of **M** (I1) | Graduate School |
| 5 | The numeric folders now ship the example entries of the APA folders; upstream's 21 older examples for `itubib.bst` are gone from `thesis.bib` and `tez.bib`. `itubib.bst` stays in the folders, unused | Maintainers |
| 6 | Whether to send these fixes upstream (plan, D5) | Maintainers |

## G1 Front matter

| Rule | Manual | Template evidence | Verdict | Basis |
|---|---|---|---|---|
| Order of parts, cover to CV | §1 (p. 13) | `cls` L313–356, L1451–1515. Cover p. 1, inner covers pp. 3 and 5, approval 7, declaration 9, dedication 11, preface 13, then contents, abbreviations, symbols, lists, abstracts, chapters, references, appendices, CV | Matches | measured |
| Outer cover: centred on the page, emblem 5.5 cm from the top, positions of title, author, type, date | §2.7.2.1 (pp. 30–31) | `cls` L1088–1113. Centre x 105.0 mm; emblem ink 55.9–94.1 mm; title bottom 130.0, author 141.0, type 190.9, date block 240.9 mm | Matches | measured |
| Inner covers: content, sizes, degree statement (master's and doctoral, English and Turkish page) | §2.7.1.2 (pp. 25–29) | `cls` L1061–1085, L1116–1134. Labels 14 pt regular; school, department, programme, student number, date 12 pt | Matches | measured |
| Inner covers centred within the column (margins 4 cm and 2.5 cm) | §2.7.1.2 (pp. 25–28) | `cls` L1057–1058: one block centred at x = 105 mm serves outer and inner covers. Centre x 104.9–105.1 mm; column centre is 112.5 mm (**M** Fig. 2.7 is ≈ 7.7 mm right of the page centre). A long title line starts at 32.5 mm, inside the 4 cm margin | **Deviates (A1)** | measured |
| Subtitle: regular weight and title case on covers; after a colon, in the title font, in the abstract title | §2.7.1.2 (p. 26), §3.6 (p. 44) | `cls` L1093–1096 sets all three title lines bold; L1262 and L1282 reuse the same lines for the abstracts; `thesis.tex` L112 offers no subtitle argument | **Deviates (A3)** | measured |
| Turkish degree statement on the Turkish inner cover | §2.7.1.2 (p. 28) | `cls` L1068–1069 prints "Yüksek lisans …" without a final period, as **M** Fig. 2.7b; the text of **M** differs (I4) | Cannot verify | measured |
| Approval page: wording, italic title, rows 2 cm apart from 9 cm (11 cm for the jury without co-advisor), left edge 4 cm | §2.8 (pp. 32–35) | `cls` L1169–1201. Text top 50.0, left 40.0 mm; advisor 90.0, co-advisor 110.0, jury from 130.0 mm; jury from 110.0 mm without co-advisor | Matches | measured |
| "Date of Defense" line 25 cm from the top, regardless of the number of jury members | §2.8 (p. 34) | `cls` L1191–1199 puts it 20 mm after the last row. 250.0 mm with 7 rows (sample); 190.0 mm with advisor and 3 jury members | **Deviates (A2)** | measured |
| Declaration: wording, author and advisor blocks | §2.9 (pp. 36–37) | `cls` L1203–1240. Text top 50.0, author 85.0, advisor text 170.0, advisor 195.0, co-advisor 210.0 mm | Matches | measured |
| Dedication: 12 pt bold italic, right-aligned, ends with a comma | §3.2 (p. 41) | `cls` L1144–1151; `thesis.tex` L155 | Matches | measured |
| Dedication vertically centred on the page | §3.2 (p. 41) | `cls` L1148 fixes it at 130 mm. Line centre 138.0 mm; page centre 148.5 mm; **M** Fig. 3.1 ≈ 146 mm | **Deviates (A4)** | measured |
| Preface: single spacing, justified, 6 pt before and after | §3.3 (p. 42) | `cls` L1243–1255. Line pitch 13.8 pt, paragraph pitch 25.8 pt | Matches | measured |
| Preface: author name right-aligned | §3.3 (p. 42) | `cls` L1253–1254 uses a fixed 112.4 mm indent. "Name Surname" ends at 178.5 mm, 6.5 mm short; the longer Turkish sample name reaches 185.0 mm | **Deviates (A9)** | measured |
| Contents heading is "CONTENTS" | §1 (p. 13), §3.1 (p. 40), heading on p. 5 | `cls` L579, L610: "TABLE OF CONTENTS" | **Deviates (A8)** | measured |
| Contents: single spacing, "Page" bold and underlined, L1 bold capitals with bold page numbers, L2–L4 regular, L5 left out, long headings wrap before the number column | §3.4 (pp. 42–43) | `thesis.tex` L167–221. Line pitch 13.8 pt; wrap at 174.2 mm | Matches | measured |
| Contents: dots of L1 entries bold | §3.4 (p. 42) | `thesis.tex` L177 sets `\cftchapleader` without bold; `tocloft` replaces the class entry at `cls` L655–673, which had bold dots | **Deviates (A7)** | measured |
| Contents: number and heading do not run together | none stated | `thesis.tex` L194–196 (1.6, 2.4, 3.2 em). "7.10", "7.10.1", "7.10.1.1" touch the heading; gap 1.3–1.6 mm up to x.9 | **Deviates (A5)** | measured (`en_test`) |
| Lists of tables and figures: label and caption do not run together | none stated | `thesis.tex` L181, L213; `tez.tex` L178, L210. See U4 above | **Deviates (A6)** | measured (`.tmp/official-build/stress/`) |
| "Page" label above the page-number column in the lists | §3.4 (p. 42), by analogy | Right edge 183.9 mm in both lists, 185.0 mm in the contents; English and Turkish | **Deviates (A11)** | measured |
| Abbreviations and symbols: term, aligned colon, definition | §3.5 (p. 43) | `cls` L1362–1366 prints "AIC:" with the colon attached | **Deviates (A10)** | measured |
| Abstracts: thesis language first, title bold capitals centred, "ABSTRACT" / "ÖZET", single spacing | §3.6 (pp. 43–44) | `cls` L1257–1289, L1505–1511 | Matches | measured |
| Spine text and bound cover | §2.7.1.1 (pp. 24–25) | No macro; `bez` and `karton` branches are identical (`cls` L313–356) | Not implemented | code |
| BAP acknowledgement sentence in the preface | §6 (p. 67) | `frontmatter/onsoz.tex` has filler text only | Not implemented | code |

## G2 Headings and names

| Rule | Manual | Template evidence | Verdict | Basis |
|---|---|---|---|---|
| L1–L4 numbered, period after the chapter number only; L5 unnumbered and not in the contents | §3.1 (p. 40) | `cls` L782–895 | Matches | measured |
| L1 on an odd page; all headings bold 12 pt | §3.1 (p. 40) | Every L1 heading of the four builds is on an odd page | Matches | measured |
| L1 top position: 5 cm top margin on first pages, 72 pt before | §2.2 (p. 16), §3.1 (p. 40) | `cls` L174, L981–1000. Cap top 54.5 mm, baseline 57.4 mm. A Word line of 1.5 spacing after 72 pt would put the baseline at ≈ 56.6 mm; the L1 headings of **M** itself are at 51.6 mm | Cannot verify | measured |
| Space after headings (L1 18, L2 12, L3–L4 6, L5 0 pt) and before L5 (6 pt) | §3.1 (p. 40) | Heading to text pitch: L1 44.8, L2 38.8, L3–L4 32.6–32.9, L5 26.6 pt; text to L5 32.6 pt | Matches | measured |
| Headings in 1.5-line spacing; 18 pt before L2, 12 pt before L3–L4 | §3.1 (p. 40) | `cls` L362–363 `\fontsize{12}{12}`. Two-line L1–L4 headings have 12 pt pitch (L5 has 20.7). Text to L2 35.7 pt (rule 44.7); text to L3–L4 29.5–29.8 pt (rule 38.7). Two-line L1 heading is ragged right (`cls` L984) | **Deviates (A13)** | measured (`en_test`) |
| A heading is never the last line of a page; two text lines follow it | §3.1 (p. 40) | `\goodbreak` after starred headings (`cls` L806, L840, L881) and before every numbered heading (L785, L819, L860). Swept over 34 positions: starred 12, L2 then L3 7, L3 then L4 7, single L4 or L5 with text 0 | **Deviates (A12)** | measured (`en_test`) |
| No single first or last line of a paragraph at a page break | §3.1 (p. 40) | `cls` L170–171, both penalties 10000 | Matches | code |
| Capitals for L1, title case for L2, sentence case for L3–L5 | §3.1 (pp. 39–40) | Headings print as typed (`cls` L928–953, L782–895) | Not implemented | code |

## G3 Floats, equations, lists

| Rule | Manual | Template evidence | Verdict | Basis |
|---|---|---|---|---|
| Caption above, centred; label and colon bold; caption italic; numbering 3.1 and A.1 | §2.6.1 (p. 20), §2.6.2 (p. 22) | `cls` L79–81 | Matches | measured |
| Caption to table or figure: 6 pt | §2.6.1 (p. 21), §2.6.2 (p. 22) | `cls` L81 `skip=6pt` | Matches | measured |
| Text to caption: 12 pt before the caption | §2.6.1 (p. 21), §2.6.2 (p. 22) | No float spacing set in `cls`. Gap between text and caption 4.4 mm (figure) and 5.6 mm (table); the rule gives 7.4 mm | **Deviates (A15)** | measured |
| Paragraph after a float: 12 pt before | §2.6.1 (p. 21), §2.6.2 (p. 22) | Gap 7.8 mm after the figure, 8.3 mm after the table; the rule gives 7.7 mm | Matches | measured |
| Tables: three horizontal rules, no grid | §2.6.1 (pp. 20–21) | `chapters/ch3.tex` L80–110. Rules at 156.0, 161.3, 176.7 mm on p. 39 | Matches | measured |
| Tables over one page: "(continued)" and repeated headers | §2.6.1 (p. 21) | Typed by hand in `chapters/ch3.tex` L163; no automatic support | Not implemented | code |
| Table footnotes 2 pt smaller than the table text | §2.6.1 (p. 21) | No macro, no sample | Not implemented | code |
| Equations centred, number at the right margin, regular weight, numbered (3.1) | §2.6.3 (p. 23) | `chapters/ch3.tex` L8–20 | Matches | measured |
| 12 pt before and after equations | §2.6.3 (p. 23) | `cls` L83–84 is an empty section. Sample (blank lines around `equation`): baseline pitch 53 pt above and 39 pt below; the rule gives 32.7. Without blank lines after a short line: 20.7 and 26.9 pt | **Deviates (A14)** | measured (`en_apa`, `en_test`) |
| Lists: bullet, numbers with period, indents 0.63 cm, line spacing of the text, 0 pt between items | §3.7 (p. 45) | `cls` L87–100. Bullet at 6.5 mm, text at 12.6 mm from the margin | Matches | measured |
| Space above and below a list; around a block quote | §3.7 (p. 45), §3.10.1.2 (p. 53) | `cls` L99, L1355. 12 pt around lists (0 + 6 by rule); 24 pt around block quotes | **Deviates (A16)** | measured |
| Block quote: 1 tab indent, text size | §2.3 (p. 17), §3.10.1.2 (p. 53) | `cls` L1355. Indent 12.5 mm | Matches | measured |
| Footnotes: 10 pt, single spacing, justified | §3.8 (pp. 45–46) | Pitch ≈ 12 pt, rule 58 mm | Matches | measured |
| Sample follows the rules for citing equations and ruling tables | §2.6.3 (pp. 23–24), §2.6.1 (p. 20) | `chapters/ch3.tex` L8, L14, L22: "Equation 3.1", not "(3.1)" or "Equation (3.1)". L127–128: `\cline{4-8}` and a vertical rule between column groups | **Deviates (A17)** | code |

## G4 Page layout

| Rule | Manual | Template evidence | Verdict | Basis |
|---|---|---|---|---|
| A4; margins 4 cm binding side, 2.5 cm elsewhere, mirrored | §2.2 (pp. 15–16) | `cls` L522–564. Text 40.0–185.0 mm on odd, 25.0–170.0 mm on even pages; 25 mm top and bottom | Matches | measured |
| Times New Roman | §2.3 (p. 17) | `preamble/defs.tex`. Nimbus Roman (Times clone) in four styles; other fonts only in maths and bullets | Matches | measured |
| Text: 12 pt, 1.5-line spacing, justified, 6 pt before and after | §3.7 (p. 45) | `cls` L506–511, L554. Line pitch 20.7 pt, paragraph pitch 32.6 pt | Matches | measured |
| No number on pages i–x; roman from the preface (xi, or ix without dedication); arabic from chapter 1 | §2.5 (pp. 19–20) | `cls` L318. Preface prints "xi"; "ix" in `en_var` | Matches | measured |
| Page number centred in the column, 1.3 cm above the page edge | §2.5 (p. 20) | `cls` L162, L549. Ink bottom 13.4–13.5 mm, line box 12.5 mm above the edge; centre x 112.5 and 97.5 mm | Matches | measured |
| Landscape pages are read by turning the page to the right | §2.2 (p. 16) | `chapters/ch3.tex` L55–70, L117–189 | Matches | measured |
| Landscape pages: page number on the long edge, 1.3 cm from it | §2.2 (p. 16), §2.5 (p. 20) | Placed by hand with `\vspace` and `\pageref` (`chapters/ch3.tex` L65, L150, L183). Distance 13.3 mm on p. 41, 24.3 mm on p. 38, 37.5 mm on p. 42 | **Deviates (A18)** | measured |
| Duplex printing | §2.1 (p. 15) | `thesis.tex` L30–37 and `README.md` L54 document `tekyonlu`; `cls` L38–50 does not declare it ("Unused global option" in `en_one`) | **Deviates (A19)** | measured |

## G5 References

| Rule | Manual | Template evidence | Verdict | Basis |
|---|---|---|---|---|
| APA parenthetical citations: "&", page, reprint, same author and year, several sources | §3.10.1.1 (pp. 49–52) | "(Hygum & Pedersen, 2010)", "(Coelho, 1988/1993, p. 14)", "(Chester, 2002a, 2002b)" | Matches | measured (`bib_apa`) |
| APA 7: "et al." for more than two authors; "&" in narrative citations; up to 20 authors in the list | §3.10 (p. 49), §3.10.1.1 (p. 50) | `thesis.tex` L168, L260 load `apacite` 6.03. First citation "Grady, Her, Moreno, Perez, and Yelinek (2019)"; "Hygum and Pedersen (2010)"; a 10-author entry is cut to 6 names, dots and the last | **Deviates (A21)** | measured (`bib_apa`) |
| APA list: alphabetical, hanging indent 1 tab, single spacing, 6 pt before and after, justified, DOI as URL | §3.10.1.3 (pp. 54–55) | `cls` L1414–1449. Indent 12.5 mm; 12 pt between entries | Matches | measured |
| A reference entry is not split across two pages | §3.10.1.3 (p. 55), §3.10.2.3 (p. 57) | `cls` L1402–1404 (penalties 4000); nothing set for APA. List shifted in 13 steps of 4 mm: APA 5 with a split entry, numeric 4 (a two-line entry among them) | **Deviates (A20)** | measured (`bib_apa`, `bib_num`) |
| Numeric citations: [1], [1]–[3], [8, p. 57], numbered in order of appearance | §3.10.2.1 (pp. 55–56) | `cls` L144–156; `itubib.bst` does not sort | Matches | measured (`en_numtest`) |
| Numeric, non-consecutive: "[1], [3]" | §3.10.2.1 (p. 56) | `cls` L697 `\renewcommand\citepunct{,}` overrides L155. Prints "[1,3]" | **Deviates (A23)** | measured (`en_numtest`) |
| Numeric list: entries in APA 7 form | §3.10.2.3 (p. 57) | `itubib.bst`: "Abrahart, R.J. & See, L. (1998). …", bold report titles, "date retrieved: 29.06.2006" | **Deviates (A22)** | measured (`en_num`) |
| Numeric list: label left-aligned, text 1 tab in | §3.10.2.3 (p. 57) | `cls` L1391–1394. "[1]" at 42.1 mm, "[10]" at 40.0 mm; text at 51.0 mm (11.0 mm in) | **Deviates (A24)** | measured |
| Sample bibliography and notes follow APA 7 | §3.10 (p. 49), §3.10.1.3 (p. 55) | `thesisApa.bib` has 27 hand-typed `@literal` entries. They cite as "(Wiskunde, B. and others, 2019)" and "(3458, 1938)"; "Regulation 3456b …" sorts before "Alfredson" (L5–10). No sample chapter uses a `\cite` command. `thesis.tex` L257 and `README.md` L71 say APA 6 is accepted | **Deviates (A25)** | measured (`bib_apa`) |
| Reference list per chapter for dissertations made of publications | §5 (p. 64) | One list only (`thesis.tex` L270) | Not implemented | code |

## G6 Back matter and sample content

| Rule | Manual | Template evidence | Verdict | Basis |
|---|---|---|---|---|
| "APPENDICES" as unnumbered L1; each appendix an L2 heading "Appendix A: Name"; both in the contents | §3.11 (pp. 57–58) | `thesis.tex` L275–281; `backmatter/ekler.tex` L1, L59 | Matches | measured |
| Appendix text in single spacing | §3.11 (p. 57) | `cls` L1372–1382 does not change the spacing. Line pitch 20.7 pt in Appendix B (p. 55) | **Deviates (A26)** | measured |
| Appendix figures and tables numbered A.1, B.2 | §3.11 (p. 58) | "Figure A.1", "Table A.1" | Matches | measured |
| Appendix equations numbered by appendix | §3.11 (p. 58), §2.6.3 (p. 23) | `cls` L1375 `{ A.\arabic{equation}}`. An equation in Appendix B prints "( A.1)" | **Deviates (A27)** | measured (`en_test`) |
| Sub-headings of an appendix are not listed in the contents | §3.11 (p. 58) | `\addcontentsline` is unconditional in the numbered section (`cls` L787) | Not implemented | code |
| CV: L1 heading, required headings in bold capitals, single spacing, 18 pt before and 6 pt after sub-headings, no personal data | §3.12 (pp. 59–60) | `cls` L1307–1321, L1357–1359. Sub-heading pitch 37.8 pt; no photo printed | Matches | measured |
| CV sample holds no personal data fields | §3.12 (p. 59) | `backmatter/ozgecmis.tex` L2–17 keeps commented photo, birth and e-mail lines; `fig/photo.png` is shipped | **Deviates (A28)** | code |
| Ethics statement and Generative AI statement | §3.9 (pp. 46–49), §4 (p. 61) | `chapters/ch1.tex` L7, L12: both present as sections of the introduction | Matches | code |
| Footnote on the first page of a chapter made from a publication | §5 (p. 64) | `\chapter[T]{T\footnote{…}}` builds and keeps the note out of the contents | Matches | measured (`en_test`) |
| Dissertation by publication: other layout rules | §5 (pp. 63–65) | No option or sample | Not implemented | code |

## Manual-internal inconsistencies

| ID | Where | Inconsistency | Effect |
|---|---|---|---|
| I1 | §2.6.3 (p. 23) vs the pages of **M** | The text says 6 pt after plus 6 pt before gives 12 pt. **M** itself has 6 pt between its paragraphs (pitch 26.7 pt, p. 15). **O** follows the text (12 pt) | Every spacing verdict here assumes the text is right |
| I2 | Contents pp. 5–6 vs body | Contents: 2.6 Tables and Figures, 2.7 Equations, 2.8 Covers, 2.9 Approval Page, 2.10 Declaration. Body: 2.6.3 Equations, 2.7, 2.8, 2.9. "See subsection 2.8.1.2" (pp. 31, 32) follows the contents | U5 |
| I3 | §3.11 (p. 58) vs §2.6.3 (p. 23) | Appendix equations: "(A 1.1)" in one place, letter and number "separated by a period" in the other | Our copy follows §2.6.3: "(B.1)" (A27). The other form needs a decision |
| I4 | §2.7.1.2 (p. 28) vs Fig. 2.7b | Text: "Yüksek Lisans" and a final period. Figure: "Yüksek lisans", no period | **O** follows the figure |
| I5 | §2.7.1.2 (p. 27), §2.7.2.1 (p. 30) | The Turkish inner cover and the outer cover are described by "the top edge of the English inner cover page" | None |
| I6 | §2.9 (p. 37) | The author is told to choose "master's" or "doctoral" in the advisor statement; the quoted statement has only "thesis/dissertation" | None |
| I7 | §3.1 (p. 40), §2.2 (p. 16) vs the pages of **M** | 5 cm and 72 pt for L1 headings; the L1 headings of **M** have their baseline at 51.6 mm | See G2, "Cannot verify" |
| I8 | List of figures (p. 11) | Titles of Figures 2.4, 2.5, 2.6 differ from their captions | None |
| I9 | pp. 30, 47 | Typos: "after..", "deeemed" | None |

## Not checked

- The Turkish manual. Turkish wording on the approval and declaration pages was not compared with any source.
- The official Word template (no `.docx` at hand). It would settle I1 and I7.
- Content rules: abstract length, SI units, decimal marks, caption periods, citation before float, reference content.
- Institutes other than `LisansustuEgitim` and `fenbilimleri`; the `karton` option beyond the code reading.
- Tables longer than one page with `longtable`; sub-figures in the list of figures; figure "(continued)" captions.
- Print and binding: paper, spine, cover colours.
- APA cases beyond those in `bib_apa`: group authors, translated works, secondary sources, personal communication.
- `hyperref` (commented out in `cls` L73) and PDF metadata.
