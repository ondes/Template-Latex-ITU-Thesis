# Template-Thesis

**Pre-2026 rules.** This is the original ITU thesis template. It predates the *ITU Thesis and Dissertation Writing Manual* of March 2026 and does not follow it: the covers, the approval page, the declaration of academic integrity page, figure captions and equation numbers differ. For a thesis under the 2026 rules use [`Template-Thesis-2026`](../Template-Thesis-2026). The differences are listed in the [2026 update plan](../maintenance/2026-12-20_lee-2026-update-plan.md).

- **Main file:** `thesis.tex`, class `thesis_itu.cls`.
- **File names are English:** `chapter_01.tex` to `chapter_06.tex`, `foreword.tex`, `summary.tex` and `summary_TR.tex` (abstracts), `abbreviations.tex`, `symbols.tex`, `appendices.tex`, `resume.tex` (CV).
- **Samples:** [thesis.pdf](thesis.pdf) (English), [thesis_tr.pdf](thesis_tr.pdf) (Turkish).
- **Options:** `ingilizce` or `turkce`; `onluarkali` (two-sided) or `tekyonlu` (one-sided); `yukseklisans`, `doktora` or `lisans`; `bez` (hardcover) or `karton` (paperback); the institute, for example `fenbilimleri`. The comments at the top of `thesis.tex` list all of them.
- **Build:** `pdflatex`, then `bibtex`, then `pdflatex` twice.
- **Compared with [`Template-Thesis-V2`](../Template-Thesis-V2):** V2 adds natbib citations, author-year or numbered citation styles and DOIs in references.
