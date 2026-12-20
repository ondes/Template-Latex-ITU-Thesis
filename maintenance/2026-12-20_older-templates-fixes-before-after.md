# Older templates: fixes for #8 and #14, before and after

- **Date:** 2026-12-20. **Branch:** `bar/itu_lee_updates_2026march`.
- **Scope:** the three fixes made to the five older templates: `Template-Thesis`, `Template-Thesis-V2`, Proposal, Progress Report, Interim Report. They are not audit findings, because the audit covers the official template only. The same defects in `Template-Thesis-2026` are A12, A6 and A5 in the [report on that folder](2026-12-20_template-2026-fixes-before-after.md).
- **Headings:** GitHub issue and what the templates did. **First line:** commit and its subject. **Second line:** the issue, the rule and the matching audit finding. **M** = thesis writing manual, March 2026, from <https://lee.itu.edu.tr/belgeler>.
- **Screenshots:** test builds as in [`maintenance/checks/run.sh`](checks/run.sh): headings near the end of a page, 104 tables. "Before" is built from the parent of the commit, "After" from the commit.
- **Diffs:** `Template-Thesis`, and `Template-Thesis-V2` where its code differs. The three report classes get the same change as `Template-Thesis`. One line of context.
- **Made with** local scripts, not committed (`.tmp/scripts/report_*.py`): `git archive` of each commit, `latexmk`, `pdftoppm` crops.
- **Sample PDFs** of the five templates were rebuilt in `52991ee`; their page counts did not change.

## #14 · A heading can be the last line of a page

