# Validating the Spartan Rebrand

Prerequisites: Qt6 build tools; for regeneration also `rsvg-convert`, `magick`, `lazres`.

| # | Do | Expect |
|---|----|--------|
| 1 | Build `test/runtests.lpi`, run `--suite=TTestBrandImages` | passes |
| 2 | Raise the version, run step 1 without regenerating | fails; run `brandimages`, passes; revert |
| 3 | `./build-install.sh` over an existing installation | builds; settings, recent projects and packages remain |
| 4 | Start the IDE | splash and title as in [contracts/ui-branding.md](contracts/ui-branding.md) |
| 5 | Help > About, copy the version | name, credits, links, readable labels |
| 6 | Look at the taskbar on Wayland and X11, light and dark | helmet |
| 7 | Start a stock Lazarus beside it | separate taskbar entries |
| 8 | `git grep "Unleashed Pascal IDE"` | only credits and release history |
