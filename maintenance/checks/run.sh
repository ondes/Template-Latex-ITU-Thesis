#!/usr/bin/env bash
# Build every template and check the layout. Run from anywhere:
#
#   maintenance/checks/run.sh            all builds and stress tests
#   maintenance/checks/run.sh quick      sample builds only
#
# Checks: 1. each template builds in English and Turkish with no LaTeX error and no
#            undefined reference or citation;
#         2. stress builds (snippets/ appended to two chapters): no heading is the last
#            line of a page, contents page numbers are right, list labels do not run
#            into captions, no overfull line. See check_pdf.py;
#         3. Template-Thesis-2026 with snippets/citations*: citation forms and reference
#            list follow the manual (APA 7, author-date and numeric). See check_cite.py.
# Needs:  latexmk, pdflatex, bibtex, perl, python3, pdftotext and pdfinfo (poppler).
# Env:    JOBS (parallel builds, default 4), CHECK_WORKDIR (build folder, default: a new temp folder).
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
WORK=${CHECK_WORKDIR:-$(mktemp -d)}
JOBS=${JOBS:-4}
MODE=${1:-full}
mkdir -p "$WORK/results"

# folder | main file | language option can be switched | last chapter | chapter with floats
OLDER="Template-Thesis|thesis|chapter_06.tex|chapter_03.tex
Template-Thesis-V2|tez|ch6.tex|ch3.tex
Template-Thesis-Proposal|thesisprop|chapter_08.tex|chapter_03.tex
Template-Thesis-ProgressReport|thesisprog|chapter_08.tex|chapter_03.tex
Template-GraduationProject-InterimReport|interimreport|chapter_08.tex|chapter_03.tex"
# The official-based template has one folder per language and citation style.
T2026="Template-Thesis-2026/ITU Graduate Thesis Template/APA Style Bib Template|thesis|chapters/ch6.tex|chapters/ch3.tex|2026-en-apa
Template-Thesis-2026/ITU Graduate Thesis Template/Numeric Style Bib Template|thesis|||2026-en-numeric
Template-Thesis-2026/ITU Lisansustu Tez Sablonu/APA Stili Bib Sablonu|tez|bolumler/ch6.tex|bolumler/ch3.tex|2026-tr-apa
Template-Thesis-2026/ITU Lisansustu Tez Sablonu/Numerik Stil Bib Sablonu|tez|||2026-tr-numeric"

build() {  # label, folder, main, en|tr|keep, [last chapter, chapter with floats] -> one result line
  local label=$1 src=$2 main=$3 lang=$4 dir="$WORK/$1" res="$WORK/results/$1.txt"
  mkdir -p "$dir" && cp -R "$ROOT/$src/." "$dir/"
  case $lang in
    tr) perl -pi -e 's/ingilizce/turkce/ if /^[^%]*\\documentclass/' "$dir/$main.tex" ;;
    en) perl -pi -e 's/turkce/ingilizce/ if /^[^%]*\\documentclass/' "$dir/$main.tex" ;;
  esac
  if [ $# -ge 6 ]; then
    cat "$HERE/snippets/headings.tex" >> "$dir/$5"
    cat "$HERE/snippets/floats.tex" >> "$dir/$6"
  fi
  (cd "$dir" && latexmk -norc -pdf -outdir=out -interaction=nonstopmode \
      -pdflatex='pdflatex -no-shell-escape %O %S' "$main.tex" > console.txt 2>&1)
  local rc=$? log="$dir/out/$main.log" pdf="$dir/out/$main.pdf"
  local err und pages
  err=$(grep -c '^!' "$log" 2>/dev/null); und=$(grep -c 'undefined' "$log" 2>/dev/null)
  pages=$(pdfinfo "$pdf" 2>/dev/null | awk '/^Pages/{print $2}')
  if [ "$rc" = 0 ] && [ "${err:-1}" = 0 ] && [ "${und:-1}" = 0 ]; then
    echo "PASS  build   $label: ${pages:-?} pages" > "$res"
  else
    echo "FAIL  build   $label: latexmk status $rc, errors ${err:-?}, undefined ${und:-?} (log: $log)" > "$res"
    return
  fi
  if [ $# -ge 6 ]; then
    local over
    over=$(grep -c '^Overfull \\hbox' "$log")
    [ "$over" = 0 ] || echo "FAIL  layout  $label: $over overfull lines (log: $log)" >> "$res"
    python3 "$HERE/check_pdf.py" "$pdf" >> "$res" 2>&1
  fi
}

cite() {  # label, folder, main, chapter, apa|numeric, en|tr -> one result line
  local label=$1 src=$2 main=$3 dir="$WORK/$1" res="$WORK/results/$1.txt"
  mkdir -p "$dir" && cp -R "$ROOT/$src/." "$dir/"
  cp "$HERE/snippets/citations.bib" "$dir/checkcitations.bib"
  cat "$HERE/snippets/citations-$5.tex" >> "$dir/$4"
  perl -pi -e 's/^\\bibliography\{[^}]*\}/\\bibliography{checkcitations}/' "$dir/$main.tex"
  (cd "$dir" && latexmk -norc -pdf -outdir=out -interaction=nonstopmode \
      -pdflatex='pdflatex -no-shell-escape %O %S' "$main.tex" > console.txt 2>&1)
  local rc=$? log="$dir/out/$main.log"
  if [ "$rc" != 0 ] || [ "$(grep -c '^!' "$log" 2>/dev/null)" != 0 ]; then
    echo "FAIL  cite    $label: build failed, latexmk status $rc (log: $log)" > "$res"
    return
  fi
  python3 "$HERE/check_cite.py" "$dir/out/$main.pdf" "$5" "$6" "$label" > "$res" 2>&1
}

throttle() { while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do sleep 1; done; }

echo "Build folder: $WORK"
while IFS='|' read -r dir main last floats; do
  key=${dir#Template-}
  throttle; build "$key-en" "$dir" "$main" en &
  throttle; build "$key-tr" "$dir" "$main" tr &
  if [ "$MODE" != quick ]; then throttle; build "$key-tr-stress" "$dir" "$main" tr "$last" "$floats" & fi
done <<< "$OLDER"
while IFS='|' read -r dir main last floats key; do
  throttle; build "$key" "$dir" "$main" keep &
  if [ "$MODE" != quick ] && [ -n "$last" ]; then throttle; build "$key-stress" "$dir" "$main" keep "$last" "$floats" & fi
  if [ "$MODE" != quick ]; then
    case $key in *apa) style=apa ;; *) style=numeric ;; esac
    case $main in tez) chapter=bolumler/ch6.tex; lang=tr ;; *) chapter=chapters/ch6.tex; lang=en ;; esac
    throttle; cite "$key-cite" "$dir" "$main" "$chapter" "$style" "$lang" &
  fi
done <<< "$T2026"
wait

cat "$WORK"/results/*.txt
if grep -q '^FAIL' "$WORK"/results/*.txt; then echo "RESULT: FAIL"; exit 1; fi
echo "RESULT: PASS ($(cat "$WORK"/results/*.txt | grep -c '^PASS') checks)"
