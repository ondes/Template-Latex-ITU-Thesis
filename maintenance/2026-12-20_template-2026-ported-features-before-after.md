# Template-Thesis-2026: features taken from the older templates, before and after

- **Date:** 2026-12-20. **Branch:** `bar/itu_lee_updates_2026march`.
- **Scope:** three features of `Template-Thesis` and `Template-Thesis-V2` that the official template lacks, added to the four folders of [`Template-Thesis-2026`](../Template-Thesis-2026/). They are not audit findings; P2 also implements a rule that the audit lists as not implemented. Fixes of the audit findings: [first report](2026-12-20_template-2026-fixes-before-after.md). Fixes in the older templates: [second report](2026-12-20_older-templates-fixes-before-after.md).
- **Headings:** what the official template does. **First line:** commit and its subject, without the prefix "Template-Thesis-2026:". **Second line:** where the feature comes from, the rule if there is one, and the number of the change in [CHANGES.md](../Template-Thesis-2026/CHANGES.md). **M** = thesis writing manual, March 2026, from <https://lee.itu.edu.tr/belgeler>.
- **Screenshots:** "Before" is built from the parent of the commit, "After" from the commit. A "test build" adds test content to the sample.
- **Diffs:** one of the four folders (the change is the same in all four, with Turkish sample text in the Turkish folders), one line of context, long lines cut.
- **Made with** local scripts, not committed (`.tmp/scripts/report_*.py`): `git archive` of each commit, `latexmk`, `pdftoppm` crops.
- **Checks:** the four samples build with 0 errors, 0 warnings and 0 overfull boxes, 59 pages each. `maintenance/checks/run.sh`: 32 checks pass with the three commits.
- **Not taken over, on purpose:** one source for Turkish and English, the switch between citation styles, the undergraduate, old-institute and `dijital` options, fonts, the spine page. Reasons: [plan](2026-12-20_lee-2026-update-plan.md), section 9, "Still open".

## P1 · Turkish text is divided by the English hyphenation rules

[`b103994`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/b10399448ffadb0660382786e760d1c212447d15) hyphenate Turkish text by the Turkish rules  
**Source:** `Template-Thesis-V2` loads `babel` with Turkish ([`itutez.cls` L112–114](https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L112-L114)). No rule in **M**; Turkish spelling. **Change** 32 in CHANGES.md.

| | Before | After |
|---|---|---|
| Turkish APA sample, page 44 | ![before](img/2026-ported/P1-1-before.png) | ![after](img/2026-ported/P1-1-after.png) |
| Page 29 | ![before](img/2026-ported/P1-2-before.png) | ![after](img/2026-ported/P1-2-after.png) |

Before, the class selects no hyphenation patterns, so Turkish words break as English ones: "bulunuy-orsa", "fay-dalanılmışsa". After: "bulunu-yorsa", "faydala-nılmışsa". The patterns are those of the LaTeX format, the same ones `babel` uses; `babel` itself is not loaded. The English abstract of a Turkish thesis and the reference list keep the English rules. Line breaks change on 4 of the 57 pages of each Turkish sample and on none of the English samples.

<details><summary>Diff (Turkish APA folder)</summary>

```diff
--- a/itutez.cls
+++ b/itutez.cls
@@ -134,2 +134,9 @@
 %======================================= HYPHENATION SETTINGS =======================================
+% Hyphenation patterns of the language of the text. The official template selects none, so
+% Turkish text was hyphenated by the English rules ("bulunuy-or"). The patterns are part of
+% the LaTeX format; where a format has none for Turkish, nothing changes. Minimum fragment
+% lengths as in babel. The reference list keeps the English rules: most titles are English.
+\newcommand*{\th@HeceTR}{\@ifundefined{l@turkish}{}{\language\l@turkish \lefthyphenmin\tw@ \righthyphenmin\thr@@}}
+\newcommand*{\th@HeceEN}{\@ifundefined{l@english}{\language\z@}{\language\l@english}\lefthyphenmin\tw@ \righthyphenmin\thr@@}
+\AtBeginDocument{\if@Ingilizce\else\th@HeceTR\fi}
 % Heceleme için hyphenpenalty değerini küçültebilirsiniz.
@@ -1329,3 +1336,3 @@
      \sloppy
-     \th@ozetStash   % the actual ozet
+     \begingroup\th@HeceTR \th@ozetStash\par\endgroup   % the actual ozet, hyphenated as Turkish
      }
@@ -1343,3 +1350,3 @@
      \sloppy
-     \th@abstractStash   % the actual abstract
+     \begingroup\th@HeceEN \th@abstractStash\par\endgroup   % the actual abstract, hyphenated as English
      }
@@ -1444,3 +1451,3 @@
      \chapter*{\bibname}%
-     \singlespacing
+     \singlespacing\th@HeceEN
      \addtocontents{toc}{\protect\addvspace{0\p@}}
@@ -1475,3 +1482,3 @@
   \let\bibname\th@bibname
-  \renewcommand{\bibliographyprenote}{\singlespacing\interlinepenalty\@M % an entry is never split across two pages
+  \renewcommand{\bibliographyprenote}{\singlespacing\th@HeceEN\interlinepenalty\@M % an entry is never split across two pages
     \addcontentsline{toc}{chapter}{\bf{\protect\bibnameToC}}}%
```

</details>

## P2 · A table longer than one page cannot continue on the next page

