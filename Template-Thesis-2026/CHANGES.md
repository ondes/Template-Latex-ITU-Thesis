# Changes against the official template

- **Upstream:** official LaTeX thesis template of the ITU Graduate School, version 2.0.0 (October 2026), from <https://lee.itu.edu.tr/belgeler>. Downloaded 2026-12-20. MIT licence, see [LICENSE](LICENSE).
- **Unmodified copy:** commit `2cf1a59`. `git diff 2cf1a59 -- Template-Thesis-2026` shows every change listed here.
- **Usage guide:** [README.md](README.md) is the upstream guide with one addition: a notice at the top that this copy is unofficial and modified (`ab5dc60`). It mentions `.devcontainer` and `.vscode`; the download does not contain them.
- **Licence of the changes:** the changes listed here are released under the same MIT licence as upstream.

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
| 9 | Sample PDFs of the four variants | `samples/` | `5836e43`, rebuilt in `b9651c1` | Same as the other folders of this repository |
| 10 | This file | `CHANGES.md` | — | Record of the differences |

"Classes" are `ituthesis.cls` (English) and `itutez.cls` (Turkish). Apart from the README notice, nothing else differs from upstream. The samples have the same page counts as upstream (57 pages APA, 55 pages numeric).

Changes 4 to 8 come from the [audit against the manual](../maintenance/2026-12-20_manual-vs-official-template-audit.md) (A1, A2, A4, A20, A23). The audit also lists the differences between upstream and the manual that are **not** fixed here, for example the APA 6 behaviour of the citation package.

To take a new upstream version: replace the four template folders, then apply changes 1 to 8 again.
