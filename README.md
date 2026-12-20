# Istanbul Technical University - LaTeX Thesis Template (İstanbul Teknik Üniversitesi (İTÜ) - LaTeX Tez Şablonu)

This repo is unofficial! However,...

This repo contains an updated version of the ITU LaTeX Thesis Template from the [ITU Graduate School Website](https://lee.itu.edu.tr/belgeler).

Volunteer contributors maintain this repository.

Contributions are welcome!

Unofficial status: this is a community project, not an ITU publication. Always check the current rules and documents on the [ITU Graduate School website](https://lee.itu.edu.tr/belgeler) before you submit.

## Which folder to use

| You are writing | Folder | Status | Main file | Sample PDFs |
|---|---|---|---|---|
| Master's thesis or doctoral dissertation | [`Template-Thesis-2026`](Template-Thesis-2026) | **2026 rules.** Official template v2.0.0 plus fixes. English or Turkish, APA or numbered citations | `thesis.tex` (English), `tez.tex` (Turkish) | [EN APA](Template-Thesis-2026/samples/en-apa.pdf) · [EN numeric](Template-Thesis-2026/samples/en-numeric.pdf) · [TR APA](Template-Thesis-2026/samples/tr-apa.pdf) · [TR numeric](Template-Thesis-2026/samples/tr-numeric.pdf) |
| The same, in the pre-2026 format | [`Template-Thesis-V2`](Template-Thesis-V2) | **Pre-2026 rules.** natbib, author-year or numbered citations, DOIs in references | `tez.tex` | [EN](Template-Thesis-V2/tez.pdf) · [TR](Template-Thesis-V2/tez_tr.pdf) |
| | [`Template-Thesis`](Template-Thesis) | **Pre-2026 rules.** Original ITU template | `thesis.tex` | [EN](Template-Thesis/thesis.pdf) · [TR](Template-Thesis/thesis_tr.pdf) |
| Thesis proposal | [`Template-Thesis-Proposal`](Template-Thesis-Proposal) | Checked against the current LEE form | `thesisprop.tex` | [EN](Template-Thesis-Proposal/thesisprop.pdf) · [TR](Template-Thesis-Proposal/thesisprop_tr.pdf) |
| Thesis progress report | [`Template-Thesis-ProgressReport`](Template-Thesis-ProgressReport) | Checked against the current LEE form | `thesisprog.tex` | [EN](Template-Thesis-ProgressReport/thesisprog.pdf) · [TR](Template-Thesis-ProgressReport/thesisprog_tr.pdf) |
| Graduation project interim report | [`Template-GraduationProject-InterimReport`](Template-GraduationProject-InterimReport) | | `interimreport.tex` | [EN](Template-GraduationProject-InterimReport/interimreport.pdf) · [TR](Template-GraduationProject-InterimReport/interimreport_tr.pdf) |

The Graduate School publishes the current documents at <https://lee.itu.edu.tr/belgeler>:

- *ITU Thesis and Dissertation Writing Manual*, March 2026 (valid after Senate meeting 908 of 26 March 2026).
- The official LaTeX thesis template, version 2.0.0 (October 2026).

**`Template-Thesis-2026`** is that template with the fixes listed in its [CHANGES.md](Template-Thesis-2026/CHANGES.md). Where it still differs from the manual is listed in the [audit](maintenance/2026-12-20_manual-vs-official-template-audit.md).

**`Template-Thesis` and `Template-Thesis-V2`** predate these rules and do not follow them. The differences include the covers, the approval page, the new declaration of academic integrity page, figure captions (now above the figure) and equation numbers (now regular, not bold).

Each thesis folder has its own guide: [Template-Thesis-2026](Template-Thesis-2026/README.md), [Template-Thesis-V2](Template-Thesis-V2/README.md), [Template-Thesis](Template-Thesis/README.md). Maintainers' reports, plans and checks are in [maintenance](maintenance/README.md); the work on the 2026 rules is tracked in the [2026 update plan](maintenance/2026-12-20_lee-2026-update-plan.md).

## Quick start

1. Pick a folder from the table above and open its main `.tex` file.
2. Choose the options in `\documentclass[...]`, for example `ingilizce` or `turkce` for the language, and `onluarkali` (two-sided) or `tekyonlu` (one-sided). The comments at the top of the main file list all options.
3. Build with `pdflatex`, then `bibtex`, then `pdflatex` twice.
4. Edit the main file and the chapter files, and replace the sample text with your own.

`Template-Thesis-2026` has its own guide, in English and Turkish: [Template-Thesis-2026/README.md](Template-Thesis-2026/README.md). Its options differ, for example `LisansustuEgitim` and `bez` or `karton`.


## What a template folder contains

This applies to the five older folders; `Template-Thesis-2026` describes its own layout in its guide.

- **Main `.tex` file:** loads the class, sets the title, author and jury, and inputs the chapters.
- **`.cls` file:** the ITU formatting: margins, headings, front matter and cover pages.
- **`chapter_XX.tex` or `chX.tex`:** sample chapters that double as formatting instructions. Replace their text with your own.
- **`defs.tex`:** the packages and custom macros.
- **Appendix files, `.bib` and `.bst`:** the appendix pages, your references and the ITU reference style.
- **`fig/`:** the sample figures.
- **Thesis folders only:** foreword, abbreviations, symbols, the summary in English and in Turkish, and the CV.

## What has changed since Version 2 was introduced

- **2026 rules:** `Template-Thesis-2026` was added (see above).
- **This README:** starts with the choice of folder; `Template-Thesis` and `Template-Thesis-V2` have their own READMEs.
- **Headings:** a heading is no longer left as the last line of a page, in all templates except `Template-Thesis-V2`, which did not have the problem.
- **Lists of tables and figures:** the label, for example "Çizelge 3.10", no longer collides with the colon or the caption, in all templates.
- **Turkish version:** the Turkish and English versions were checked item by item in the templates (footnotes, equations, code listings, figures, abstracts, acknowledgments, headers and footers, spine pages, appendices, contents, and the lists of abbreviations, symbols, figures, tables and references). Turkish hyphenation patterns are loaded in the Turkish version, and "(continued)" in continued-table captions is translated.
- **Language-dependent text:** a `\trentext{TR}{EN}` helper chooses the text for the selected language. It is used for sample content such as the dedication, the profession samples, the appendix titles and the summary-order sentence.
- **Report templates:** the Proposal, Progress Report and Interim Report received the same Turkish fixes, and their build warnings were removed.
- **Fonts and page numbers:** the text font is TeX Gyre Termes as a Times replacement, and page numbers are set to 12 pt in the report templates and in Template-Thesis.
- **Proposal and Progress Report:** checked against the current LEE forms. The cover shows "Graduate School" (new `lisansustu` class option; the old `fenbilimleri` option still works), the contents page is headed "CONTENTS", and the Proposal has its own "Unique Aspect" chapter.
- **Landscape pages:** in the Proposal, Progress Report and Interim Report they are now flagged in the PDF, so a PDF viewer shows them upright. Printed on portrait paper, they are read by turning the sheet to the right. Their page numbers sit at the same distance from the bottom as on portrait pages, and the content is centred.
- **Page numbers and CV:** in Template-Thesis-V2 the page numbers are 1.5 cm above the bottom of the page, as in the other templates, and the CV in Template-Thesis no longer has a photo or personal data.
- **Samples:** the sample bibliography entries were corrected (for example, entry types and punctuation), Turkish university names are used in the sample jury data, and the sample PDFs were rebuilt.
- **Folder summary:** `folder_summary.pdf` was removed. What it said beyond this README is now in the section "What a template folder contains".
- **Tooling:** a VS Code LaTeX Workshop build setup is included in `.vscode`.

## Useful Links & Tools

- LaTeX: <https://www.latex-project.org/get/>

- Writing Environment: <https://texstudio.org/>

- Reference Manager - Mendeley: <https://www.mendeley.com/>

- Connected Papers: <https://www.connectedpapers.com>

Useful especially for literature review.

- Inkscape: <https://inkscape.org/release/>

Inkscape is a free & open source vector graphics editor for GNU/Linux, Windows and macOS X.

- TexText: <https://textext.github.io/textext> || <https://inkscape.org/~jcwinkler/%E2%98%85textext>

TexText 1.0 is an extension that allows adding and re-editing LaTeX/XeLaTeX/LuaLaTeX-generated SVG elements to Inkscape drawings.

- GIMP: <https://www.gimp.org/>

GNU Image Manipulation Program (GIMP) is a free & open-source image editor with sophisticated tools for graphic designers, photographers, illustrators, and scientists.

- Mathpix Snip: <https://mathpix.com/>

It converts equations from screenshots to LaTeX code.

- GeoGebra Math Apps: <https://www.geogebra.org>

- LaTeXDraw: <http://latexdraw.sourceforge.net/>

- LaTeXiT: <https://www.chachatelier.fr/latexit/>

- Tables Generator: <https://tablesgenerator.com/>

Highly recommended for LaTeX and Markdown.

### MATLAB Tools:

- export_fig: <https://www.mathworks.com/matlabcentral/fileexchange/23629-export_fig>

- MATLAB-To-TikZ: <https://www.mathworks.com/matlabcentral/fileexchange/22022-matlab2tikz-matlab2tikz>

- M-code LaTeX Package: <https://www.mathworks.com/matlabcentral/fileexchange/8015-m-code-latex-package>

- GRABIT: <https://www.mathworks.com/matlabcentral/fileexchange/7173-grabit>

Extract data points from an image file.

## More tools

### Free online LaTeX editors (no installation):

- Overleaf: <https://www.overleaf.com> (the free plan limits compile time and collaborators)

- TeXPage: <https://www.texpage.com> (the free plan limits compile time and collaborators)

- LaTeX.to: <https://latex.to> (no paid plan; no login needed)

- TeXlyre: <https://texlyre.github.io/texlyre/> (open source; keeps projects in the browser)

Upload the whole template folder, set the main file (for example, `tez.tex` in `Template-Thesis-V2`) and compile with pdfLaTeX. Check that your editor compiles the template without errors, and keep a local copy of your project.

### Editors:

- VS Code with the LaTeX Workshop extension: <https://code.visualstudio.com/> (a build setup is in `.vscode`)

### Reference managers:

- Zotero: <https://www.zotero.org/>

- JabRef: <https://www.jabref.org/>

### Figures:

- TikZ and PGFPlots: <https://ctan.org/pkg/pgf> and <https://ctan.org/pkg/pgfplots>

- Python matplotlib: <https://matplotlib.org/> (save figures as PDF with `savefig` for sharp vector graphics)

## Contributing

Open an issue or a pull request. When you change a template, please keep the Turkish and English versions in sync and rebuild the sample PDFs.
