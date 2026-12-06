#!/usr/bin/env bash
# Baut den Info-Flyer: Markdown -> LaTeX -> PDF.
# Prueft danach das Ziel des Flyers:
#   Seite 1 = alle wesentlichen Punkte auf einer DIN-A4-Seite,
#   Seite 2 = Bedeutung fuer Vertraulichkeit, Integritaet, Identitaet,
#   Seite 3 = Konsequenzen (Massnahmen),
#   Seite 4 = nur die wesentlichen Quellen.
# Laeuft eine Seite ueber, entstehen mehr als 4 Seiten und der Build schlaegt fehl.
set -euo pipefail
cd "$(dirname "$0")"

NAME="pqc-info-flyer"
OUT="build"
SOLL_SEITEN=4
VERSION="${FLYER_VERSION:-lokaler Build $(date +%Y-%m-%d)}"

mkdir -p "$OUT"

pandoc "$NAME.md" \
  --from markdown \
  --to latex \
  --standalone \
  --shift-heading-level-by=-1 \
  --lua-filter tex/seitenumbruch.lua \
  --template tex/flyer-template.tex \
  --metadata version="$VERSION" \
  --output "$OUT/$NAME.tex"

cd "$OUT"
for pass in 1 2; do
  if ! pdflatex -interaction=nonstopmode -halt-on-error "$NAME.tex" > "$NAME.pdflatex.out"; then
    echo "FEHLER: pdflatex ist fehlgeschlagen (Durchlauf $pass)." >&2
    tail -n 40 "$NAME.log" >&2
    exit 1
  fi
done

PAGES=$(pdfinfo "$NAME.pdf" | awk '/^Pages:/ {print $2}')
FORMAT=$(pdfinfo "$NAME.pdf" | awk -F': *' '/^Page size:/ {print $2}')
echo "Seiten: $PAGES | Format: $FORMAT"

if [ "$PAGES" -ne "$SOLL_SEITEN" ]; then
  echo "FEHLER: Ziel verfehlt. Erwartet: Seite 1 Flyer, Seite 2 Schutzziele, Seite 3 Konsequenzen, Seite 4 Quellen (= $SOLL_SEITEN Seiten), erzeugt: $PAGES Seiten." >&2
  echo "Eine Seite ist zu lang, wenn der naechste Teil nicht auf der folgenden Seite beginnt. Bitte Text kuerzen, nicht die Schrift verkleinern." >&2
  exit 1
fi
case "$FORMAT" in
  *A4*) ;;
  *) echo "FEHLER: Seitenformat ist nicht DIN A4 ($FORMAT)." >&2; exit 1 ;;
esac

if grep -q "Overfull \\\\hbox" "$NAME.log"; then
  echo "Hinweis: Es gibt ueberlange Zeilen (Overfull hbox), siehe $OUT/$NAME.log."
fi
echo "OK: $OUT/$NAME.pdf und $OUT/$NAME.tex erzeugt."
