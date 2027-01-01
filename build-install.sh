#!/usr/bin/env bash
# Build the IDE from this working tree and install it into $BASE/lazarus.
# Usage: ./build-install.sh            (Qt6, into ~/Bin/pascal)
#        WS=gtk3 BASE=/path ./build-install.sh
# The compiler must already be in $BASE/fpc. Close the IDE before running.
set -euo pipefail

BASE="${BASE:-$HOME/Bin/pascal}"
WS="${WS:-qt6}"
SRC="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
FPC="$BASE/fpc/bin/fpc"
DEST="$BASE/lazarus"

[ -x "$FPC" ] || { echo "Compiler not found: $FPC" >&2; exit 1; }

echo "== 1/4 copying $SRC to $DEST"
mkdir -p "$DEST"
cd "$SRC"
git ls-files -z --cached --others --exclude-standard | xargs -0 cp -a --parents -t "$DEST/"

echo "== 2/4 building lazbuild, startlazarus and a minimal IDE"
cd "$DEST"
make all PP="$FPC" LCL_PLATFORM="$WS"

echo "== 3/4 building the full IDE and the help viewer"
LAZBUILD=(./lazbuild "--pcp=$BASE/config_lazarus" "--lazarusdir=$DEST" "--compiler=$FPC" "--ws=$WS")
# a new configuration has no packages registered yet
[ -f "$BASE/config_lazarus/staticpackages.inc" ] || "${LAZBUILD[@]}" --add-release-packages
"${LAZBUILD[@]}" --build-all --build-ide=
"${LAZBUILD[@]}" components/chmhelp/lhelp/lhelp.lpi

echo "== 4/4 restoring help files and pointing the IDE at its settings"
if [ -d "$BASE/chm-backup" ]; then
  mkdir -p docs/chm
  cp -a "$BASE/chm-backup/." docs/chm/
fi
echo "--pcp=$BASE/config_lazarus" > lazarus.cfg

ldd lazarus startlazarus
echo "Done. Start the IDE with $DEST/startlazarus"
