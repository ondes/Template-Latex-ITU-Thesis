#!/usr/bin/env python3
"""Citation checks on a Template-Thesis-2026 PDF built with snippets/citations.bib and
snippets/citations-apa.tex or citations-numeric.tex (manual, section 3.10).

  apa      two authors with "&" ("ve"), three or more as "et al." ("ve diğ.") from the first
           citation, page, several sources in alphabetical order, same author and year.
  numeric  [1], [1]–[3], [1], [3], [3, p. 57]; list numbered in the order of first citation.
  both     reference list in APA 7 form: up to 20 authors named, 19 + ellipsis + last from 21,
           no place of publication, thesis type in square brackets.

Usage: check_cite.py file.pdf apa|numeric en|tr label     Exit status 1 if a form is missing.
Needs pdftotext (poppler).
"""
import re
import subprocess
import sys
import unicodedata

AND = {"en": "&", "tr": "ve"}
ETAL = {"en": "et al.", "tr": "ve diğ."}
COMMA = {"en": ",", "tr": ""}          # comma before the last author in the list
THESIS = {"en": "[Unpublished doctoral dissertation]", "tr": "[Yayınlanmamış doktora tezi]"}


def expected(style, lang):
    a, e, c = AND[lang], ETAL[lang], COMMA[lang]
    both = [f"Suthors, S. V.{c} {a} Tuthort, T. W. (2012)",            # 20 authors: all named
            "Suthors, S. V., . . . Uuthoru, U. X. (2013)",              # 21: 19, ellipsis, last
            "A book with one author. Example Press.",                   # no place of publication
            f"A doctoral dissertation {THESIS[lang]}. Example University.",
            "8(3), 207–217. https://doi.org/"]                          # DOI as a URL
    if style == "apa":
        return both + [f"C01 Pope {a} Wall (2025); (Pope {a} Wall, 2025).",
                       f"C02 Grady {e} (2019); (Grady {e}, 2019, p. 14).",
                       f"C03 (Pope {a} Wall, 2025; Rybaczewska {a} Sparks, 2022).",
                       "C04 (Feray, 2005a, 2005b).",
                       f"C05 Boran (2003); (Authora {e}, 2012, 2013; Konitz, 1989)."]
    return both + ["C01 [1].", "C02 [2]; [3].", "C03 [1]–[3].", "C04 [1], [3].", "C05 [3, p. 57].",
                   "C06 [4]–[9].",
                   f"[1] Pope, J. P.{c} {a} Wall, H. (2025).", f"[2] Rybaczewska, M.{c} {a} Sparks, L. (2022).",
                   "[3] Grady, J. S., Her, M.", "[4] Boran, A. (2003).", "[5] Feray, D. (2005). Zebra"]


def main(pdf, style, lang, label):
    out = subprocess.run(["pdftotext", pdf, "-"], capture_output=True, text=True, check=True).stdout
    # pdftotext gives some Turkish letters as letter + combining accent: compare in NFC
    text = unicodedata.normalize("NFC", re.sub(r"\s+", " ", re.sub(r"(?<=[a-z])-\n(?=[a-z])", "", out)))
    want = [unicodedata.normalize("NFC", w) for w in expected(style, lang)]
    missing = [w for w in want if w not in text]
    for w in missing:
        print(f"FAIL  cite    {label}: not found: {w}")
    if not missing:
        print(f"PASS  cite    {label}: {len(want)} citation and list forms")
    return not missing


if __name__ == "__main__":
    sys.exit(0 if main(*sys.argv[1:5]) else 1)
