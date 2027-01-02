# Quickstart: check the new small icon

Run from the repository root. Needs the Unleashed compiler, `rsvg-convert`, `magick`, `lazres`.

## 1. Pictures and tests

```sh
FPC="$HOME/Bin/pascal/fpc/bin/fpc"
out=$(mktemp -d)
"$FPC" -FU"$out" -FE"$out" tools/brandimages/brandimages.lpr
"$out/brandimages" --root="$PWD" --check
```

Expected: no output and exit status 0.

Build `test/runtests.lpi` and run `--suite=TTestBrandImages`. Expected: 11 tests, no failures.

## 2. Build and install

```sh
./build-install.sh
```

Expected: the IDE builds (constitution gate 2) and ends with `Done.`

## 3. Look at it

Start Spartan, in a light and in a dark theme, and check:

| Place | Expected |
|-------|----------|
| Application menu | gold yellow helmet, red crest |
| Taskbar and window switcher | the same |
| Title bar | the same |
| About dialog | detailed helmet, version 1.2.0 |

If the old icon remains, log out and in to clear the desktop's icon cache. On KDE a Lazarus
launcher can still give Spartan the Lazarus taskbar icon; that is a known limit.
