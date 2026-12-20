# Template-Thesis-2026: fixes against the manual, before and after

- **Date:** 2026-12-20. **Branch:** `bar/itu_lee_updates_2026march`.
- **Scope:** every change made to the official template v2.0.0 in [`Template-Thesis-2026`](../Template-Thesis-2026), in the order of the audit findings, A1 to A28. The older templates have [their own report](2026-12-20_older-templates-fixes-before-after.md).
- **Headings:** audit finding and what the official template does. Findings A1–A28: [audit](2026-12-20_manual-vs-official-template-audit.md).
- **First line:** commit and its subject, without the prefix "Template-Thesis-2026:". **Second line:** the rule, and the number of the change in [CHANGES.md](../Template-Thesis-2026/CHANGES.md). **M** = thesis writing manual, March 2026, from <https://lee.itu.edu.tr/belgeler>.
- **Screenshots:** "Before" is built from the parent of the commit, "After" from the commit. English APA sample unless the row says otherwise; a "test build" adds test content to the sample. Red lines are guides drawn on the screenshot.
- **Diffs:** one of the four folders (the change is the same in all four), one line of context, long lines cut.
- **Made with** local scripts, not committed (`.tmp/scripts/report_*.py`): `git archive` of each commit, `latexmk`, `pdftoppm` crops.
- **Status:** 28 findings, 27 fixed, A21 fixed in part (open APA 7 points: audit, "A21 and A22"). 26 entries have screenshots; A19 and A28 change nothing in the PDF.

## A1 · Inner covers are centred on the page, not within the column

[`048de52`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/048de5255c0d1104086cfd1d196456af54a7b3c5) centre the inner covers within the column  
**Rule:** **M** §2.7.1.2 (pp. 25–28). **Change** 4 in CHANGES.md.

| | Before | After |
|---|---|---|
| Inner cover, page 3, full page width | ![before](img/2026-fixes/A01-1-before.png) | ![after](img/2026-fixes/A01-1-after.png) |

Red line: centre of the column (112.5 mm; binding margin 4 cm, outer margin 2.5 cm). Block centre 105.0 → 112.5 mm.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1062,4 +1062,7 @@
 % \th@KBlok{dikey referans: 0 = üst, 1 = alt}{sayfa üstünden mm}{içerik}
