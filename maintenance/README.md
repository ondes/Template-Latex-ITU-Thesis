# Maintenance notes

Tasks and reports for maintainers. One file per item, named `YYYY-MM-DD_topic.md`.

| Date | File | Type | Summary |
|---|---|---|---|
| 2026-12-20 | [open-issues-review](2026-12-20_open-issues-review.md) | Report | Status of the 18 issues open after PRs #23–#25; ten are now closed |
| 2026-12-20 | [lee-2026-update-plan](2026-12-20_lee-2026-update-plan.md) | Plan | Changes needed for the March 2026 ITU manual and LEE template v2.0.0 |
| 2026-12-20 | [manual-vs-official-template-audit](2026-12-20_manual-vs-official-template-audit.md) | Report | Official template v2.0.0 checked against the March 2026 manual: 73 rules, 28 deviations (7 High) |

## Checks

`maintenance/checks/run.sh` builds every template in English and Turkish and runs the layout stress tests: no heading as the last line of a page, right page numbers in the contents, list labels clear of their captions. For `Template-Thesis-2026` it also builds each of the four folders with a test bibliography and compares the citation forms and the reference list with the manual (APA 7, author–date and numeric). `run.sh quick` only builds the samples. The header of [run.sh](checks/run.sh) lists what it needs.

The same script runs on pull requests through [.github/workflows/checks.yml](../.github/workflows/checks.yml).

## Local working folders (not committed)

| Folder | Content |
|---|---|
| `.official_docs/` | Official downloads from <https://lee.itu.edu.tr/belgeler>, plus text extractions in `extracted/` |
| `.tmp/` | Scripts, stress-test snippets and test builds |
