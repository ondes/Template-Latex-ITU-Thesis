# Open issues review

- **Date:** 2026-12-20
- **Baseline:** `main` @ [`ab19fbb`][base], after PRs [#23][pr23], [#24][pr24], [#25][pr25]
- **Scope:** the 18 issues open at the baseline
- **Updated:** 2026-12-20. The ten issues marked for closing are closed; the Action column links to each closing comment. #8 and #14 are fixed on branch `bar/itu_lee_updates_2026march` (pull request [#26](https://github.com/ondes/Template-Latex-ITU-Thesis/pull/26), closed on merge); before and after: [older-templates report](https://github.com/ondes/Template-Latex-ITU-Thesis/blob/evidence-2026-12-20/maintenance/2026-12-20_older-templates-fixes-before-after.md) (on tag `evidence-2026-12-20`).
- **Related:** [LEE 2026 update plan](2026-12-20_lee-2026-update-plan.md) (groups G1–G8 referenced below)

## Result

| Action | Issues |
|---|---|
| Closed on 2026-12-20 (10) | #4, #6, #7, #10, #12, #13, #16, #17, #19, #22 |
| Open: fixed on the branch, close when it is merged (2) | #8, #14 |
| Open: fixed or covered in `Template-Thesis-2026` only; the two older thesis templates keep the old behaviour. Maintainers decide (3) | #9, #11, #18 |
| Open: keep as enhancements (3) | #1, #2, #3 |

## Per issue

"M" is the March 2026 ITU manual; section and PDF page are given.

| Issue | Topic | Status on `main` | Evidence | Action |
|---|---|---|---|---|
| [#1][i1] | Faculty names for undergraduate | Valid | 2 faculty options in [Template-Thesis][tt-fac] and the Interim Report, 3 in [V2][v2-fac] | Keep. Needs decision D4 |
| [#2][i2] | Automatic symbols list | Valid | Hand-written tables: [abbreviations.tex][tt-abbr], [symbols.tex][tt-sym] | Keep. G6 brings list macros |
| [#3][i3] | Automatic upper case for chapters | Valid | A lowercase `\chapter` title prints as typed (test build) | Keep |
| [#4][i4] | Turkish letters | Fixed | T1 and UTF-8 loaded in every class; all five templates build in Turkish | [Closed][c4] |
| [#6][i6] | FBE cover centring | Obsolete | `\hspace*{190pt}` no longer exists; the name is one centred line | [Closed][c6]. Cover is redesigned in G1 |
| [#7][i7] | hyperref `hidelinks` | Fixed | Set in all five, e.g. [defs.tex L38][tt-hyper] | [Closed][c7] |
| [#8][i8] | Numbers above 99 in lists | Valid in Turkish | English is fine past 100. Turkish table list: colon collides from the 10th table of a chapter in Template-Thesis ([5.5em][tt-ltab]), from the 100th in V2 ([6em][v2-ltab]) | Fixed in all templates: `626b083`, `dbd4768`. Close when merged |
| [#9][i9] | Dedication position | Valid under M | M §3.2 (p. 41): vertically centred, right-aligned. Ours sits in the upper third ([code][tt-ded]) | Fixed in `Template-Thesis-2026`: `66aa5d9` (line centre 148.5 mm; upstream 138.0 mm). Not changed in the two older templates. Remove the `invalid` label |
| [#10][i10] | ToC page numbers 12 pt | Fixed | [81882df][c818], [7234be5][c723]; measured 12 pt in thesis, V2 and Proposal PDFs | [Closed][c10] |
| [#11][i11] | Turkish approval page | Mostly fixed | Layout matches English; colons of the two date lines are misaligned ([L1391–1392][tt-dates]) | Superseded by the new approval page in G1 |
| [#12][i12] | More guidelines | Too vague | README now has a quick start | [Closed][c12] as not planned |
| [#13][i13] | Author-year `.bst` | Fixed | V2 ships [`itubib_name.bst`][v2-bst] | [Closed][c13]. APA 7 is handled in G5 |
| [#14][i14] | Headings left at page bottom | Valid bug | `\goodbreak` right after the heading text ([L808 ff.][tt-good]). Stranded: 13 of 34 in Template-Thesis, 18 of 34 in Progress Report, 0 of 34 in V2. Proposal and Interim Report share the code (not test-built) | Fixed in all templates: `ec25eb7`, `3f6b085`; 0 stranded after. Close when merged. M §3.1 (p. 40) forbids it |
| [#16][i16] | Project status | Answered in 2021 | — | [Closed][c16] |
| [#17][i17] | Subfigures in list of figures | Fixed | No overlap in test builds of Template-Thesis and V2 | [Closed][c17] |
| [#18][i18] | Bold equation numbers | Valid under M | M §2.6.3 (p. 23): regular font style. Bold in the four older templates ([defs.tex L79][tt-tag]), regular in V2 | Fix in G3 |
| [#19][i19] | Turkish inner cover, second line | Obsolete | Institute name fits on one line | [Closed][c19]. Cover is redesigned in G1 |
| [#22][i22] | Has anyone submitted a PhD with this? | Question | — | [Closed][c22] with a pointer to the 2026 manual |

## How the tests were run

Test snippets were appended to chapter files of a scratch copy, then built with `latexmk -pdf` (English and Turkish).

- **Headings:** 34 pages, each pushing a `\section` and a `\subsection` 1.5 mm further down the page; a heading counts as stranded when it is the last text line of a page.
- **Lists:** 104 figures and 104 tables with two-line captions in one chapter.
- **Case:** one `\chapter` and one `\section` with lowercase titles.

<details><summary>Heading snippet</summary>

```latex
\clearpage
\newcount\tk \tk=0
\loop
  \clearpage
  \vspace*{\dimexpr 196mm + 1.5mm*\tk\relax}
  Filler line before the heading.\par
  \section{ZZSEC\the\tk\ heading}
  (three-line paragraph)\par
  \subsection{ZZSUB\the\tk\ heading}
  (three-line paragraph)\par
  \advance\tk by 1
\ifnum\tk<34 \repeat
```

</details>

Scripts and snippets are kept locally in `.tmp/` (not committed).

[base]: https://github.com/ondes/Template-Latex-ITU-Thesis/tree/ab19fbb
[pr23]: https://github.com/ondes/Template-Latex-ITU-Thesis/pull/23
[pr24]: https://github.com/ondes/Template-Latex-ITU-Thesis/pull/24
[pr25]: https://github.com/ondes/Template-Latex-ITU-Thesis/pull/25
[i1]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/1
[i2]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/2
[i3]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/3
[i4]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/4
[i6]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/6
[i7]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/7
[i8]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/8
[i9]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/9
[i10]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/10
[i11]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/11
[i12]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/12
[i13]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/13
[i14]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/14
[i16]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/16
[i17]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/17
[i18]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/18
[i19]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/19
[i22]: https://github.com/ondes/Template-Latex-ITU-Thesis/issues/22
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
[c818]: https://github.com/ondes/Template-Latex-ITU-Thesis/commit/81882df
[c723]: https://github.com/ondes/Template-Latex-ITU-Thesis/commit/7234be5
[tt-fac]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L58-L59
[v2-fac]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L69-L71
[tt-abbr]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/abbreviations.tex
[tt-sym]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/symbols.tex
[tt-hyper]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/defs.tex#L38
[tt-ltab]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L717
[v2-ltab]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itutez.cls#L744
[tt-ded]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L1401
[tt-dates]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L1391-L1392
[v2-bst]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis-V2/itubib_name.bst
[tt-good]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/thesis_itu.cls#L808
[tt-tag]: https://github.com/ondes/Template-Latex-ITU-Thesis/blob/ab19fbb/Template-Thesis/defs.tex#L79
