#!/usr/bin/env bash
# Builds and runs the formatter tests, then compiles the samples and their
# formatted output. Exit status 0 means everything passed.
#   FPC     Unleashed Pascal compiler      (default: fpc)
#   LAZDIR  a Lazarus tree already built   (default: this repository)
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
JCF="$(dirname "$HERE")"
FPC="${FPC:-fpc}"
LAZDIR="${LAZDIR:-$(cd "$JCF/../.." && pwd)}"
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT
mkdir -p "$OUT/units" "$OUT/formatted" "$OUT/compiled"

PATHS=()
for d in $(grep -oE 'OtherUnitFiles Value="[^"]*' "$JCF/jcfbase.lpk" | cut -d'"' -f2 | tr '\\;' '/ ') . Ui; do
  PATHS+=("-Fu$JCF/$d" "-Fi$JCF/$d")
done
for d in "$LAZDIR"/components/lazutils/lib/*-* "$LAZDIR"/lcl/units/*-* "$LAZDIR"/lcl/units/*-*/* \
         "$LAZDIR"/packager/units/*-* "$LAZDIR"/components/freetype/lib/*-*; do
  [ -d "$d" ] && PATHS+=("-Fu$d")
done

"$FPC" -B "${PATHS[@]}" -Fi"$LAZDIR/lcl/include" -FU"$OUT/units" -FE"$OUT" "$HERE/testjcfunleashed.lpr" \
  > "$OUT/build.log" 2>&1 || { grep -E 'Error|Fatal' "$OUT/build.log" | head; exit 2; }

"$OUT/testjcfunleashed" "$HERE/samples" "$JCF/JCFSettings.cfg" "$OUT/formatted"
STATUS=$?

compile() { "$FPC" -FU"$OUT/compiled" -FE"$OUT/compiled" "$1" > "$OUT/compile.log" 2>&1; }
for f in "$HERE"/samples/*.pas "$OUT"/formatted/*.pas; do
  [ -f "$f" ] || continue
  if ! compile "$f"; then
    echo "FAIL: does not compile: ${f#"$OUT/"}: $(grep -m1 -E 'Error|Fatal' "$OUT/compile.log")"
    STATUS=1
  fi
done
exit $STATUS
