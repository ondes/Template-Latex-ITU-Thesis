# Template-Thesis-V2

**Pre-2026 rules.** This template predates the *ITU Thesis and Dissertation Writing Manual* of March 2026 and does not follow it: the covers, the approval page, the declaration of academic integrity page, figure captions and equation numbers differ. For a thesis under the 2026 rules use [`Template-Thesis-2026`](../Template-Thesis-2026). The differences are listed in the [2026 update plan](../maintenance/2026-12-20_lee-2026-update-plan.md).

- **Main file:** `tez.tex`, class `itutez.cls`.
- **File names are Turkish:** `ch1.tex` to `ch6.tex` (chapters), `onsoz.tex` (foreword), `ozet.tex` and `summary.tex` (abstracts), `kisaltmalar.tex` (abbreviations), `semboller.tex` (symbols), `ekler.tex` (appendices), `ozgecmis.tex` (CV).
- **Samples:** [tez.pdf](tez.pdf) (English), [tez_tr.pdf](tez_tr.pdf) (Turkish).
- **Options:** `ingilizce` or `turkce`; `onluarkali` (two-sided) or `tekyonlu` (one-sided); `yukseklisans`, `doktora` or `lisans`; `numarali` (numbered) or `yazaryil` (author-year) citations; `bez` (hardcover) or `dijital` (soft copy, unofficial); the institute, for example `lisansustu`. The comments at the top of `tez.tex` list all of them.
- **Build:** `pdflatex`, then `bibtex`, then `pdflatex` twice.

## Version 2 of the thesis template has introduced new capabilities and improvements.

1. Natbib citation. (\citet, \citep, \cite)
2. Authoryear and numbered citation (itubib_name.bst and itubib_num.bst)
3. DOI in references.
4. Cleanup of redundant packages and definitions.
5. Improvements, fixes and cleanup in itutez class file.
6. Try and see!
