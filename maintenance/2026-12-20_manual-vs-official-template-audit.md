# Manual vs official LaTeX template: audit

Date: 2026-12-20. For repo maintainers. Related: [2026 update plan](2026-12-20_lee-2026-update-plan.md).

The audit describes **O** as downloaded. Eight deviations are fixed in our copy, `Template-Thesis-2026`: A1 (`048de52`), A2 (`a84cfbb`), A4 (`66aa5d9`), A5 (`ddc9558`), A6 (`dbd4768`), A12 (`3f6b085`), A20 (`ca0f28f`), A23 (`7b7024e`). The other twenty are open.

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
| A12 | A heading can be the last line of a page: starred headings, and numbered headings followed directly by a sub-heading | High |
| A20 | Reference entries are split across pages (APA 5 of 13 positions, numeric 4 of 13) | High |
| A21 | APA folder runs `apacite` (APA 6): all authors at first citation, "and" in narrative citations, long author lists cut | High |
| A22 | Numeric folder prints reference entries in the old `itubib.bst` form, not APA 7 | High |
| A23 | Numeric non-consecutive citations print "[1,3]", not "[1], [3]" | High |
| A3 | No subtitle support: bold on covers, no colon and no capitals in the abstract title | Medium |
| A4 | Dedication sits 10.5 mm above the vertical centre of the page | Medium |
| A5 | Contents: section numbers from x.10 touch the heading text | Medium |
| A6 | Lists of tables and figures: label touches or overlaps the caption (Turkish from x.10, English at x.100) | Medium |
| A13 | L1–L4 headings: 12 pt line pitch on two-line headings, and 9 pt too little space above L2–L4 | Medium |
| A14 | Space around equations is not controlled: 20 pt too much above in the sample | Medium |
| A18 | Page number on landscape pages is placed by hand: 24.3 and 37.5 mm from the edge on two of three sample pages | Medium |
| A26 | Appendix text is set with 1.5-line spacing, not single | Medium |
| A27 | Appendix equation numbers are fixed to "A" with a stray space: "( A.1)" in Appendix B | Medium |
| A7 | Contents: leader dots of L1 entries are not bold | Low |
| A8 | Heading and contents entry read "TABLE OF CONTENTS"; **M** has "CONTENTS" | Low |
| A9 | Preface: author name is not right-aligned unless it is long enough | Low |
| A10 | Abbreviations and symbols: colon follows the term, no aligned colon column | Low |
| A11 | "Page" label in the lists of tables and figures ends 1.1 mm before the margin | Low |
| A15 | Space above float captions is 5–9 pt short | Low |
| A16 | 12 pt above and below lists (rule gives 6 pt); 24 pt around block quotes | Low |
| A17 | Sample: equations cited as "Equation 3.1"; landscape table has an inner vertical rule and a `\cline` | Low |
| A19 | `tekyonlu` (one-sided) is documented but not declared; **M** requires duplex | Low |
| A24 | Numeric list: labels right-aligned, text at 11.0 mm, not left-aligned with a 12.5 mm indent | Low |
| A25 | Sample bibliography: hand-typed `@literal` entries cite and sort wrongly; "APA 6 or APA 7" in the documentation | Low |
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
| I3 | §3.11 (p. 58) vs §2.6.3 (p. 23) | Appendix equations: "(A 1.1)" in one place, letter and number "separated by a period" in the other | A27 cannot be fixed without a decision |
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
