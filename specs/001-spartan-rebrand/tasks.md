# Tasks: Spartan Rebrand

**Input**: [plan.md](plan.md), [spec.md](spec.md), [research.md](research.md), [data-model.md](data-model.md), [contracts/](contracts/), [quickstart.md](quickstart.md)

**Tests**: required by the constitution (Principle III): write them first and see them fail.

**Rules for every task**: new Pascal files use `{$mode unleashed}`, classes, two-space indent;
edited files keep their mode and line endings. Do not rename files, packages or folders. Do not
edit `ide/packages/ideconfig/version.inc`. "Unleashed Pascal" stays as the language and compiler
name; only "Unleashed Pascal IDE" (the product) becomes "Spartan".

## Phase 1: Setup

- [X] T001 Create `images/spartan/`, `tools/brandimages/` and `specs/001-spartan-rebrand/previews/`
- [X] T002 In `test/runtests.lpi`, append `;..\tools\brandimages` to both `OtherUnitFiles` values (`bugs;lcltests;lazutils;ideintf`)

## Phase 2: Foundational

No blocking work: the rename (US1) and the artwork (US2) are independent.

## Phase 3: User Story 1 - The IDE presents itself as Spartan (P1) 🎯 MVP

**Goal**: every place users see the product name says "Spartan" ([contracts/ui-branding.md](contracts/ui-branding.md)).

**Independent test**: build, start, open About and the welcome window; no "Unleashed Pascal IDE" on screen; existing settings still load.

- [X] T003 [US1] In `ide/lazarusidestrconsts.pas` replace "Unleashed Pascal IDE" with "Spartan" in `lisLazarusEditorV`, `lisAboutLazarus`, `lisAboutLazarusMsg`, `lisConfigureLazarusIDE`, `lisWelcomeToLazarusIDE` and `lisLazarusIDE`; in `lisAboutLazarusMsg` also change the project website to `https://github.com/jgardona/ide`
- [X] T004 [P] [US1] Set `Caption = 'About Spartan'` in `ide/aboutfrm.lfm` and change `'Unleashed Pascal IDE '` to `'Spartan '` in `TAboutForm.miVerToClipboardClick` in `ide/aboutfrm.pas`
- [X] T005 [P] [US1] Set `ProductName="Spartan"` in `ide/lazarus.lpi`
- [X] T006 [US1] In `ide/lazarus.pp`: under `{$IFDEF LCLGtk3}` use `g_set_prgname('spartan')` and `gdk_set_program_class('Spartan')`; add under `{$IFDEF LCLQt6}` code that sets the `desktopFileName` property of `QCoreApplication_instance` to `spartan` with `QObject_setProperty` and a `QVariant` built from a wide string (unit `qt6`), before `Application.Initialize`. Do not change `Application.Title` or `OnGetApplicationName`
- [X] T007 [P] [US1] In `languages/lazaruside.pot` and `languages/lazaruside.*.po` replace "Unleashed Pascal IDE" with "Spartan" in `msgid` and `msgstr`, and the website URL of `lisAboutLazarusMsg` as in T003; check each file with `msgfmt -c`
- [X] T008 [P] [US1] In `install/lazarus.desktop` set `Name=Spartan`, `Comment=Spartan Pascal IDE`, `StartupWMClass=spartan`; keep `Exec`, `Icon` and `MimeType`
- [X] T009 [US1] In `build-install.sh`, after step 4, unless `DESKTOP=0`, write `${XDG_DATA_HOME:-$HOME/.local/share}/applications/spartan.desktop` with `Name=Spartan`, `Exec="$DEST/startlazarus" %f`, `Icon=$DEST/images/ide_icon48x48.png`, `Type=Application`, `Categories=Development;IDE;`, `StartupWMClass=spartan`; print its path and touch no other launcher
- [X] T010 [P] [US1] In `.github/workflows/ci.yml` use "Spartan nightly build" and the release title "Spartan nightly"
- [X] T011 [US1] Build with `BASE=<scratch folder> DESKTOP=0 ./build-install.sh` (link the compiler to `<scratch>/fpc`); start it in a private `kwin_wayland --virtual` session with `WAYLAND_DEBUG=1` and confirm `set_app_id("spartan")` and a title containing `Spartan v`