[`198878b`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/198878b41980a72eb43e8a63ee724486e4b49662) tables longer than one page repeat their headers under a "(continued)" caption  
**Rule:** **M** §2.6.1 (p. 21): "(continued)" between the table number and the caption on each further page, column headers repeated. Listed as not implemented in the [audit](2026-12-20_manual-vs-official-template-audit.md) (G3). **Source:** `longtable` and `\continuedname` in `Template-Thesis` ([`defs.tex` L67](https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/defs.tex#L67), [`thesis_itu.cls` L391](https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L391)) and `Template-Thesis-V2` ([`itutez.cls` L100](https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L100)). **Change** 33 in CHANGES.md.

| | Before | After |
|---|---|---|
| Where the page ends | ![before](img/2026-ported/P2-1-before.png) | ![after](img/2026-ported/P2-1-after.png) |
| Top of the next page | No next page: the table does not break | ![after](img/2026-ported/P2-2-after.png) |

Before (test build): the 50 rows in a `table` float, the only table form of the template. The float takes a page of its own, runs through the page number and ends about 3 mm from the paper edge; the log says "Float too large for page by 63.6pt". After: sample table 3.4, new in chapter 3, breaks after row 40; the next page starts with the "(continued)" caption and the column headers. Distances as for a table float: caption 31.6 pt below the text (float: 31.7), text 36.7 pt below the last row (float: 36.7). `\continuedcaption` also works in a table or figure float that continues the one before it: the sample's landscape table, continued by hand upstream, now uses it, with unchanged output. Turkish: "Çizelge 3.4 (devamı): …". The usage guide gets one line in each language. Samples: 57 → 59 pages.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/chapters/ch3.tex
+++ b/chapters/ch3.tex
@@ -144,3 +144,3 @@
 {\renewcommand{\arraystretch}{1.1} % Increased row spacing
-\caption*{\textup{\textbf{\tablename~\ref{table:landscape_table1} (continued):}} Example of a table caption that spans more than one line, example  …
+\continuedcaption{Example of a table caption that spans more than one line, example of a table caption that spans more than one line. Each table ca …
 \centering
@@ -165 +165,73 @@

+\subsection{Sample table that is longer than one page}
+Vivamus et consectetur lectus. Phasellus at ante eu nisl blandit consectetur. Curabitur quis auctor massa, sed gravida eros ut ligula dictum pharet …
+
+% A table that is longer than one page: longtable repeats the column headers, and
+% \continuedcaption writes "Table 3.4 (continued): ..." on each further page (manual, section 2.6.1).
+\begin{longtable}{cccc}
+\caption{Example of a table that is longer than one page.}
+\label{table:long_table}\\
+\hline
+Column A & Column B & Column C & Column D \\
+\hline
+\endfirsthead
+\continuedcaption{Example of a table that is longer than one page.}\\
+\hline
+Column A & Column B & Column C & Column D \\
+\hline
+\endhead
+\hline
+\endfoot
+Row 1 & Row 1 & Row 1 & Row 1 \\
+Row 2 & Row 2 & Row 2 & Row 2 \\
+% ... rows 3 to 49, not shown here ...
+Row 50 & Row 50 & Row 50 & Row 50 \\
+\end{longtable}
+
+Donec sit amet sodales ipsum, quis gravida est. Phasellus eget metus ut tortor mollis tristique ut eu nisi. Duis varius dolor a tempus faucibus.
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -102,2 +102,11 @@
 \g@addto@macro\@floatboxreset{\vskip 5.2\p@}
+% Tables longer than one page (manual, section 2.6.1): the longtable package repeats the
+% column headers, and \continuedcaption writes "Table 3.4 (continued): ..." above each
+% further part. \continuedcaption also works in a table or figure float that continues the
+% float before it. \LTpre and \LTpost give a long table the distances of a table float.
+\RequirePackage{longtable}
+\setlength{\LTcapwidth}{\linewidth}
+\setlength{\LTpre}{19.1\p@}\setlength{\LTpost}{-0.6\p@}
+\newcommand*{\continuedname}{\if@Ingilizce continued\else devam\i\fi}
+\newcommand{\continuedcaption}[1]{\caption*{\textup{\textbf{\csname\@captype name\endcsname~\csname the\@captype\endcsname\ (\continuedname):}} #1}}

```

</details>

## P3 · Landscape pages lie on their side on screen

[`1a9e63c`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/1a9e63c84ee7466cdfbe3a7139ac37fdffa7e9d9) landscape pages are shown upright on screen  
**Source:** `Template-Thesis-V2` ([`itutez.cls` L88](https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L88)). No rule in **M**: reading on screen. **Change** 34 in CHANGES.md.

| | Before | After |
|---|---|---|
| Page 38 as a PDF viewer shows it | ![before](img/2026-ported/P3-1-before.png) | ![after](img/2026-ported/P3-1-after.png) |

The content of the page is the same; the PDF now marks pages 38, 41 and 42 as rotated, so a viewer turns them. Printed, the sheet is unchanged. The page number is still placed by the class (A18).

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -68,3 +68,5 @@
 \RequirePackage{graphicx}
-\usepackage{lscape}
+% pdflscape is lscape plus a mark in the PDF: a viewer shows a landscape page upright.
+% On paper nothing changes: the sheet is read by turning it to the right.
+\usepackage{pdflscape}
 % Landscape pages: the class sets the page number on the long edge, turned like the page
```

</details>

## Not shown

Commits that change no template behaviour: sample PDFs (`d069777`), `CHANGES.md` (`c372958`), plan and audit (`6ac4934`).
