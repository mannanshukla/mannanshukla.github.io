#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

stage=$(mktemp -d "$PWD/.resume.XXXXXX")
trap 'rm -rf "$stage"' EXIT

"${PANDOC:-pandoc}" resume.md --from=markdown-smart --to=html5 --wrap=none \
  --template=template.html --metadata pagetitle='Mannan Shukla - Resume' -o "$stage/resume.html"

if [[ ${1:-} == --check ]]; then
  diff -u resume.html "$stage/resume.html"
  pdf=resume.pdf
else
  ln -s "$PWD/resume.css" "$PWD/fonts" "$stage/"
  pdf="$stage/resume.pdf"
  "$CHROME" --headless --disable-gpu --log-level=3 --no-pdf-header-footer \
    --print-to-pdf="$pdf" "file://$stage/resume.html"
fi

if ! pdfinfo "$pdf" | grep -E '^Pages: +1$' >/dev/null; then
  echo 'Resume must fit on one page.' >&2
  exit 1
fi

# Pandoc emits one line per bullet. Compare both the visible lines and the
# PDF's internal reading order, ignoring only indentation and list markers.
normalize() {
  awk 'NF { $1=$1; sub(/^[-•] /, ""); print }'
}
"${PANDOC:-pandoc}" resume.md --from=markdown-smart --to=plain --wrap=none | normalize > "$stage/expected"
for mode in -layout -raw; do
  pdftotext "$mode" -nopgbrk "$pdf" - | normalize > "$stage/extracted"
  diff -u "$stage/expected" "$stage/extracted"
done

if [[ ${1:-} != --check ]]; then
  mv "$stage/resume.html" "$stage/resume.pdf" .
fi
echo 'The web page and one-page PDF match the Markdown.'