[`ec25eb7`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/ec25eb796c87a493384297fbe6c606954c42e5bf) Thesis and report classes: never leave a heading as the last line of a page (#14)  
**Issue:** [#14](https://github.com/ondes/Template-Latex-ITU-Thesis/issues/14). **Rule:** **M** §3.1 (p. 40). Same defect in the official template: A12.

| | Before | After |
|---|---|---|
| Template-Thesis, bottom of page 281 | ![before](img/older-fixes/issue14-1-before.png) | ![after](img/older-fixes/issue14-1-after.png) |
| Top of page 282 | ![before](img/older-fixes/issue14-2-before.png) | ![after](img/older-fixes/issue14-2-after.png) |

Test build: `\section*` placed near the end of a page. Stranded headings in the test: 13 of 34 in Template-Thesis, 18 of 34 in the Progress Report → 0. The Proposal and the Interim Report share the code. Template-Thesis-V2 never had the defect and is unchanged.

<details><summary>Diff (Template-Thesis)</summary>

```diff
--- a/thesis_itu.cls
+++ b/thesis_itu.cls
@@ -789,2 +789,5 @@
 % Numbered and unnumbered section settings - SBÖ
+% A page break is welcome before a heading, but not directly after another heading:
+% a heading must never be the last line of a page.
+\newcommand{\th@HeadingBreak}{\if@nobreak\nobreak\else\goodbreak\fi}
 \def\section{\@ifstar\unnumberedsection\numberedsection}
@@ -799,5 +802,5 @@
   \removelastskip
-  \vspace*{12pt}\goodbreak % It was 18pt, but this is before the section spacing, therefore it should be 12pt - SBÖ
+  \vspace*{12pt}\th@HeadingBreak % It was 18pt, but this is before the section spacing, therefore it should be 12pt - SBÖ
   \refstepcounter{section}%
-  \noindent
+  \nobreak\noindent
   \leavevmode
@@ -807,5 +810,6 @@
   #2\quad
-  \endgroup\goodbreak
+  \endgroup\par\nobreak
   \vskip 6pt\nobreak   		% Added for spacing after the section title - SBÖ
-  \addcontentsline{toc}{section}{\protect\numberline{\thesection}#1}}
+  \addcontentsline{toc}{section}{\protect\numberline{\thesection}#1}\nobreak
+  \@afterheading}
 \def\unnumberedsectionwithtwoarguments[#1]#2{
@@ -813,4 +817,4 @@
   \removelastskip
-  \vspace*{12pt}\goodbreak
-  \noindent
+  \vspace*{12pt}\th@HeadingBreak
+  \nobreak\noindent
   \leavevmode
@@ -819,5 +823,6 @@
   #2\quad
-  \endgroup\goodbreak
+  \endgroup\par\nobreak
   \vskip 6pt\nobreak   		% Added for spacing after the section title - SBÖ
-  \addcontentsline{toc}{section}{#1}}
+  \addcontentsline{toc}{section}{#1}\nobreak
+  \@afterheading}

@@ -834,5 +839,5 @@
   \removelastskip
-   \vspace*{6pt}\goodbreak 	% It was 12pt, but this is before the section spacing, therefore it should be 6pt - SBÖ
+   \vspace*{6pt}\th@HeadingBreak 	% It was 12pt, but this is before the section spacing, therefore it should be 6pt - SBÖ
   \refstepcounter{subsection}
-  \noindent
+  \nobreak\noindent
   \leavevmode
@@ -842,5 +847,6 @@
   #2\quad
-  \endgroup\goodbreak 		% \goodbreak is removed (the below part is added) - SBÖ
+  \endgroup\par\nobreak 		% \goodbreak is removed (the below part is added) - SBÖ
   \vskip 0pt\nobreak   		% Added for spacing after the section title - SBÖ
-  \addcontentsline{toc}{subsection}{\protect\numberline{\thesubsection}#1}}
+  \addcontentsline{toc}{subsection}{\protect\numberline{\thesubsection}#1}\nobreak
+  \@afterheading}
 \def\unnumberedsubsectionwithtwoarguments[#1]#2{%
@@ -848,4 +854,4 @@
   \removelastskip
-  \vspace*{6pt}\goodbreak
-  \noindent
+  \vspace*{6pt}\th@HeadingBreak
+  \nobreak\noindent
   \leavevmode
@@ -854,5 +860,6 @@
   #2\quad
-  \endgroup\goodbreak
+  \endgroup\par\nobreak
   \vskip 0pt\nobreak   		% Added for spacing after the section title - SBÖ
-  \addcontentsline{toc}{subsection}{#1}}
+  \addcontentsline{toc}{subsection}{#1}\nobreak
+  \@afterheading}

@@ -876,5 +883,5 @@
   \removelastskip
-  \vspace*{6pt}\goodbreak
+  \vspace*{6pt}\th@HeadingBreak
   \refstepcounter{subsubsection}
-  \noindent
+  \nobreak\noindent
   \leavevmode
@@ -884,4 +891,5 @@
   #2\quad
-  \endgroup\goodbreak
-  \addcontentsline{toc}{subsubsection}{\protect\numberline{\thesubsubsection}#1}}
+  \endgroup\par\nobreak
+  \addcontentsline{toc}{subsubsection}{\protect\numberline{\thesubsubsection}#1}\nobreak
+  \@afterheading}
 \def\unnumberedsubsubsectionwithtwoarguments[#1]#2{
@@ -889,4 +897,4 @@
   \removelastskip
-  \vspace*{6pt}\goodbreak
-  \noindent
+  \vspace*{6pt}\th@HeadingBreak
+  \nobreak\noindent
   \leavevmode
@@ -895,4 +903,5 @@
   #2\quad
-  \endgroup\goodbreak
-  \addcontentsline{toc}{subsubsection}{#1}}
+  \endgroup\par\nobreak
+  \addcontentsline{toc}{subsubsection}{#1}\nobreak
+  \@afterheading}

@@ -902,4 +911,4 @@
   \removelastskip
-  \vspace*{0pt}\goodbreak 	% It was 6pt, but this is before the section spacing, therefore it should be 0pt - SBÖ
-  \noindent
+  \vspace*{0pt}\th@HeadingBreak 	% It was 6pt, but this is before the section spacing, therefore it should be 0pt - SBÖ
+  \nobreak\noindent
   \leavevmode
@@ -908,5 +917,6 @@
   #2\quad
-  \endgroup\goodbreak
+  \endgroup\par\nobreak
   \vskip -6pt\nobreak  		% Added for spacing after the section title - SBÖ
-  \addcontentsline{toc}{subsubsubsection}{#1}}
+  \addcontentsline{toc}{subsubsubsection}{#1}\nobreak
+  \@afterheading}

```

</details>

## #8 · Lists of tables and figures: the label collides with the colon or the caption

[`626b083`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/626b083df52e8717dd642bfb8d48a912e15ffc81) Lists of tables and figures: label no longer collides with colon or caption (#8)  
**Issue:** [#8](https://github.com/ondes/Template-Latex-ITU-Thesis/issues/8). No rule stated. Same defect in the official template: A6.

| | Before | After |
|---|---|---|
| Template-Thesis, Turkish | ![before](img/older-fixes/issue08-1-before.png) | ![after](img/older-fixes/issue08-1-after.png) |
| Template-Thesis-V2, Turkish | ![before](img/older-fixes/issue08-2-before.png) | ![after](img/older-fixes/issue08-2-after.png) |

Turkish test builds with 104 tables. Template-Thesis: the colon is printed over the number from the tenth table of a chapter. Template-Thesis-V2: from the hundredth. The label column now grows with the label; lists with shorter labels are unchanged.

<details><summary>Diff (Template-Thesis)</summary>

```diff
--- a/thesis_itu.cls
+++ b/thesis_itu.cls
@@ -716,5 +716,11 @@
 \def\toclevel@subsubsubsection{4} % Bookmark level for hyperref
-\renewcommand*\l@table{\@lofline{1}{0em}{5.5em}}
+% Label column of the lists of tables and figures. It is widened when a label with a
+% three-digit number (e.g. "\c{C}izelge 3.100") would not fit; the colon sits 8pt inside it.
+\newlength{\th@ListLabelWidth}
+\newcommand{\th@SetListLabelWidth}[2]{% #1 usual width, #2 label name
+  \settowidth{\th@ListLabelWidth}{\bfseries #2\ 0.000}\addtolength{\th@ListLabelWidth}{8pt}%
+  \ifdim\th@ListLabelWidth<#1\relax \setlength{\th@ListLabelWidth}{#1}\fi}
+\renewcommand*\l@table{\@lofline{1}{0em}{\th@ListLabelWidth}}
 %\renewcommand*\l@figure\l@table									% Removed - SBÖ
-\renewcommand*\l@figure{\@lofline{1}{0em}{6em}}  					% {1}{0em}{5.5em}} - SBÖ
+\renewcommand*\l@figure{\@lofline{1}{0em}{\th@ListLabelWidth}}  					% {1}{0em}{5.5em}} - SBÖ

@@ -1554,2 +1560,3 @@
     \setlength{\parskip}{\LoTparskip}%
+    \th@SetListLabelWidth{5.5em}{\tablename}%
     \@starttoc{lot}%
@@ -1576,2 +1583,3 @@
     \setlength{\parskip}{\LoFparskip}%
+    \th@SetListLabelWidth{6em}{\figurename}%
     \@starttoc{lof}%
```

</details>

<details><summary>Diff (Template-Thesis-V2)</summary>

```diff
--- a/itutez.cls
+++ b/itutez.cls
@@ -605,8 +605,14 @@
 \DeclareCaptionLabelSeparator{colon}{\bfseries~:~}
-\DeclareCaptionListFormat{itutable}{\begin{tabular}{@{}p{5.3em}@{}r@{}}
+% Label column of the lists of tables and figures. It is widened when a label with a
+% three-digit number (e.g. "\c{C}izelge 3.100") would not fit.
+\newlength{\th@ListLabelWidth}
+\newcommand{\th@SetListLabelWidth}[1]{% #1 label name
+  \settowidth{\th@ListLabelWidth}{\bfseries #1~0.000}%
+  \ifdim\th@ListLabelWidth<5.3em \setlength{\th@ListLabelWidth}{5.3em}\fi}
+\DeclareCaptionListFormat{itutable}{\begin{tabular}{@{}p{\th@ListLabelWidth}@{}r@{}}
   \bfseries\tablename#1~\thetable & \bfseries : \\ \end{tabular}}
-\DeclareCaptionListFormat{itufigure}{\begin{tabular}{@{}p{5.3em}@{}r@{}}
+\DeclareCaptionListFormat{itufigure}{\begin{tabular}{@{}p{\th@ListLabelWidth}@{}r@{}}
 \bfseries\figurename#1~\thefigure & \bfseries : \\ \end{tabular}}
 \DeclareCaptionLabelFormat{subfigure}{\figurename#1~\thefigure\alph{subfigure}}
-\DeclareCaptionListFormat{itusubfigure}{\begin{tabular}{@{}p{5.3em}@{}r@{}}
+\DeclareCaptionListFormat{itusubfigure}{\begin{tabular}{@{}p{\th@ListLabelWidth}@{}r@{}}
   \bfseries\figurename~#1\alph{subfigure} & \bfseries : \\ \end{tabular}}
@@ -743,5 +749,5 @@
 \renewcommand*\l@subsubsection{\@dottedtocline{3}{3.3em}{3.0em}}
-\renewcommand*\l@table{\@loftline{1}{0em}{6em}}
-\renewcommand*\l@figure{\@loftline{1}{0em}{6em}}
-\renewcommand*\l@subfigure{\@loftline{1}{0em}{6em}}
+\renewcommand*\l@table{\@loftline{1}{0em}{\dimexpr\th@ListLabelWidth+0.7em\relax}}
+\renewcommand*\l@figure{\@loftline{1}{0em}{\dimexpr\th@ListLabelWidth+0.7em\relax}}
+\renewcommand*\l@subfigure{\@loftline{1}{0em}{\dimexpr\th@ListLabelWidth+0.7em\relax}}

@@ -1456,2 +1462,3 @@
     \setlength{\parskip}{\loftparskip}
+    \th@SetListLabelWidth{\tablename}%
     \@starttoc{lot}
@@ -1483,2 +1490,3 @@
     \setlength{\parskip}{\loftparskip}
+    \th@SetListLabelWidth{\figurename}%
     \@starttoc{lof}
```

</details>

## No issue · Contents: a section number from x.10 overprints its title

[`a2f8c23`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/a2f8c23189195b9f9ce68d17f26a7291522f0ba5) Contents: a wide section number no longer overprints its title  
No GitHub issue: found by the first run of `maintenance/checks/run.sh`. No rule stated. Same defect in the official template: A5.

| | Before | After |
|---|---|---|
| Template-Thesis, contents | ![before](img/older-fixes/contents-1-before.png) | ![after](img/older-fixes/contents-1-after.png) |

Test build with more than nine sections in a chapter. The same six lines are added to all five classes.

<details><summary>Diff (Template-Thesis)</summary>

```diff
--- a/thesis_itu.cls
+++ b/thesis_itu.cls
@@ -622,2 +622,8 @@
 % section, subsection, subsubsection Settings in TOC
+% A number wider than its column in the contents or a list (e.g. section "2.10") pushes
+% the title to the right instead of running into it. Numbers that fit are set as before.
+\renewcommand*\numberline[1]{%
+  \setbox\@tempboxa\hbox{#1}%
+  \ifdim\wd\@tempboxa>\@tempdima \box\@tempboxa\hskip 0.25em\relax
+  \else \hb@xt@\@tempdima{#1\hfil}\fi}
 \def\@tocline#1#2#3#4#5{
```

</details>
