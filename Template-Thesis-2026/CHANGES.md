# Changes against the official template

- **Upstream:** official LaTeX thesis template of the ITU Graduate School, version 2.0.0 (October 2026), from <https://lee.itu.edu.tr/belgeler>. Downloaded 2026-12-20. MIT licence, see [LICENSE](LICENSE).
- **Unmodified copy:** commit `2cf1a59`. `git diff 2cf1a59 -- Template-Thesis-2026` shows every change listed here.
- **Usage guide:** [README.md](README.md) is the upstream guide with a notice at the top that this copy is unofficial and modified (`ab5dc60`), and with the edits of changes 16, 26, 30, 31 and 33. It mentions `.devcontainer` and `.vscode`; the download does not contain them.
- **Licence of the changes:** the changes listed here are released under the same MIT licence as upstream.
- **Exception, LPPL:** `ituapa7.bst` and `ituapa7num.bst` (changes 27 and 29) are modified copies of `apacite.bst` from the [apacite package](https://ctan.org/pkg/apacite). They stay under the LaTeX Project Public License 1.3 or later, as their headers say. Upstream's own `itubib.bst` is under the LPPL as well.

| # | Change | Files | Commit | Reason |
|---|---|---|---|---|
| 1 | A heading is never the last line of a page | `ituthesis.cls`, `itutez.cls`: heading macros | `3f6b085` | Manual §3.1 (p. 40). Upstream could break the page after `\section*`, `\subsection*`, `\subsubsection*`, and between a heading and the sub-heading right after it; the latter also gave wrong page numbers in the contents |
| 2 | Labels in the lists of tables and figures do not run into the caption | `thesis.tex`, `tez.tex`: end of the list settings | `dbd4768` | Upstream: the Turkish label "Çizelge x.10:" nearly touches the caption (1.3 pt gap) and "Çizelge x.100:" overlaps it; English touches at x.100 |
| 3 | In the contents, a section number wider than its column pushes the title to the right | `thesis.tex`, `tez.tex`: after change 2 | `ddc9558` | Upstream: from the tenth section of a chapter ("5.10", "5.10.1") the number overprints the title |
| 4 | Inner covers are centred within the column | Classes: cover macros | `048de52` | Manual §2.7.1.2 (pp. 25–28). Upstream centres them on the page, 7.5 mm to the left |
| 5 | The date of defense stays 25 cm from the top | Classes: approval page | `a84cfbb` | Manual §2.8 (p. 34). Upstream: 19 cm with an advisor and three jury members |
| 6 | The dedication is vertically centred on the page | Classes: dedication page | `66aa5d9` | Manual §3.2 (p. 41). Upstream: 10.5 mm above the centre |
| 7 | A reference entry is never split across two pages | Classes: bibliography | `ca0f28f` | Manual §3.10.1.3 (p. 55), §3.10.2.3 (p. 57) |
| 8 | Non-consecutive numeric citations print as "[1], [3]" | Classes: one line removed | `7b7024e` | Manual §3.10.2.1 (p. 56). Upstream: "[1,3]" |
| 9 | Sample PDFs of the four variants | `samples/` | `5836e43`, rebuilt in `b9651c1`, `e3f6988` and `d069777` | Same as the other folders of this repository |
| 10 | This file | `CHANGES.md` | — | Record of the differences |
| 11 | The contents heading and its own entry read "CONTENTS" | Classes | `3cee2c1` | Manual §1 (p. 13), §3.1 (p. 40); A8. Upstream: "TABLE OF CONTENTS" |
| 12 | Bold leader dots for level-1 entries in the contents | `thesis.tex`, `tez.tex`: `\cftchapleader` | `2c9cbb4` | Manual §3.4 (p. 42); A7 |
| 13 | The author name under the preface is right-aligned | Classes: preface | `16f3294` | Manual §3.3 (p. 42); A9. Upstream: "Name Surname" ends 6.5 mm before the margin |
| 14 | Abbreviations and symbols: bold colon in a column 25 mm from the margin | Classes: `\kisaltma` | `ae32c5e` | Manual §3.5 (p. 43); A10. Upstream: colon attached to the term |
| 15 | "Page" above the lists of tables and figures ends at the margin | `thesis.tex`, `tez.tex`: `\cftmarklof`, `\cftmarklot` | `ae6bef0` | A11. Upstream: 1.1 mm short (a stray space in `tocloft`) |
| 16 | Option `tekyonlu` is declared and warns that the manual requires duplex | Classes; main-file comment; `README.md` | `2a2b3bb` | Manual §2.1 (p. 15); A19. Upstream documents the option but does not declare it |
| 17 | CV sample without photo, birth and e-mail lines; `fig/photo.png` removed | `ozgecmis.tex`, `fig/` | `dc65131` | Manual §3.12 (p. 59); A28 |
| 18 | The class places the page number of a landscape page, 13.4 mm from the long edge | Classes: after `lscape`; `ch3.tex` | `e79bd7d` | Manual §2.2 (p. 16), §2.5 (p. 20); A18. Upstream: by hand in the sample, 14 to 38 mm |
| 19 | Sample cites equations as "(3.1)"; the landscape table has three rules | `ch3.tex` | `2b681d3` | Manual §2.6.3 (pp. 23–24), §2.6.1 (p. 20); A17 |
| 20 | 6 pt above and below lists; block quotes at paragraph distance | Classes: `\@listI`, `quote` | `230bc13` | Manual §3.7 (p. 45), §3.10.1.2 (p. 53); A16. Upstream: 12 pt and 24 pt |
| 21 | Headings in 1.5-line spacing, with the full space above levels 2 to 4 | Classes: heading macros, abstract pages | `9bdfaa8` | Manual §3.1 (p. 40); A13. Upstream: 12 pt between the lines of a heading, 9 pt too little above |
| 22 | 12 pt above and below equations; no blank lines around the sample equations | Classes: "EQUATION SETTINGS"; `ch3.tex` | `b2811e8` | Manual §2.6.3 (p. 23); A14. Upstream: 20 pt too much above in the sample |
| 23 | 12 pt above the caption of a float | Classes: after the caption settings | `f108a63` | Manual §2.6.1 (p. 21), §2.6.2 (p. 22); A15. Upstream: 5 pt short |
| 24 | Appendix text in single spacing | Classes: `\eklerbolum` | `3306e09` | Manual §3.11 (p. 57); A26 |
| 25 | Appendix equations carry the letter of their appendix: "(B.1)" | Classes: `\eklerbolum` | `8d0fba7` | Manual §2.6.3 (p. 23); A27. Upstream: "( A.1)" in every appendix. §3.11 shows "(A 1.1)" instead (audit, I3) |
| 26 | Subtitle: `\subtitle` and `\altbaslik`, regular on the covers, after a colon in the abstract titles | Classes; `thesis.tex`, `tez.tex`; `README.md` | `061939e` | Manual §2.7.1.2 (p. 26), §3.6 (p. 44); A3 |
| 27 | APA folders follow APA 7: "et al." from the first citation, "&" in running text, up to 20 authors in the list, no place of publication, theses as "[Doctoral dissertation, University]" | Classes: `\th@APAAyar`; `thesis.tex`, `tez.tex`; new `ituapa7.bst` | `35b90f4` | Manual §3.10 (pp. 49–55); A21. Upstream: `apacite.bst`, APA 6 |
| 28 | Numeric list: number at the margin, text 12.5 mm in | Classes: `thebibliography` | `5f5b567` | Manual §3.10.2.3 (p. 57); A24. Upstream: numbers right-aligned, text 11.0 mm in |
| 29 | Numeric folders list the references in APA 7 form, in the order of first citation | Classes; `thesis.tex`, `tez.tex`; new `ituapa7num.bst`; `thesis.bib`, `tez.bib` (now the example entries of the APA folders) | `af17277` | Manual §3.10.2.3 (p. 57); A22. Upstream: `itubib.bst`, older entry form |
| 30 | Example entries of type `literal` are cited by surname and listed in the right place; notes name APA 7 only | The four `.bib` files; main-file comments; `README.md` | `f390ed9` | Manual §3.10 (p. 49), §3.10.1.3 (p. 55); A25. Upstream: "(Alfredson, T., 2008)", "(3458, 1938)" |
| 31 | The usage guide lists the two style files | `README.md` | `2e62cd6` | Follows changes 27 and 29 |
| 32 | Turkish text is hyphenated by the Turkish rules | Classes: hyphenation settings, the two abstract pages, reference list | `b103994` | Upstream selects no hyphenation patterns, so Turkish words are divided by the English rules ("bulunuy-or"). The English abstract and the reference list keep the English rules. `Template-Thesis-V2` does this with babel |
| 33 | Tables longer than one page: `longtable` with the distances of a table float, and `\continuedcaption` | Classes; `chapters/ch3.tex`, `bolumler/ch3.tex` (new sample table 3.4; the landscape table uses the new command); `README.md` | `198878b` | Manual §2.6.1 (p. 21): "(continued)" after the table number, column headers repeated. Upstream: no support, the sample types the caption of a continued table by hand. `Template-Thesis` and `Template-Thesis-V2` load `longtable` |
| 34 | Landscape pages are shown upright on screen | Classes: `pdflscape` replaces `lscape` | `1a9e63c` | Reading on screen. The page itself is unchanged, the PDF only marks it as rotated. As in `Template-Thesis-V2` |

"Classes" are `ituthesis.cls` (English) and `itutez.cls` (Turkish); each change is made in all four folders. Nothing else differs from upstream. All four samples have 59 pages (upstream: 57 APA, 55 numeric; the numeric samples now list the 48 example entries of the APA samples, and the sample table of change 33 adds two pages).

Changes 4 to 8 and 11 to 30 come from the [audit against the manual](../maintenance/2026-12-20_manual-vs-official-template-audit.md); the Reason column gives the finding (A1, A2, A4, A20 and A23 for changes 4 to 8). The audit's status section says what was measured before and after each change, and what is still open: the rules upstream does not implement, and the APA 7 points listed there under A21. Changes 32 to 34 are features of the older templates of this repository; change 33 also implements a rule of the manual that the audit lists as not implemented.

What changes for an author who moves from upstream:

- **Numeric folders:** load `apacite` with `nocitation` and use `\bibliographystyle{ituapa7num}`, as the main file does. Entries written for `itubib.bst` with non-standard fields need the standard BibTeX fields.
- **Names in the `.bib` file:** letters outside ASCII in `author` and `editor` are written as LaTeX commands (`{\c S}`, `{\"O}`). This was already so upstream; the usage guide now says it.
- **Subtitle:** goes into `\subtitle` or `\altbaslik`, not into the third title line.
- **Equations:** no blank line before or after an equation in the source.
- **Landscape pages:** no page number is typed by hand.
- **Turkish text:** words are divided differently, so line and page breaks can move.
- **Long tables:** `longtable` and `\continuedcaption` are available; a table continued by hand as upstream does still works.

To take a new upstream version: replace the four template folders, keep `ituapa7.bst` and `ituapa7num.bst`, then apply changes 1 to 8 and 11 to 34 again.
