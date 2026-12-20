#!/usr/bin/env python3
"""Layout checks on a PDF built with snippets/headings.tex and snippets/floats.tex.

  1. No test heading (ZZ...) is the last line of a page.
  2. Every test heading is listed in the contents with the page it is printed on.
  3. In the lists of tables and figures every entry reads "<label> <number>: <caption>",
     and label, number, colon and caption do not overlap on the page.

Usage: check_pdf.py file.pdf [...]     Exit status 1 if any check fails. Needs pdftotext (poppler).
"""
import re
import subprocess
import sys

LEADER = re.compile(r"(\. ?){5,}\s*(\d+|[ivxlc]+)$")
LABEL = r"(Table|Figure|Çizelge|Şekil)"
ENTRY = re.compile(r"^" + LABEL + r"\s+[A-Z0-9]+\.\d+[a-z]?\s*:\s+\S")
WORD = re.compile(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="[\d.]+">([^<]*)</word>')


def overlaps(pdf, list_pages):
    """List entries whose first words overlap horizontally (more than 0.5 pt)."""
    found = []
    xml = subprocess.run(["pdftotext", "-bbox", pdf, "-"], capture_output=True, text=True, check=True).stdout
    for number, page in enumerate(xml.split("<page ")[1:], 1):
        if number not in list_pages:
            continue
        rows = {}
        for x0, y0, x1, word in WORD.findall(page):
            rows.setdefault(round(float(y0)), []).append((float(x0), float(x1), word))
        for row in rows.values():
            row.sort()
            if not re.fullmatch(LABEL, row[0][2]):
                continue
            for (a0, a1, a), (b0, b1, b) in zip(row[:4], row[1:5]):
                if b0 < a1 - 0.5:
                    found.append(f"p{number}: \"{a}\" overlaps \"{b}\" by {a1 - b0:.1f} pt")
                    break
    return found


def check(pdf):
    text = subprocess.run(["pdftotext", "-layout", pdf, "-"], capture_output=True, text=True, check=True).stdout
    stranded, toc, body, bad_entries, entries, list_pages = [], {}, {}, [], 0, set()
    for number, page in enumerate(text.split("\f"), 1):
        lines = [l.strip() for l in page.splitlines() if l.strip()]
        if not lines:
            continue
        printed = lines[-1] if re.fullmatch(r"\d+|[ivxlc]+", lines[-1]) else None
        if printed:
            lines = lines[:-1]
        if not lines:
            continue
        is_list = sum(1 for l in lines if LEADER.search(l)) > 3
        if is_list and any(re.match(LABEL + r"\s", l) for l in lines):
            list_pages.add(number)
        for l in lines:
            m = re.search(r"(ZZ[A-Z]+\d+) heading", l)
            if m and LEADER.search(l):
                toc[m.group(1)] = LEADER.search(l).group(2)
            elif m:
                body[m.group(1)] = printed
            if is_list and re.match(LABEL + r"\s", l):
                entries += 1
                if not ENTRY.match(l):
                    bad_entries.append(f"p{number}: {l[:60]}")
        if not is_list and re.search(r"ZZ[A-Z]+\d+ heading", lines[-1]):
            stranded.append(f"p{number}: {lines[-1][:40]}")
    wrong = [f"{k}: contents {v}, printed {body.get(k)}" for k, v in toc.items() if body.get(k) != v]
    fails = []
    if stranded:
        fails.append(f"{len(stranded)} of {len(body)} headings are the last line of a page, e.g. {stranded[0]}")
    if wrong:
        fails.append(f"{len(wrong)} wrong page numbers in the contents, e.g. {wrong[0]}")
    if bad_entries:
        fails.append(f"{len(bad_entries)} of {entries} list entries malformed, e.g. {bad_entries[0]}")
    clash = overlaps(pdf, list_pages)
    if clash:
        fails.append(f"{len(clash)} of {entries} list entries overlap, e.g. {clash[0]}")
    print(f"{'FAIL' if fails else 'PASS'}  layout  {pdf}: {len(body)} headings, {entries} list entries" + "".join("\n      " + f for f in fails))
    return not fails


if __name__ == "__main__":
    sys.exit(0 if all([check(p) for p in sys.argv[1:]]) else 1)
