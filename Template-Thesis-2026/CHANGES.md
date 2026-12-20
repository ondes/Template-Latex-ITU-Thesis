# Changes against the official template

- **Upstream:** official LaTeX thesis template of the ITU Graduate School, version 2.0.0 (October 2026), from <https://lee.itu.edu.tr/belgeler>. Downloaded 2026-12-20. MIT licence, see [LICENSE](LICENSE).
- **Unmodified copy:** commit `2cf1a59`. `git diff 2cf1a59 -- Template-Thesis-2026` shows every change listed here.
- **Usage guide:** [README.md](README.md) is the upstream guide, unchanged. It mentions `.devcontainer` and `.vscode`; the download does not contain them.

| # | Change | Files | Commit | Reason |
|---|---|---|---|---|
| 1 | A heading is never the last line of a page | `ituthesis.cls`, `itutez.cls`: heading macros | `3f6b085` | Manual §3.1 (p. 40). Upstream could break the page after `\section*`, `\subsection*`, `\subsubsection*`, and between a heading and the sub-heading right after it; the latter also gave wrong page numbers in the contents |
| 2 | Labels in the lists of tables and figures do not run into the caption | `thesis.tex`, `tez.tex`: end of the list settings | `dbd4768` | Upstream: the Turkish label "Çizelge x.10:" nearly touches the caption (1.3 pt gap) and "Çizelge x.100:" overlaps it; English touches at x.100 |
| 3 | In the contents, a section number wider than its column pushes the title to the right | `thesis.tex`, `tez.tex`: after change 2 | `ddc9558` | Upstream: from the tenth section of a chapter ("5.10", "5.10.1") the number overprints the title |
| 4 | Sample PDFs of the four variants | `samples/` | `5836e43` | Same as the other folders of this repository |
| 5 | This file | `CHANGES.md` | — | Record of the differences |

Nothing else differs from upstream. With changes 1 to 3 the samples have the same page counts as upstream (57 pages APA, 55 pages numeric); only the label column of the two lists is slightly wider.

To take a new upstream version: replace the four template folders, then apply changes 1 to 3 again.