## Phase 4: User Story 2 - Helmet artwork (P2)

**Goal**: original red and gold Corinthian helmet on the icons and the two images.

**Independent test**: taskbar, splash, README header and About show the helmet; `TTestBrandImages` passes.

Palette: `#8B0F14`, `#C1121F`, `#D4AF37`, `#F2D479`, `#1A0A0A`, white text on red.

### Artwork and approval

- [X] T012 [P] [US2] Draw `images/spartan/helmet.svg` (viewBox `0 0 512 512`): original Corinthian helmet in side view with crest, T-shaped face opening and cheek guards, readable at 16 px, no text, no external references
- [X] T013 [US2] Draw `images/spartan/splash.svg` and `images/spartan/about.svg` (900x600): the helmet inside x 520-860, y 30-340; "Spartan" and "Pascal IDE" at the left; the area x≥480, y≥350 plain (the About labels cover it); all lettering as `<path>`, no `<text>`. In `<defs>` add paths `glyph-0`…`glyph-9`, `glyph-dot`, `glyph-v`, drawn 100 units high with a `data-advance` width, and put the marker `<!--VERSION-->` where the version goes (baseline x=52, y=560, glyph height 28)
- [X] T014 [US2] Render previews into `specs/001-spartan-rebrand/previews/`: splash with `v1.1.0`, About with sample labels over the lower right, and the icon at 16, 32, 48 and 256 px on light and dark backgrounds. **Stop and ask the maintainer to approve (FR-009). Do not start T018 or later before approval**

### Tests first

- [X] T015 [US2] Write `test/ideintf/testbrandimages.pas` (class `TTestBrandImages`) and add it to the `uses` of `test/runtests.lpr`. Cases: the composer replaces `<!--VERSION-->` with one `<use>` per character of `v1.2.3`, advanced by `data-advance`, and raises on an unknown character or missing marker; the PNG stamper adds a `tEXt` chunk `SpartanVersion` with a valid CRC before `IEND` and reads it back; the ICNS writer emits `icns` magic, the total length and one entry per size; asset check (paths from `ExtractFilePath(ParamStr(0))+'..'`): `images/splash_logo.png` and `images/splash_about.png` carry the version of `ide/packages/ideconfig/unleashedversion.inc` and `images/splash_logo.res` contains the bytes of both PNGs. Run and see it fail

### Generator

- [X] T016 [US2] Write `tools/brandimages/brandsvg.pas` (`TBrandComposer`: SVG text + version → SVG text), `brandpng.pas` (`TPngStamp`: write and read the `SpartanVersion` chunk, CRC from unit `crc`) and `brandicns.pas` (`TIcnsWriter`: entries `icp4`=16, `icp5`=32, `icp6`=64, `ic07`=128, `ic08`=256, `ic09`=512, `ic10`=1024 from PNG data) until the unit cases of T015 pass
- [X] T017 [US2] Write `tools/brandimages/brandimages.lpr` and `brandrender.pas` (interface `IImageRenderer`, implemented with `TProcess` calling `rsvg-convert`, `magick` and `lazres`) following [contracts/brandimages-cli.md](contracts/brandimages-cli.md): options `--root`, `--icons`, `--check`; exit 0, 1 (stale), 2 (missing tool, source or version); render into a temporary folder and copy only when all steps succeed

### Apply (after approval)

- [X] T018 [US2] Run `brandimages` to write `images/splash_logo.png`, `images/splash_about.png`, `images/splash_logo.res` (`lazres splash_logo.res splash_logo.png splash_about.png`) and `images/splash_logo.xpm`; the asset case of T015 must pass
- [X] T019 [US2] Run `brandimages --icons` to write `ide/lazarus.ico`, `ide/startlazarus.ico`, `images/mainicon.ico`, `images/icons/lazarus.ico` (16, 24, 32, 48, 64, 128, 256), `images/icons/lazarus{16x16,24x24,32x32,48x48,64x64,128x128,256x256}.png`, `images/icons/lazarus.svg`, `images/icons/lazarus.icns` and `images/ide_icon48x48.png`
- [X] T020 [US2] Run `../tools/lazres laz_images.res @laz_images_list.txt` (or `/usr/bin/lazres`) in `images/`, and rebuild `ide/lazarus.res` and `ide/startlazarus.res` by building `ide/lazarus.lpi` and `ide/startlazarus.lpi` with `lazbuild` in the scratch copy, then copy them back. Confirm the new icon and `ProductName` `Spartan` are inside; if not refreshed, create them with `fpcres`