+% Horizontal centre of the cover blocks, in mm from the left page edge: the page centre
+% on the outer cover, the column centre (margins 4 cm and 2.5 cm) on the inner covers.
+\newcommand*{\th@KMerkez}{105}
 \newcommand{\th@KBlok}[3]{%
-  \begin{textblock}{145}[0.5,#1](105,#2)\centering\fontfamily{ptm}\selectfont#3\end{textblock}}
+  \begin{textblock}{145}[0.5,#1](\th@KMerkez,#2)\centering\fontfamily{ptm}\selectfont#3\end{textblock}}

@@ -1095,3 +1098,3 @@
   \th@KBlok{0}{30}{\th@KOndort\bfseries\th@KStrut\th@K@Univ}%
-  \begin{textblock}{30}[0.5,0](105,55)%
+  \begin{textblock}{30}[0.5,0](\th@KMerkez,55)%
     \includegraphics[width=30mm,height=40mm]{\th@KapakLogo}%
@@ -1125,2 +1128,3 @@
   \begingroup
+  \def\th@KMerkez{112.5}% centred within the column (manual, section 2.7.1.2)
   \TPHorizModule=1mm\TPVertModule=1mm
```

</details>

## A2 · "Date of Defense" is 25 cm from the top only with seven signature rows

[`a84cfbb`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/a84cfbbd272eaf32f0c57c3dd1bf7945bd467a34) keep the date of defense 25 cm from the top  
**Rule:** **M** §2.8 (p. 34). **Change** 5 in CHANGES.md.

| | Before | After |
|---|---|---|
| Approval page with an advisor and three jury members | ![before](img/2026-fixes/A02-1-before.png) | ![after](img/2026-fixes/A02-1-after.png) |

Red line: 25 cm from the top of the page. Date line at 190 → 250.0 mm, with four and with seven rows.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1200,2 +1200,5 @@
       \par\vfil}
+    % The signature rows start 9 cm from the top. The box keeps the date line at 25 cm
+    % when there are fewer than seven rows (manual, section 2.8).
+    \vbox to 160mm{%
     \th@ImzaSatiri{\th@Dil{Danışman:}{Advisor:}}{\th@TezYoneticisi}{\th@TezYoneticisiUniv}{20mm}{1}
@@ -1207,3 +1210,3 @@
     \th@JuriSatiri{}{\th@juribes}{\th@juribesuniv}
-    \vspace{20mm}
+    \vss}
     \th@ImzaSatiri{\th@Dil{Savunma Tarihi:}{Date of Defense:}}{\th@Dil{\th@tezsavunmatarih}{\th@defencedate}}{}{20mm}{0}
```

</details>

## A3 · No subtitle support: bold on the covers, no colon in the abstract title

[`061939e`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/061939e19b38f5402b8fb6b686e891b2004786be) subtitle on the covers and in the abstract titles (A3)  
**Rule:** **M** §2.7.1.2 (p. 26), §3.6 (p. 44). **Change** 26 in CHANGES.md.

| | Before | After |
|---|---|---|
| Inner cover | ![before](img/2026-fixes/A03-1-before.png) | ![after](img/2026-fixes/A03-1-after.png) |
| Abstract title | ![before](img/2026-fixes/A03-2-before.png) | ![after](img/2026-fixes/A03-2-after.png) |

New commands `\subtitle` and `\altbaslik`. The subtitle is regular on the covers and follows a colon in the abstract titles.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -415,2 +415,10 @@
 }
+% Subtitle, if there is one (manual, sections 2.7.1 and 3.6): \subtitle for the English title,
+% \altbaslik for the Turkish one. First argument: as on the covers (title case; set in regular
+% weight on a new line, without a colon). Second argument: as in the abstract title (capitals;
+% set in the font of the title, after a colon).
+\newcommand*{\th@SubtitleCover}{}\newcommand*{\th@SubtitleAbs}{}
+\newcommand*{\th@altbaslikKapak}{}\newcommand*{\th@altbaslikOzet}{}
+\newcommand*{\subtitle}[2]{\th@StoreIn{\th@SubtitleCover}{#1}\th@StoreIn{\th@SubtitleAbs}{#2}}
+\newcommand*{\altbaslik}[2]{\th@StoreIn{\th@altbaslikKapak}{#1}\th@StoreIn{\th@altbaslikOzet}{#2}}
 \newcommand*{\tarih}[2]{
@@ -1069,2 +1077,3 @@
 \newcommand*{\th@SatirVarsa}[1]{\ifthenelse{\equal{#1}{}}{}{\\#1}}
+\newcommand*{\th@AltVarsa}[1]{\ifthenelse{\equal{#1}{}}{}{: #1}}% subtitle in an abstract title

@@ -1112,2 +1121,3 @@
     \th@KLet\th@K@BaslikA{th@baslikbir} \th@KLet\th@K@BaslikB{th@baslikiki} \th@KLet\th@K@BaslikC{th@baslikuc}
+    \th@KLet\th@K@AltBaslik{th@altbaslikKapak}
     \th@KLet\th@K@Danisman{\th@KAdvTR} \th@KLet\th@K@EsDanisman{\th@KCoTR}
@@ -1122,2 +1132,3 @@
     \th@KLet\th@K@BaslikA{th@Titlebir} \th@KLet\th@K@BaslikB{th@Titleiki} \th@KLet\th@K@BaslikC{th@Titleuc}
+    \th@KLet\th@K@AltBaslik{th@SubtitleCover}
     \th@KLet\th@K@Danisman{\th@KAdvEN} \th@KLet\th@K@EsDanisman{\th@KCoEN}
@@ -1143,3 +1154,4 @@
     \th@KDolu\th@K@BaslikB{\\\th@KStrut\th@K@BaslikB}%
-    \th@KDolu\th@K@BaslikC{\\\th@KStrut\th@K@BaslikC}\par\kern0pt}}% kern: alt kenar = son satırın alt sınırı
+    \th@KDolu\th@K@BaslikC{\\\th@KStrut\th@K@BaslikC}%
+    \th@KDolu\th@K@AltBaslik{\\\mdseries\th@KStrut\th@K@AltBaslik}\par\kern0pt}}% kern: alt kenar = son satırın alt sınırı

@@ -1314,3 +1326,3 @@
      \vspace*{\ChapterUstenBosluk}
-     {\parskip\z@\centering\th@titleFtSz\singlespacing \th@baslikbir\th@SatirVarsa{\th@baslikiki}\th@SatirVarsa{\th@baslikuc}\par}
+     {\parskip\z@\centering\th@titleFtSz\singlespacing\lineskiplimit-\maxdimen \th@baslikbir\th@SatirVarsa{\th@baslikiki}\th@SatirVarsa{\th@basliku …
      \vspace{36pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt (the heading line itself is 1.5-line spaced)
@@ -1334,3 +1346,3 @@
      \vspace*{\ChapterUstenBosluk}
-     {\parskip\z@\centering\th@titleFtSz\singlespacing \th@Titlebir\th@SatirVarsa{\th@Titleiki}\th@SatirVarsa{\th@Titleuc}\par}
+     {\parskip\z@\centering\th@titleFtSz\singlespacing\lineskiplimit-\maxdimen \th@Titlebir\th@SatirVarsa{\th@Titleiki}\th@SatirVarsa{\th@Titleuc}\ …
      \vspace{36pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt (the heading line itself is 1.5-line spaced)
--- a/thesis.tex
+++ b/thesis.tex
@@ -111,3 +111,6 @@
 %Adjust the your thesis title
-\title{THESIS TITLE WILL BE WRITTEN IN THIS TEXT BOX}{SECOND LINE IF NECESSARY}{THIRD LINE IF NECESSARY or Subtitle (Must Fit on Three Lines)}
+\title{THESIS TITLE WILL BE WRITTEN IN THIS TEXT BOX}{SECOND LINE IF NECESSARY}{}
+% Subtitle, if there is one (delete the line otherwise); title and subtitle: at most three lines.
+% First argument: as on the covers (title case). Second argument: as in the abstract title (capitals).
+\subtitle{Subtitle If Necessary (Must Fit on Three Lines)}{SUBTITLE IF NECESSARY (MUST FIT ON THREE LINES)}

@@ -116,5 +119,7 @@

-\baslikENG{THESIS TITLE WILL BE WRITTEN IN THIS TEXT BOX}{SECOND LINE IF NECESSARY}{THIRD LINE IF NECESSARY or Subtitle (Must Fit on Three Lines)}
+\baslikENG{THESIS TITLE WILL BE WRITTEN IN THIS TEXT BOX}{SECOND LINE IF NECESSARY}{}

-\baslik{TEZ BAŞLIĞI BU METİN KUTUSUNA YAZILACAKTIR}{GEREKLİ İSE İKİNCİ SATIR}{GEREKLİYSE ÜÇÜNCÜ SATIR ya da Alt Başlık (Üç Satıra Sığmalı)}
+\baslik{TEZ BAŞLIĞI BU METİN KUTUSUNA YAZILACAKTIR}{GEREKLİ İSE İKİNCİ SATIR}{}
+% Subtitle of the Turkish title: as on the covers, then as in the abstract title.
+\altbaslik{Gerekliyse Alt Başlık (Üç Satıra Sığmalı)}{GEREKLİYSE ALT BAŞLIK (ÜÇ SATIRA SIĞMALI)}

```

</details>

## A4 · The dedication sits above the vertical centre of the page

[`66aa5d9`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/66aa5d900718e90f0cfd081ae15f6d2a45bcd4fd) centre the dedication vertically on the page (#9)  
**Rule:** **M** §3.2 (p. 41). **Change** 6 in CHANGES.md.

| | Before | After |
|---|---|---|
| Dedication page, full page width | ![before](img/2026-fixes/A04-1-before.png) | ![after](img/2026-fixes/A04-1-after.png) |

Red line: centre of the page (148.5 mm). Line centre 138.0 → 148.5 mm.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1157,4 +1157,6 @@
       %\thispagestyle{empty} %AKC
-    \th@SayfaUstunden{130mm}
-    {\raggedleft\singlespacing\bfseries\itshape \th@Ithaf\par}
+    % vertically centred on the page (manual, section 3.2)
+    \vspace*{\dimexpr-\topskip\relax}\vspace*{\fill}\nointerlineskip
+    {\parskip\z@\raggedleft\singlespacing\bfseries\itshape \th@Ithaf\par}
+    \vspace*{\fill}
     \newpage \thispagestyle{empty} \ \newpage
```

</details>

## A5 · Contents: a section number from x.10 overprints its title

[`ddc9558`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/ddc95589cd1656de6106004d91581da560a19da2) a wide section number no longer overprints its title in the contents  
**Rule:** no rule stated; audit A5. **Change** 3 in CHANGES.md.

| | Before | After |
|---|---|---|
| Contents | ![before](img/2026-fixes/A05-1-before.png) | ![after](img/2026-fixes/A05-1-after.png) |

Test build with more than nine sections in a chapter.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/thesis.tex
+++ b/thesis.tex
@@ -224,2 +224,11 @@

+% A number wider than its column in the contents (e.g. section "2.10") pushes the title
+% to the right instead of running into it. Numbers that fit are set as before.
+\makeatletter
+\renewcommand{\numberline}[1]{%
+  \setbox\@tempboxa\hbox{\@cftbsnum #1\@cftasnum}%
+  \ifdim\wd\@tempboxa>\@tempdima \box\@tempboxa\hskip 0.25em\relax
+  \else \hb@xt@\@tempdima{\@cftbsnum #1\@cftasnum\hfil}\fi \@cftasnumb}
+\makeatother
+

```

</details>

## A6 · Lists of tables and figures: the label runs into the caption

[`dbd4768`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/dbd476819ae535d6ad7fc1e6889cde9b2ec37eb4) list labels no longer run into the caption  
**Rule:** no rule stated; audit A6. **Change** 2 in CHANGES.md.

| | Before | After |
|---|---|---|
| List of tables, Turkish | ![before](img/2026-fixes/A06-1-before.png) | ![after](img/2026-fixes/A06-1-after.png) |

Test build with 104 tables. Before, "Çizelge 3.99:" touches the caption and "Çizelge 3.100:" overlaps it; English touches at x.100.

<details><summary>Diff (Turkish APA folder)</summary>

```diff
--- a/tez.tex
+++ b/tez.tex
@@ -212,2 +212,11 @@

+% Widen the label column of the two lists when a label with a three-digit number
+% ("Table 3.100: ", "Çizelge 3.100: ") would not fit; otherwise it runs into the caption.
+\newlength{\ituListLabelWidth}
+\AtBeginDocument{%
+  \settowidth{\ituListLabelWidth}{\normalfont\normalsize\cfttabpresnum 0.000\cfttabaftersnum}%
+  \ifdim\cfttabnumwidth<\ituListLabelWidth \setlength{\cfttabnumwidth}{\ituListLabelWidth}\fi
+  \settowidth{\ituListLabelWidth}{\normalfont\normalsize\cftfigpresnum 0.000\cftfigaftersnum}%
+  \ifdim\cftfignumwidth<\ituListLabelWidth \setlength{\cftfignumwidth}{\ituListLabelWidth}\fi}
+

```

</details>

## A7 · Contents: leader dots of level-1 entries are not bold

[`2c9cbb4`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/2c9cbb4482fe29e453fbd68453733db76e041a0e) bold leader dots for level-1 entries in the contents (A7)  
**Rule:** **M** §3.4 (p. 42). **Change** 12 in CHANGES.md.

| | Before | After |
|---|---|---|
| Contents, page 15 | ![before](img/2026-fixes/A07-1-before.png) | ![after](img/2026-fixes/A07-1-after.png) |

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/thesis.tex
+++ b/thesis.tex
@@ -176,3 +176,3 @@
 \renewcommand{\cftpartleader}{\cftdotfill{\cftdotsep}} % for parts
-\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}} % for chapters
+\renewcommand{\cftchapleader}{\bfseries\cftdotfill{\cftdotsep}} % for chapters: bold dots (manual, section 3.4)

```

</details>

## A8 · The contents heading reads "TABLE OF CONTENTS"

[`3cee2c1`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/3cee2c13b97c7233bf0cbd534cfc78e0bd8a0673) contents heading reads "CONTENTS" (A8)  
**Rule:** **M** §1 (p. 13), §3.1 (p. 40): "CONTENTS". **Change** 11 in CHANGES.md.

| | Before | After |
|---|---|---|
| Contents, page 15 | ![before](img/2026-fixes/A08-1-before.png) | ![after](img/2026-fixes/A08-1-after.png) |

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -578,3 +578,3 @@
 \newcommand*{\chapternameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce CHAPTER\else BÖLÜM\fi\normalfont}
-\newcommand*{\contentsnameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce TABLE OF CONTENTS\else
+\newcommand*{\contentsnameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce CONTENTS\else
 İÇİNDEKİLER\fi\normalfont}
@@ -609,3 +609,3 @@
 \def\appendixname{\th@ChapHead{\if@Ingilizce APPENDIX\else EK\fi}}%
-\def\contentsname{\th@ChapHead{\if@Ingilizce TABLE OF CONTENTS\else İÇİNDEKİLER\fi}}%
+\def\contentsname{\th@ChapHead{\if@Ingilizce CONTENTS\else İÇİNDEKİLER\fi}}%
 \def\listfigurename{\th@ChapHead{\if@Ingilizce LIST OF FIGURES\else ŞEKİL LİSTESİ\fi}}%
```

</details>

## A9 · Preface: the author name is not aligned to the right margin

[`16f3294`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/16f329486b4501974db2ff5150f061bcb561e53a) author name under the preface is aligned to the right (A9)  
**Rule:** **M** §3.3 (p. 42). **Change** 13 in CHANGES.md.

| | Before | After |
|---|---|---|
| End of the preface | ![before](img/2026-fixes/A09-1-before.png) | ![after](img/2026-fixes/A09-1-after.png) |

Red line: right margin. Right edge of the name 178.5 → 185.0 mm.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1266,4 +1266,3 @@
     \par
-    \sbox\z@{\th@isimsoyisim}% ad soyad 11,24 cm girintili; sığmazsa sağa dayalı
-    \noindent\ifdim\wd\z@<\dimexpr\textwidth-112.4mm\relax\hspace*{112.4mm}\else\hfill\fi\usebox\z@\par
+    \noindent\hspace*{\fill}\th@isimsoyisim\par % author name aligned to the right (manual, section 3.3)
 }
```

</details>

## A10 · Abbreviations and symbols: the colon follows the term, no colon column

[`ae32c5e`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/ae32c5e520870625ef77d4cb07b85c247d9aed82) abbreviations and symbols get an aligned colon column (A10)  
**Rule:** **M** §3.5 (p. 43). **Change** 14 in CHANGES.md.

| | Before | After |
|---|---|---|
| Abbreviations | ![before](img/2026-fixes/A10-1-before.png) | ![after](img/2026-fixes/A10-1-after.png) |

Colon column 25 mm from the margin, as in the manual's own list.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1373,7 +1373,8 @@
 % Kısaltma ve sembol listesi girdisi: \kisaltma{AIC}{Akaike information criterion}
-% (terim ve iki nokta kalın; açıklamanın devam satırları ilk satırla aynı hizada)
+% Term in bold, then a bold colon in a column 25 mm from the margin, then the definition;
+% continuation lines start at the colon column (manual, section 3.5)
 \newlength{\th@ListeEtiket}\setlength{\th@ListeEtiket}{25mm}
 \newcommand{\kisaltma}[2]{\par\noindent\hangindent\th@ListeEtiket\hangafter\@ne
-  \sbox\z@{\textbf{#1:}\ }\ifdim\wd\z@<\th@ListeEtiket\makebox[\th@ListeEtiket][l]{\textbf{#1:}}\else\usebox\z@\fi
-  #2\par}
+  \sbox\z@{\textbf{#1}\ }\ifdim\wd\z@<\th@ListeEtiket\makebox[\th@ListeEtiket][l]{\textbf{#1}}\else\usebox\z@\fi
+  \textbf{:}\ #2\par}
 \let\sembol\kisaltma
```

</details>

## A11 · "Page" above the lists of tables and figures ends before the margin

[`ae6bef0`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/ae6bef0725d167387d3d983131e9b47f9a65e113) "Page" label in the two lists sits on the page-number column (A11)  
**Rule:** **M** §3.4 (p. 42), by analogy; audit A11. **Change** 15 in CHANGES.md.

| | Before | After |
|---|---|---|
| List of tables, top right | ![before](img/2026-fixes/A11-1-before.png) | ![after](img/2026-fixes/A11-1-after.png) |

Red line: right margin. Right edge of "Page" 183.9 → 185.0 mm.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/thesis.tex
+++ b/thesis.tex
@@ -240,2 +240,7 @@

+% tocloft leaves a space after the title of the two lists (not after the contents title);
+% it moved the "Page" label 1.1 mm to the left of the page-number column.
+\let\ituCftMarkLof\cftmarklof \renewcommand{\cftmarklof}{\unskip\ituCftMarkLof}
+\let\ituCftMarkLot\cftmarklot \renewcommand{\cftmarklot}{\unskip\ituCftMarkLot}
+
 \renewcommand{\cftafterloftitleskip}{12pt} % for list of figures
```

</details>

## A12 · A heading can be the last line of a page

[`3f6b085`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/3f6b085a650d8f8fef08eba2683748274fe08b64) never leave a heading as the last line of a page  
**Rule:** **M** §3.1 (p. 40). **Change** 1 in CHANGES.md.

| | Before | After |
|---|---|---|
| Bottom of page 260 | ![before](img/2026-fixes/A12-1-before.png) | ![after](img/2026-fixes/A12-1-after.png) |
| Top of page 261 | ![before](img/2026-fixes/A12-2-before.png) | ![after](img/2026-fixes/A12-2-after.png) |

Test build: `\section*` placed near the end of a page. Before, the heading is the last line and its text starts on the next page. Stranded headings in the test: 12 of 34 starred, 25 of 144 followed by a sub-heading → 0.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -774,2 +774,5 @@

+% A page break is welcome before a heading, but not directly after another heading:
+% a heading must never be the last line of a page.
+\newcommand{\th@HeadingBreak}{\if@nobreak\nobreak\else\goodbreak\fi}
 \def\section{\@ifstar\unnumberedsection\numberedsection}
@@ -784,6 +787,6 @@
   \removelastskip
-  \vspace{12pt}\goodbreak %ikinci derece başlık üst boşluk
+  \vspace{12pt}\th@HeadingBreak %ikinci derece başlık üst boşluk
   \refstepcounter{section}%
   \addcontentsline{toc}{section}{\protect\numberline{\thesection}#1}%
-  \noindent
+  \nobreak\noindent
   \leavevmode
@@ -799,4 +802,4 @@
   \removelastskip
-  \vspace*{8pt}\goodbreak %ikinci derece başlık alt boşluk
-  \noindent
+  \vspace*{8pt}\th@HeadingBreak %ikinci derece başlık alt boşluk
+  \nobreak\noindent
   \leavevmode
@@ -804,5 +807,6 @@
   \bfseries
-  #2\quad
-  \endgroup\goodbreak
-  \addcontentsline{toc}{section}{#1}}
+  #2\par\nobreak
+  \endgroup
+  \addcontentsline{toc}{section}{#1}\nobreak
+  \@afterheading}

@@ -818,6 +822,6 @@
   \removelastskip
-   \vspace{6pt}\goodbreak %üçüncü derece başlık üst boşluk
+   \vspace{6pt}\th@HeadingBreak %üçüncü derece başlık üst boşluk
   \refstepcounter{subsection}%
   \addcontentsline{toc}{subsection}{\protect\numberline{\thesubsection}#1}%
-  \noindent
+  \nobreak\noindent
   \leavevmode
@@ -833,4 +837,4 @@
   \removelastskip
-  \vspace*{6pt}\goodbreak
-  \noindent
+  \vspace*{6pt}\th@HeadingBreak
+  \nobreak\noindent
   \leavevmode
@@ -838,5 +842,6 @@
   \bfseries
-  #2\quad
-  \endgroup\goodbreak
-  \addcontentsline{toc}{subsection}{#1}}
+  #2\par\nobreak
+  \endgroup
+  \addcontentsline{toc}{subsection}{#1}\nobreak
+  \@afterheading}

@@ -859,6 +864,6 @@
   \removelastskip
-   \vspace{6pt}\goodbreak %dördüncü derece başlık üst boşluk
+   \vspace{6pt}\th@HeadingBreak %dördüncü derece başlık üst boşluk
   \refstepcounter{subsubsection}%
   \addcontentsline{toc}{subsubsection}{\protect\numberline{\thesubsubsection}#1}%
-  \noindent
+  \nobreak\noindent
   \leavevmode
@@ -874,4 +879,4 @@
   \removelastskip
-  \vspace*{6pt}\goodbreak
-  \noindent
+  \vspace*{6pt}\th@HeadingBreak
+  \nobreak\noindent
   \leavevmode
@@ -879,5 +884,6 @@
   \bfseries
-  #2\quad
-  \endgroup\goodbreak
-  \addcontentsline{toc}{subsubsection}{#1}}
+  #2\par\nobreak
+  \endgroup
+  \addcontentsline{toc}{subsubsection}{#1}\nobreak
+  \@afterheading}

@@ -886,4 +892,4 @@
   \removelastskip
-  \vspace{0pt}\goodbreak
-  \noindent
+  \vspace{0pt}\th@HeadingBreak
+  \nobreak\noindent
   \leavevmode
```

</details>

## A13 · Headings: too little space above levels 2 to 4; 12 pt between the lines of a heading

[`9bdfaa8`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/9bdfaa834469ca1859b68dcf7d82fb7499854926) headings in 1.5-line spacing, with the full space above them (A13)  
**Rule:** **M** §3.1 (p. 40). **Change** 21 in CHANGES.md.

| | Before | After |
|---|---|---|
| Level-2 heading, page 31 | ![before](img/2026-fixes/A13-1-before.png) | ![after](img/2026-fixes/A13-1-after.png) |

Text to level-2 heading 35.8 → 44.4 pt (rule 44.7). Line pitch of a two-line heading 12.0 → 20.6 pt (test build).

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -380,4 +380,6 @@
 \newcommand*{\th@HdFnt}{\fontfamily{ptm}\selectfont\bfseries}                       %% Başlıklar Kalın (Bold) olacak
-\newcommand*{\th@ChSz}{\normalsize\fontsize{12}{12}\selectfont}                     %% Chapter Font Boyutu
-\newcommand*{\th@ScSz}{\normalsize\fontsize{12}{12}\selectfont}                     %% Section Font Boyutu
+% Headings are set with 1.5-line spacing (manual, section 3.1): a second heading line is 20.7 pt
+% below the first, and the heading itself is one such line below the text above it.
+\newcommand*{\th@ChSz}{\normalsize\fontsize{12}{12}\selectfont\oneandonehalf}       %% Chapter Font Boyutu
+\newcommand*{\th@ScSz}{\normalsize\fontsize{12}{12}\selectfont\oneandonehalf}       %% Section Font Boyutu

@@ -795,2 +797,8 @@
 \newcommand{\th@HeadingBreak}{\if@nobreak\nobreak\else\goodbreak\fi}
+% The space after a heading is kept when the next heading follows directly: the space after
+% the first and the space before the second add up, as everywhere else in the manual.
+\newcommand{\th@RemoveLastSkip}{\if@nobreak\else\removelastskip\fi}
+% Space above a level-1 heading. Its first line stays where it was when headings had a
+% 12 pt line pitch, level with the titles of the contents and the two lists.
+\newcommand*{\th@ChapterTop}{\vspace*{\dimexpr\ChapterUstenBosluk-1.5\defbaselineskip+12pt\relax}}
 \def\section{\@ifstar\unnumberedsection\numberedsection}
@@ -804,3 +812,3 @@
    \ifhmode\par\fi
-  \removelastskip
+  \th@RemoveLastSkip
   \vspace{12pt}\th@HeadingBreak %ikinci derece başlık üst boşluk
@@ -839,3 +847,3 @@
   \ifhmode\par\fi
-  \removelastskip
+  \th@RemoveLastSkip
    \vspace{6pt}\th@HeadingBreak %üçüncü derece başlık üst boşluk
@@ -881,3 +889,3 @@
   \ifhmode\par\fi
-  \removelastskip
+  \th@RemoveLastSkip
    \vspace{6pt}\th@HeadingBreak %dördüncü derece başlık üst boşluk
@@ -909,3 +917,3 @@
   \ifhmode\par\fi
-  \removelastskip
+  \th@RemoveLastSkip
   \vspace{0pt}\th@HeadingBreak
@@ -1005,3 +1013,3 @@
 \def\@makechapterhead#1{
-    \if@appendix\ifnum\c@chapter>\@ne\else\vspace{24\p@}\fi\else\vspace*{\ChapterUstenBosluk}\fi% ekler ikinci derece başlık gibi
+    \if@appendix\ifnum\c@chapter>\@ne\else\vspace{24\p@}\fi\else\th@ChapterTop\fi% ekler ikinci derece başlık gibi
 %		\addcontentsline{toc}{section}{\protect #1}
@@ -1027,3 +1035,3 @@
 \def\@makechapterheadEK#1{
-    \vspace*{\ChapterUstenBosluk}%
+    \th@ChapterTop
     {\parindent \z@ \parskip \z@ \raggedright
@@ -1041,3 +1049,3 @@
 \def\@makeschapterhead#1{%
-    \vspace*{\ChapterUstenBosluk}%
+    \th@ChapterTop
     {\parindent \z@ \parskip \z@ \raggedright \normalfont
@@ -1294,3 +1302,3 @@
      {\parskip\z@\centering\th@titleFtSz\singlespacing \th@baslikbir\th@SatirVarsa{\th@baslikiki}\th@SatirVarsa{\th@baslikuc}\par}
-     \vspace{44pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt
+     \vspace{36pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt (the heading line itself is 1.5-line spaced)
      {\parskip\z@\centering\th@titleFtSz \abstractname\par}
@@ -1314,3 +1322,3 @@
      {\parskip\z@\centering\th@titleFtSz\singlespacing \th@Titlebir\th@SatirVarsa{\th@Titleiki}\th@SatirVarsa{\th@Titleuc}\par}
-     \vspace{44pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt
+     \vspace{36pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt (the heading line itself is 1.5-line spaced)
      {\parskip\z@\centering\th@titleFtSz \summaryname\par}
```

</details>

## A14 · Space around equations is not controlled

[`b2811e8`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/b2811e8bb13e6772d1ddcaed9cfc316cfc8eca20) 12 pt above and below equations (A14)  
**Rule:** **M** §2.6.3 (p. 23): 12 pt above and below. **Change** 22 in CHANGES.md.

| | Before | After |
|---|---|---|
| Equation (3.1), page 35 | ![before](img/2026-fixes/A14-1-before.png) | ![after](img/2026-fixes/A14-1-after.png) |

Text to equation 53.2 → 32.6 pt, equation to text 36.8 → 32.6 pt (rule 32.7).

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/chapters/ch3.tex
+++ b/chapters/ch3.tex
@@ -7,4 +7,4 @@
 \section{Equations}
+% No blank line before or after an equation (manual, section 2.6.3): the class then leaves 12 pt above and below it.
 Vestibulum vitae aliquam mi. Etiam eget orci non arcu molestie gravida. Maecenas eleifend imperdiet diam, quis vehicu …
-
 \begin{equation}\label{equ:3_1}
@@ -12,3 +12,2 @@
 \end{equation}
-
 Equation~\eqref{equ:3_1} shows that vivamus et consectetur lectus. Phasellus at ante eu nisl blandit consectetur. Cur …
@@ -16,3 +15,2 @@
 Donec sit amet sodales ipsum, quis gravida est. Phasellus eget metus ut tortor mollis tristique ut eu nisi.
-
 \begin{equation}\label{equ:3_2}
@@ -20,3 +18,2 @@
 \end{equation}
-
 Duis varius dolor a tempus faucibus. Sed gravida eros ut ligula dictum pharetra. In sagittis venenatis mauris equatio …
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -98,3 +98,10 @@
 %========================================= EQUATION SETTINGS =========================================
-
+% 12 pt above and below a displayed equation, also after a short text line (manual, section 2.6.3).
+% In the source, leave no blank line before or after an equation: a blank line starts a new
+% paragraph, which adds its own space.
+\newcommand*{\th@DisplaySkips}{\abovedisplayskip 12\p@ \belowdisplayskip 12\p@
+  \abovedisplayshortskip 12\p@ \belowdisplayshortskip 12\p@}
+\@ifundefined{normalsize }% the size command is robust in current LaTeX: patch its inner macro
+  {\g@addto@macro\normalsize{\th@DisplaySkips}}%
+  {\expandafter\g@addto@macro\csname normalsize \endcsname{\th@DisplaySkips}}

```

</details>

## A15 · Space above float captions is short

[`f108a63`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/f108a63448a599b0443b36e17b2c52023d94c7ed) full space above the caption of a float (A15)  
**Rule:** **M** §2.6.1 (p. 21), §2.6.2 (p. 22): 12 pt. **Change** 23 in CHANGES.md.

| | Before | After |
|---|---|---|
| Table 3.1, page 39 | ![before](img/2026-fixes/A15-1-before.png) | ![after](img/2026-fixes/A15-1-after.png) |

Text to caption 26.6 → 31.7 pt (rule 31.8).

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -96,2 +96,8 @@
 \subcaptionsetup[figure]{labelformat=subfigure,labelfont=bf,font=normalsize,labelsep=colon,position=bottom,justification=centering,skip=6pt}
+% Space above the caption of a float (the caption stands on top). The first caption line is then
+% 31.8 pt below the text line above the float: 6 pt after the paragraph, 12 pt before the caption
+% and one single-spaced line (manual, sections 2.6.1 and 2.6.2). The distance between text and
+% float is fixed, so that it does not shrink on a full page.
+\setlength{\intextsep}{14\p@}
+\g@addto@macro\@floatboxreset{\vskip 5.2\p@}

```

</details>

## A16 · 12 pt above and below lists; 24 pt around block quotes

[`230bc13`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/230bc131da0076cdc6af4e0ddf2fdcab0b469e2e) 6 pt around lists, paragraph distance around block quotes (A16)  
**Rule:** **M** §3.7 (p. 45), §3.10.1.2 (p. 53): 6 pt; paragraph distance. **Change** 20 in CHANGES.md.

| | Before | After |
|---|---|---|
| Bulleted list, page 33 | ![before](img/2026-fixes/A16-1-before.png) | ![after](img/2026-fixes/A16-1-after.png) |

Text to list and list to text 32.6 → 26.6 pt (rule 26.7); block quote 44.5 → 32.6 pt.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -113,3 +113,7 @@
 % liste öğeleri arasında ek boşluk yok
-\def\@listI{\leftmargin\leftmargini \parsep\z@ \topsep\z@ \partopsep\z@ \itemsep\z@}
+% 6 pt above and below a list: 0 pt of the items plus 6 pt of the neighbouring paragraph
+% (manual, section 3.7). Paragraphs are 12 pt apart, hence -6 pt; only for lists, so that
+% center and similar environments keep the paragraph distance.
+\def\@listI{\leftmargin\leftmargini \parsep\z@ \partopsep\z@ \itemsep\z@
+  \topsep\ifnum\@listdepth=\@ne -6\p@\else\z@\fi}
 \let\@listi\@listI
@@ -1381,4 +1385,4 @@
     }
-% Blok alıntı: soldan 1,25 cm içeride
-\renewenvironment{quote}{\list{}{\leftmargin 1.25cm\rightmargin\z@\topsep\parskip\partopsep\z@\parsep 12\p@}\item\relax}{\endlist}
+% Blok alıntı: soldan 1,25 cm içeride; same distance to the text as between two paragraphs
+\renewenvironment{quote}{\list{}{\leftmargin 1.25cm\rightmargin\z@\topsep\z@\partopsep\z@\parsep 12\p@}\item\relax}{\endlist}
 % Özgeçmiş: \cvbaslik{ÖĞRENİM GEÇMİŞİ}, \cvogrenim{Lisans}{Mezuniyet yılı, ...}, \cvyayin{kaynak girdisi}
```

</details>

## A17 · Sample: equations cited as "Equation 3.1"; landscape table with extra rules

[`2b681d3`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/2b681d3e69967acf6d8e42083920fcccf94814ac) sample cites equations as "(3.1)" and rules the landscape table by the manual (A17)  
**Rule:** **M** §2.6.3 (pp. 23–24), §2.6.1 (p. 20). **Change** 19 in CHANGES.md.

| | Before | After |
|---|---|---|
| Chapter 3 | ![before](img/2026-fixes/A17-1-before.png) | ![after](img/2026-fixes/A17-1-after.png) |

The landscape table of the sample also loses its `\cline` and its vertical rule.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/chapters/ch3.tex
+++ b/chapters/ch3.tex
@@ -7,3 +7,3 @@
 \section{Equations}
-Vestibulum vitae aliquam mi. Etiam eget orci non arcu molestie gravida. Maecenas eleifend imperdiet diam, quis vehicu …
+Vestibulum vitae aliquam mi. Etiam eget orci non arcu molestie gravida. Maecenas eleifend imperdiet diam, quis vehicu …

@@ -13,3 +13,3 @@

-Equation~\ref{equ:3_1} shows that vivamus et consectetur lectus. Phasellus at ante eu nisl blandit consectetur. Curab …
+Equation~\eqref{equ:3_1} shows that vivamus et consectetur lectus. Phasellus at ante eu nisl blandit consectetur. Cur …

@@ -21,3 +21,3 @@

-Duis varius dolor a tempus faucibus. Sed gravida eros ut ligula dictum pharetra. In sagittis venenatis mauris equatio …
+Duis varius dolor a tempus faucibus. Sed gravida eros ut ligula dictum pharetra. In sagittis venenatis mauris equatio …

@@ -118,4 +118,4 @@
 \hline
-\multirow{2}{*}{Parameter} & \multirow{2}{*}{Column 2} & \multirow{2}{*}{Column 3} & \multicolumn{3}{c|}{Column 4} &  …
-  & & & Sub-column & Sub-column & \multicolumn{1}{r|}{Sub-column} & Sub-column & Sub-column\\
+\multirow{2}{*}{Parameter} & \multirow{2}{*}{Column 2} & \multirow{2}{*}{Column 3} & \multicolumn{3}{c}{Column 4} & \ …
+  & & & Sub-column & Sub-column & Sub-column & Sub-column & Sub-column\\
 \hline
@@ -151,4 +151,4 @@
 \hline
-\multirow{2}{*}{Parameter} & \multirow{2}{*}{Column 2} & \multirow{2}{*}{Column 3} & \multicolumn{3}{c|}{Column 4} &  …
-  & & & Sub-column & Sub-column & \multicolumn{1}{r|}{Sub-column} & Sub-column & Sub-column\\
+\multirow{2}{*}{Parameter} & \multirow{2}{*}{Column 2} & \multirow{2}{*}{Column 3} & \multicolumn{3}{c}{Column 4} & \ …
+  & & & Sub-column & Sub-column & Sub-column & Sub-column & Sub-column\\
 \hline
```

</details>

## A18 · Landscape pages: the page number is placed by hand, at varying distances

[`e79bd7d`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/e79bd7d2da9854f7591dac009954303fffed479b) the class places the page number of landscape pages (A18)  
**Rule:** **M** §2.2 (p. 16), §2.5 (p. 20). **Change** 18 in CHANGES.md.

| | Before | After |
|---|---|---|
| Page 38, right edge of the sheet | ![before](img/2026-fixes/A18-1-before.png) | ![after](img/2026-fixes/A18-1-after.png) |

Distance of the number from the long edge on the three landscape pages: 25.2, 14.2 and 38.5 mm → 13.4 to 13.5 mm, the distance on upright pages. The class now places it.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/chapters/ch3.tex
+++ b/chapters/ch3.tex
@@ -54,4 +54,3 @@

-\begin{landscape}
-\thispagestyle{empty}
+\begin{landscape} % the class places the page number of a landscape page
  \begin{figure}[!ht]
@@ -61,9 +60,3 @@
  % sekil3.eps: 0x0 pixel, 300dpi, 0.00x0.00 cm, bb=14 14 1155 740
-\par
-\vbox to 0pt{%   Zero-height box: the page number does not count toward the float height (avoids "Float too large")
-\begin{center}
-      \vspace{40mm} % You can adjust the position of the page number. (Change 45mm to the value you want.)
-      \hspace{0cm}\pageref{fig:landscape_figure}   %ATTENTION!! The figure label name and the label name used in \pageref must be identical for the …
-      \label{fig:landscape_figure}
-\end{center}\vss}
+ \label{fig:landscape_figure}
 \end{figure}
@@ -116,4 +109,3 @@

-\begin{landscape}
-\thispagestyle{empty}
+\begin{landscape} % the class places the page number of a landscape page

@@ -146,8 +138,2 @@
 \end{tabular}
-\par
-\vbox to 0pt{%   Zero-height box: the page number does not count toward the float height (avoids "Float too large")
-\begin{center}
-      \vspace{40mm}     % You can adjust the position of the page number. (Change 15mm to the value you want.)
-      \hspace{0cm}\pageref{table:landscape_table1}
-\end{center}\vss}
 }
@@ -158,4 +144,3 @@

-\begin{landscape}
-\thispagestyle{empty}
+\begin{landscape} % the class places the page number of a landscape page
 \begin{table*}[!ht]
@@ -179,9 +164,2 @@
 \end{tabular}
-\par
-\vbox to 0pt{%   Zero-height box: the page number does not count toward the float height (avoids "Float too large")
-\begin{center}
-      \vspace{70mm}    % You can adjust the position of the page number. (Change 15mm to the value you want.)
-      \hspace{0cm}\pageref{table:landscape_table1_cont}
-      \label{table:landscape_table1_cont}
-\end{center}\vss}
 }
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -69,2 +69,13 @@
 \usepackage{lscape}
+% Landscape pages: the class sets the page number on the long edge, turned like the page
+% content, centred in the column and as far from the edge as on upright pages
+% (manual, sections 2.2 and 2.5). Nothing has to be placed by hand.
+\newif\ifth@Yatay
+\newcommand*{\th@YatayNo}{\ifth@Yatay
+  \put(\dimexpr\paperwidth-13.4mm\relax,-0.5\paperheight){%
+    \makebox(0,0)[r]{\rotatebox{90}{\normalfont\normalsize\thepage}}}\fi}
+\@ifundefined{AddToHook}{}{% LaTeX before 2020-10: the number stays at the foot of the page
+  \AddToHook{shipout/foreground}{\th@YatayNo}%
+  \g@addto@macro\landscape{\global\th@Yataytrue\pagestyle{empty}}%
+  \g@addto@macro\endlandscape{\global\th@Yatayfalse}}
 \usepackage{url}
```

</details>

## A19 · Option `tekyonlu` (one-sided) is documented but not declared

[`2a2b3bb`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/2a2b3bb13779702a263de986218ef356e6a7ccad) declare the one-sided option and say it is for drafts only (A19)  
**Rule:** **M** §2.1 (p. 15): duplex printing. **Change** 16 in CHANGES.md.

No change in the PDF. Before: log line "Unused global option". After: the option works and warns that the manual requires duplex.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -38,2 +38,6 @@
 \DeclareOption{onluarkali}{ \PassOptionsToClass{twoside}{report} \@Onluarkalitrue}
+% One-sided is what the class produces without onluarkali. The option is declared so that it
+% is not reported as unused; the manual (section 2.1) requires duplex printing.
+\DeclareOption{tekyonlu}{\ClassWarningNoLine{ituthesis}{Option 'tekyonlu' (one-sided): the manual
+  requires duplex printing (section 2.1). Use 'onluarkali' for the submitted thesis}}
 \DeclareOption{ingilizce}{\@Ingilizcetrue}
--- a/thesis.tex
+++ b/thesis.tex
@@ -36,3 +36,3 @@
 % onluarkali: twoside                     			   %
-% tekyonlu: oneside						   %
+% tekyonlu: oneside (drafts only: the manual requires duplex)	   %
 % turkce: turkish						   %
```

</details>

## A20 · A reference entry can be split across two pages

[`ca0f28f`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/ca0f28f20d898da03c82935ea33b6246fac7d9d4) never split a reference entry across two pages  
**Rule:** **M** §3.10.1.3 (p. 55), §3.10.2.3 (p. 57). **Change** 7 in CHANGES.md.

| | Before | After |
|---|---|---|
| Bottom of page 50, Turkish APA sample | ![before](img/2026-fixes/A20-1-before.png) | ![after](img/2026-fixes/A20-1-after.png) |
| Top of page 51 | ![before](img/2026-fixes/A20-2-before.png) | ![after](img/2026-fixes/A20-2-after.png) |

Before, the "Merriam-Webster" entry starts on page 50 and ends on page 51. Split entries in a test of 13 list positions: 5 (APA) and 4 (numeric) → 0.

<details><summary>Diff (Turkish APA folder)</summary>

```diff
--- a/itutez.cls
+++ b/itutez.cls
@@ -1407,2 +1407,3 @@
       \sloppy
+      \interlinepenalty\@M % an entry is never split across two pages
       \clubpenalty4000
@@ -1421,3 +1422,3 @@
   \let\bibname\th@bibname
-  \renewcommand{\bibliographyprenote}{\singlespacing
+  \renewcommand{\bibliographyprenote}{\singlespacing\interlinepenalty\@M % an entry is never split across two pages
     \addcontentsline{toc}{chapter}{\bf{\protect\bibnameToC}}}%
```

</details>

## A21 · APA folders follow APA 6, not APA 7

[`35b90f4`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/35b90f4cf9dd48fef37fc77c75b89237bb57c9b4) APA 7 citations and author lists in the APA folders (A21)  
**Rule:** **M** §3.10 (pp. 49–55). **Change** 27 in CHANGES.md.

| | Before | After |
|---|---|---|
| Test citations: narrative; parenthetical | ![before](img/2026-fixes/A21-1-before.png) | ![after](img/2026-fixes/A21-1-after.png) |

Also: up to 20 authors in the list (before: six, dots, the last), no place of publication, theses as "[Doctoral dissertation, University]". Fixed in part: the open APA 7 points are in the audit.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1492,2 +1492,13 @@
   \urlstyle{APACsame}\g@addto@macro\UrlBreaks{\th@UrlHarfleri}%
+  % APA 7 (manual, section 3.10; the apacite package follows APA 6): "et al." from the first
+  % citation of a work with three or more authors; "&" also in a citation in the running text;
+  % no place of publication; a thesis as "Title [Doctoral dissertation, University]"
+  \@ifpackageloaded{natbib}{\NAT@longnamesfalse}{}%
+  \if@Ingilizce\renewcommand{\BBAB}{\&}\fi
+  \DeclareRobustCommand{\APACaddressPublisher}[2]{\ifx\@empty##2\@empty{##1}\else{##2}\fi}%
+  \let\APACaddressInstitution\APACaddressPublisher
+  \DeclareRobustCommand{\APACaddressSchool}[2]{\ifx\@empty##2\@empty{##1}\else{##2}\fi}%
+  \DeclareRobustCommand{\APACtypeAddressSchool}[3]{%
+    \ifx\@empty##1\@empty\ifx\@empty##3\@empty\else[{##3}]\fi
+    \else[{##1}\ifx\@empty##3\@empty\else, {##3}\fi]\fi}%
   \if@Ingilizce\else
--- a/thesis.tex
+++ b/thesis.tex
@@ -287,3 +287,4 @@
 %\bibliographystyle{itubib}
-\bibliographystyle{apacite}
+% ituapa7.bst is apacite.bst with the APA 7 rule for long author lists (up to 20 authors in the list).
+\bibliographystyle{ituapa7}
 %---------------------------------------------------------------------------%
```

Not shown: `ituapa7.bst` (new file, 5101 lines).

`ituapa7.bst` is a copy of `apacite.bst` with these changes and a header that names them:

```diff
--- apacite.bst (v6.03, as installed)
+++ b/ituapa7.bst
@@ -52,2 +70,2 @@
-  "apacite.bst"
-  " [2013/07/21 v6.03 APA bibliography style]"
+  "ituapa7.bst"
+  " [2026/12/20 ITU thesis template: apacite.bst v6.03 with the APA 7 author limit]"
@@ -2930,2 +2948,2 @@
-  numnames  #7  >
-    { #7        'format.num.names := }
+  numnames  #20  >    % APA 7 (ITU thesis template); apacite.bst: #7
+    { #20       'format.num.names := }
```

</details>

## A22 · Numeric folders: reference entries are not in APA 7 form

[`af17277`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/af17277bc8f649a09c767c1a5122210127e2c20c) numeric folders list the references in APA 7 form (A22)  
**Rule:** **M** §3.10.2.3 (p. 57). **Change** 29 in CHANGES.md.

| | Before | After |
|---|---|---|
| Reference list, test bibliography | ![before](img/2026-fixes/A22-1-before.png) | ![after](img/2026-fixes/A22-1-after.png) |

Entry 1 is the manual's own example. Entries are numbered in the order of first citation, as before.

<details><summary>Diff (English numeric folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1476,2 +1476,3 @@
       \endlist}
+\let\th@NumBib\thebibliography \let\th@endNumBib\endthebibliography

@@ -1495,3 +1496,9 @@
   % no place of publication; a thesis as "Title [Doctoral dissertation, University]"
-  \@ifpackageloaded{natbib}{\NAT@longnamesfalse}{}%
+  \@ifpackageloaded{natbib}{\NAT@longnamesfalse}{% numeric system (apacite loaded with "nocitation"):
+    % apacite writes the entries in APA 7 form; the list and its numbers are those of this class
+    \let\thebibliography\th@NumBib \let\endthebibliography\th@endNumBib
+    \renewcommand{\@biblabel}[1]{##1}%
+    \def\@lbibitem[##1]##2{\@bibitem{##2}}%
+    % no letter after the year ("2005a"): a source is identified by its number
+    \DeclareRobustCommand{\BCnt}[1]{}\DeclareRobustCommand{\BCntIP}[1]{}\DeclareRobustCommand{\BCntND}[1]{}}%
   \if@Ingilizce\renewcommand{\BBAB}{\&}\fi
--- a/thesis.tex
+++ b/thesis.tex
@@ -170,2 +170,3 @@
 \usepackage{tocloft}
+\usepackage[nocitation,notocbib]{apacite} % reference entries in APA 7 form; citations stay numeric (\cite{key} --> [1])
 % Include the ToC customization
@@ -283,3 +284,6 @@
 %but these two styles should not be used together (i.e. only one should be selected and used).
-\bibliographystyle{itubib}
+%\bibliographystyle{itubib}
+% ituapa7num.bst is apacite.bst with the APA 7 rule for long author lists (up to 20 authors in the list)
+% and the entries in the order of their first citation.
+\bibliographystyle{ituapa7num}
 %---------------------------------------------------------------------------%
```

Not shown: `ituapa7num.bst` (new file, 5103 lines), `thesis.bib` (575 changed lines).

`ituapa7num.bst` is a copy of `apacite.bst` with these changes and a header that names them:

```diff
--- apacite.bst (v6.03, as installed)
+++ b/ituapa7num.bst
@@ -52,2 +72,2 @@
-  "apacite.bst"
-  " [2013/07/21 v6.03 APA bibliography style]"
+  "ituapa7num.bst"
+  " [2026/12/20 ITU thesis template: apacite.bst v6.03 with the APA 7 author limit, citation order]"
@@ -147 +167 @@
-FUNCTION {unsorted} { #0 }
+FUNCTION {unsorted} { #1 }    % ITU thesis template (numeric system); apacite.bst: #0
@@ -2930,2 +2950,2 @@
-  numnames  #7  >
-    { #7        'format.num.names := }
+  numnames  #20  >    % APA 7 (ITU thesis template); apacite.bst: #7
+    { #20       'format.num.names := }
```

</details>

## A23 · Numeric citations of non-consecutive sources print "[1,3]"

[`7b7024e`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/7b7024e82b15ca12a9b06aa3db3563816348ef02) print non-consecutive numeric citations as "[1], [3]"  
**Rule:** **M** §3.10.2.1 (p. 56). **Change** 8 in CHANGES.md.

| | Before | After |
|---|---|---|
| Test line in the numeric sample | ![before](img/2026-fixes/A23-1-before.png) | ![after](img/2026-fixes/A23-1-after.png) |

<details><summary>Diff (English numeric folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -696,3 +696,2 @@

-\renewcommand\citepunct{,} %AKC:
 \newcommand{\specialcite}[1]{\@nameuse{b@#1}} %AKC
```

</details>

## A24 · Numeric list: numbers right-aligned, text 11.0 mm in

[`5f5b567`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/5f5b5673e7a55eaceec560a303500bd1aec8c80c) numeric list with the number at the margin and the text 12.5 mm in (A24)  
**Rule:** **M** §3.10.2.3 (p. 57): 12.5 mm. **Change** 28 in CHANGES.md.

| | Before | After |
|---|---|---|
| Reference list, numeric sample | ![before](img/2026-fixes/A24-1-before.png) | ![after](img/2026-fixes/A24-1-after.png) |

Red lines: margin and margin + 12.5 mm. "[9]" at 42.1 → 40.0 mm, text at 51.0 → 52.5 mm.

<details><summary>Diff (English numeric folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1458,5 +1458,5 @@
      \list{\@biblabel{[\@arabic\c@enumiv]}}%
-           {\settowidth\labelwidth{\@biblabel{[#1]}}%
-            \leftmargin\labelwidth
-            \advance\leftmargin\labelsep
+           {% number left-aligned at the margin, text one tab (12.5 mm) in (manual, section 3.10.2.3)
+            \leftmargin 12.5mm \labelwidth\leftmargin \labelsep\z@ \itemindent\z@
+            \def\makelabel##1{##1\hfil}%
             \itemsep 12\p@ \parsep\z@ % kaynaklar arasında 12 pt (önce ve sonra 6 pt)
```

</details>

## A25 · Sample `literal` entries cite and sort wrongly

[`f390ed9`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/f390ed9db14d7f91d35a4fc2c6f5ecf58e459de9) sample entries cite and sort correctly; notes name APA 7 only (A25)  
**Rule:** **M** §3.10 (p. 49), §3.10.1.3 (p. 55). **Change** 30 in CHANGES.md.

| | Before | After |
|---|---|---|
| Start of the reference list | ![before](img/2026-fixes/A25-1-before.png) | ![after](img/2026-fixes/A25-1-after.png) |

Before, "Regulation 3456b …" is listed first; after, under R. Citations in a test build: "(Alfredson, T., 2008)" → "(Alfredson, 2008)", "(3458, 1938)" → the name of the law.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/thesis.tex
+++ b/thesis.tex
@@ -284,4 +284,3 @@

-%In this template, the references are prepared according to APA7 style. ITU Graduate School accepts references prepar …
-%but these two styles should not be used together (i.e. only one should be selected and used).
+% In this template, the references are prepared according to APA 7, as the manual requires (section 3.10).
 %\bibliographystyle{itubib}
--- a/thesisApa.bib
+++ b/thesisApa.bib
@@ -2,2 +2,6 @@
 % Entries that BibTeX types cannot express (films, laws, apps, songs, ...) use the literal entry type.
+% In a literal entry, text is printed as it is, key is the author part of a citation (surname only),
+% and author gives the place in the list.
+% Names: write letters outside ASCII in author and editor fields as LaTeX commands ({\c S}, {\"O}, {\i});
+% BibTeX cannot abbreviate or order names typed in UTF-8. Protect capitals in titles with braces ({Turkey}).

@@ -5,5 +9,5 @@
 @literal{regulation1938,
-  author = {{3458 Sayılı Mühendislik ve Mimarlık Hakkında Kanun}},
+  author = {{Regulation 3456b on Engineering and Architecture}},
   year = {1938},
-  key = {3458},
+  key = {{Regulation 3456b on Engineering and Architecture}},
   text = {Regulation 3456b on Engineering and Architecture. (1938). \url{https://www.reallaws.gov.tr/enginarche/1.2.3 …
@@ -14,3 +18,3 @@
   year = {2008},
-  key = {Alfredson, T.},
+  key = {Alfredson},
   text = {Alfredson, T. (Director). (2008). \textit{Låt den rätte komma in} [Let the right one in] [Movie]. EFTI; Sve …
@@ -46,3 +50,3 @@
   year = {2019},
-  key = {Cacioppo, S.},
+  key = {Cacioppo},
   text = {Cacioppo, S. (2019, April 25--28). \textit{Evolutionary theory of social connections: Past, present, and fu …
@@ -104,3 +108,3 @@
   year = {2019},
-  key = {Ghatak, S.},
+  key = {Ghatak},
   text = {Ghatak, S. (2019). \textit{Immunization testing system} (U.S. Patent No. 10,788,482). U.S. Patent and Trade …
@@ -111,3 +115,3 @@
   year = {2020},
-  key = {Goldwater, M.},
+  key = {Goldwater},
   text = {Goldwater, M. (2020, January 23). \textit{Dr Micah Goldwater discusses pseudoscience} [Personal communicati …
@@ -139,3 +143,3 @@
   year = {2014},
-  key = {Harris, L.},
+  key = {Harris},
   text = {Harris, L. (2014). \textit{Instructional leadership perceptions and practices of elementary school leaders} …
@@ -153,3 +157,4 @@
   year = {2001},
-  key = {Haydn, F. J.},
+  key = {Haydn},
+  originalyear = {1798},
   text = {Haydn, F. J. (2001). \textit{The creation} [Musical score]. Dover Publications. (Original work published 17 …
@@ -168,3 +173,3 @@
   year = {2007},
-  key = {{Information theory}},
+  key = {{\APACciteatitle{Information theory}}},
   text = {Information theory. (2007). In \textit{The new encyclopaedia Britannica} (Vol. 21, pp. 631--637). Encyclopa …
@@ -174,2 +179,3 @@
   author = {Jackson, L. M.},
+  key = {L. M. Jackson},
   year = {2019},
@@ -184,3 +190,3 @@
   year = {2001},
-  key = {Jackson, P.},
+  key = {P. Jackson},
   text = {Jackson, P. (Director). (2001). \textit{The lord of the rings: The fellowship of the ring} [Movie; extended …
@@ -191,3 +197,3 @@
   year = {2016},
-  key = {Jones, J.},
+  key = {Jones},
   text = {Jones, J. (2016, March 23). \textit{Guided reading: Making the most of it} [PowerPoint slideshow]. SlideSha …
@@ -205,3 +211,3 @@
   year = {1979},
-  key = {Marx, K.},
+  key = {Marx},
   text = {Marx, K. (1979). The eighteenth brumaire of Louis Bonaparte. In K. Marx \& F. Engels, \textit{Collected wor …
@@ -218,3 +224,3 @@
   author = {{Merriam-Webster}},
-  key = {Merriam-Webster zz},
+  key = {{Merriam-Webster}},
   text = {Merriam-Webster. (n.d.). Semantics. In \textit{Merriam-Webster.com dictionary}. Retrieved January 4, 2020,  …
@@ -232,3 +238,3 @@
   year = {2019},
-  key = {Miranda, C.},
+  key = {Miranda},
   text = {Miranda, C. (2019). \textit{Exploring the lived experiences of foster youth who obtained graduate level deg …
@@ -272,3 +278,3 @@
   year = {2008},
-  key = {Schoonjans, F.},
+  key = {Schoonjans},
   text = {Schoonjans, F. (2008). \textit{MedCalc statistical software} (Version 9.5.2.0) [Computer software]. 3d2f.Co …
@@ -317,3 +323,3 @@
   year = {2020},
-  key = {Svendsen, S. and Løber, L.},
+  key = {Svendsen \BBA{} L{\o}ber},
   text = {Svendsen, S., \& Løber, L. (2020). \textit{The big picture/Academic writing: The one-hour guide} (3rd digit …
@@ -324,3 +330,3 @@
   year = {2020},
-  key = {{Television}},
+  key = {{\APACciteatitle{Television}}},
   text = {Television. (2020, March 11). In \textit{Wikipedia}. \url{https://en.wikipedia.org/wiki/Television}}
@@ -331,3 +337,3 @@
   year = {2020},
-  key = {Turner, N.},
+  key = {Turner},
   text = {Turner, N. (2020). Skins [Song]. On \textit{Leather gang} [Album]. Rip Media Group.}
@@ -344,3 +350,3 @@
   year = {2021},
-  key = {Verrette, T.},
+  key = {Verrette},
   text = {Verrette, T. (Director). (2021). \textit{Zero gravity} [Movie]. Skylight Cinema; 20th Digital Studio.}
@@ -360,3 +366,3 @@
   year = {2020},
-  key = {Wheeler, G.},
+  key = {Wheeler},
   text = {Wheeler, G. (2020). Bounded rationality. In E. N. Zalta (Ed.), \textit{Stanford encyclopedia of philosophy} …
@@ -367,3 +373,3 @@
   year = {2019},
-  key = {Wiskunde, B. and others},
+  key = {Wiskunde \BOthers{.}},
   text = {Wiskunde, B., Arslan, M., Fischer, P., Nowak, L., Van den Berg, O., Coetzee, L., Juárez, U., Riyaziyyat, E. …
```

</details>

## A26 · Appendix text is set in 1.5-line spacing

[`3306e09`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/3306e099a4332813363622eb50e2f1f46372b4a5) appendix text in single spacing (A26)  
**Rule:** **M** §3.11 (p. 57): single spacing. **Change** 24 in CHANGES.md.

| | Before | After |
|---|---|---|
| Appendix B, page 55 | ![before](img/2026-fixes/A26-1-before.png) | ![after](img/2026-fixes/A26-1-after.png) |

Line pitch 20.6 → 13.7 pt.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1435,2 +1435,3 @@
     \global \@appendixtrue
+    \singlespacing % appendix text: single line spacing, 6 pt before and after a paragraph (manual, section 3.11)
     }
```

</details>

## A27 · Appendix equation numbers are fixed to "A", with a stray space

[`8d0fba7`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/8d0fba7757fe554091603a25d0838038e36d1b1d) appendix equations numbered with the letter of their appendix (A27)  
**Rule:** **M** §2.6.3 (p. 23). **Change** 25 in CHANGES.md.

| | Before | After |
|---|---|---|
| Test equation in Appendix B | ![before](img/2026-fixes/A27-1-before.png) | ![after](img/2026-fixes/A27-1-after.png) |

§3.11 of the manual shows "(A 1.1)" instead; that form is not implemented (audit, I3).

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/ituthesis.cls
+++ b/ituthesis.cls
@@ -1428,3 +1428,3 @@
     \setcounter{section}{0}%
-	 \renewcommand{\theequation}{{ A.\arabic{equation}}}
+	 \renewcommand{\theequation}{\thechapter.\arabic{equation}}% letter of the appendix, period, number (manual, section 2.6.3)
 	 \setcounter{equation}{0}
```

</details>

## A28 · CV sample ships commented photo, birth and e-mail lines and a photo file

[`dc65131`](https://github.com/ondes/Template-Latex-ITU-Thesis/commit/dc65131a85087324b98b232ae9030212a4762426) CV sample no longer carries photo, birth and e-mail lines (A28)  
**Rule:** **M** §3.12 (p. 59). **Change** 17 in CHANGES.md.

No change in the PDF: the lines were commented out. `fig/photo.png` is removed from the four folders.

<details><summary>Diff (English APA folder)</summary>

```diff
--- a/backmatter/ozgecmis.tex
+++ b/backmatter/ozgecmis.tex
@@ -1,11 +1,2 @@
-
-%\newsavebox{\mysquare}
-%\savebox{\mysquare}{\textcolor{black}{\rule[2.3pt]{3.4pt}{3.4pt}}}
-%\setlength{\TPHorizModule}{10pt}
-%\setlength{\TPVertModule}{10pt}
-%\begin{textblock}{1}(40,10)
-% \begin{figure}[p]
-% \includegraphics[scale=0.3,keepaspectratio=true]{./fig/photo}
-%\end{figure}
-%\end{textblock}
+% No photograph, date or place of birth, address, e-mail or social media account in the CV (manual, section 3.12).

@@ -13,7 +4,2 @@

-%\vspace{-3mm}
-%\textbf{Place and Date of Birth:} \\
-%\vspace{-3mm}
-%\textbf{E-Mail:} \\
-
 \cvbaslik{EDUCATIONAL BACKGROUND}
```

Not shown: `fig/photo.png` (binary).

</details>

## Not shown

Commits that change no template behaviour: sample PDFs (`5836e43`, `b9651c1`, `e3f6988`), `CHANGES.md` (`0f1420a`, `cd5b88d`, `27dc646`, `d6a8c17`, `99b31d3`, `8287343`), the notice in the folder's README (`ab5dc60`), the usage guide (`2e62cd6`, change 31).
