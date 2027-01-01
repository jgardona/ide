#!/usr/bin/env bash
# Build the IDE from this working tree and install it into $BASE/lazarus.
# Usage: ./build-install.sh            (Qt6, into ~/Bin/pascal)
#        WS=gtk3 BASE=/path ./build-install.sh
# The compiler must already be in $BASE/fpc. Close the IDE before running.
# DESKTOP=0 skips the desktop entry in ~/.local/share/applications.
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

# the desktop takes the taskbar icon from the entry named like the application id
if [ "${DESKTOP:-1}" != 0 ]; then
  APPS="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
  mkdir -p "$APPS"
  # by name, not by path: the desktop keeps showing the old picture of a path it has cached
  ICONS="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor"
  for s in 16 24 32 48 64 128 256; do
    install -Dm644 "$DEST/images/icons/lazarus${s}x$s.png" "$ICONS/${s}x$s/apps/spartan.png"
  done
  touch "$ICONS" # tells the desktop to look for new icons
  cat > "$APPS/spartan.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Spartan
Comment=Spartan Pascal IDE
Exec="$DEST/startlazarus" %f
Icon=spartan
Terminal=false
Categories=Development;IDE;
StartupWMClass=spartan
EOF
  echo "Desktop entry: $APPS/spartan.desktop"
fi

ldd lazarus startlazarus
echo "Done. Start the IDE with $DEST/startlazarus"