## Phase 5: User Story 3 - Credits (P2)

**Goal**: Lazarus and Unleashed Pascal credited with links.

**Independent test**: About's About tab and the top of the README name both; no notice removed.

- [X] T021 [US3] Add `lisSpartanCredits = 'Spartan is based on Lazarus and Unleashed Pascal.'` to `ide/lazarusidestrconsts.pas`; in `ide/aboutfrm.lfm` and `ide/aboutfrm.pas` show it on the About tab with two clickable links, `https://www.lazarus-ide.org` and `https://unleashedpascal.org`, and set `OfficialURLLabel` to `https://github.com/jgardona/ide`
- [X] T022 [US3] Add the `lisSpartanCredits` entry to `languages/lazaruside.pot` and every `languages/lazaruside.*.po` (empty `msgstr`)
- [X] T023 [P] [US3] Rewrite the top of `README.md`: title "Spartan", helmet image, a sentence crediting and linking Lazarus and Unleashed Pascal; replace the product name elsewhere, and in the launcher section use `Name=Spartan` and `StartupWMClass=spartan`
- [X] T024 [P] [US3] Replace the product name in `unleashed/docs/README.md` and the titles of `unleashed/docs/RELEASE_NOTES.md` and `CLAUDE.md`; add the artwork's origin (drawn for this project, license as the project) to `images/README.txt`
- [X] T025 [US3] Confirm with `git diff` that no copyright notice, license or entry of `docs/Contributors.txt` was removed

## Phase 6: User Story 4 - Artwork follows every release (P3, needs US2)

**Goal**: the constitution requires regenerated images with every version.

**Independent test**: raise the version without regenerating: the test fails; regenerate: it passes.

- [X] T026 [US4] Amend `.specify/memory/constitution.md` to 1.2.0: new title "Spartan Constitution"; in Principle VI require that each implemented spec and fixed bug runs `brandimages` in the same change as the version, that the art stays and only the number changes, that the icon has no number, and that after a merge conflict the images are generated again; add the check to the quality gates; update the Sync Impact Report
- [X] T027 [US4] Add the `brandimages` step and `--check` to `CLAUDE.md`

## Phase 7: Polish

- [X] T028 Set `'1.1.0'` in `ide/packages/ideconfig/unleashedversion.inc`, run `brandimages`, and add a `## 1.1.0` section to `unleashed/docs/RELEASE_NOTES.md` (rename, artwork, credits, launcher entry)
- [X] T029 Run `--suite=TTestBrandImages` and `--suite=TTestUnleashedVersion`, then the steps of [quickstart.md](quickstart.md) that need no person; list the rest for the maintainer
- [X] T030 Run `git grep "Unleashed Pascal IDE"`; only credits, release history and `specs/`, `.specify/` may remain

## Dependencies

- T001-T002 → everything
- US1 (T003-T011) and US2 are independent. T003 → T007; T006, T008 → T011
- US2: T012 → T013 → T014 (approval); T015 → T016 → T017; approval and T017 → T018 → T019 → T020
- US3: after T003 (same file); T023 uses the image from T018
- US4: after T017
- T028-T030: last

## Parallel opportunities

- US1: T004, T005, T007, T008, T010
- US2: drawing (T012-T014) alongside the tests and generator (T015-T017)
- US3: T023, T024

## Implementation strategy

1. MVP: phases 1 and 3. The IDE is Spartan with the old artwork.
2. Draw and get approval (T012-T014) early; build the generator meanwhile.
3. Apply the artwork, then credits, the rule and the release.
