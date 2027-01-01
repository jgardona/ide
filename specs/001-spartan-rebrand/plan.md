# Implementation Plan: Spartan Rebrand

**Branch**: `feature/spartan-project` | **Date**: 2027-01-01 | **Spec**: [spec.md](spec.md)

## Summary

Change the product name users see to Spartan, credit Lazarus and Unleashed Pascal, replace the
artwork with a red and gold Corinthian helmet, and generate the two versioned images from source
art plus the project version, with a test that fails when they are stale.

## Technical Context

**Language/Version**: Unleashed Pascal (FPC 3.3.1); new code in `{$mode unleashed}`

**Primary Dependencies**: LCL. Only to regenerate images: `rsvg-convert`, ImageMagick, `lazres`

**Storage**: N/A

**Testing**: FPCUnit, registered in `test/runtests.lpr`

**Target Platform**: Linux (Qt6, GTK3) and Windows

**Project Type**: desktop application (IDE)

**Performance Goals**: N/A

**Constraints**: configuration location, package names and file names unchanged; upstream edits
kept small; building the IDE needs no new tool

**Scale/Scope**: about 10 text sites, translation files, 2 images, about 15 icon files

## Constitution Check

| Principle | Status | How |
|-----------|--------|-----|
| I, II. Object orientation, SOLID | pass | generator split into composer, renderer and containers; renderer behind an interface |
| III. Test first | pass | composer, containers and asset check tested first; screens verified by [quickstart.md](quickstart.md) |
| IV. Unleashed for new code | pass | new units and tests; edited files keep their mode |
| V. Naming and formatting | pass | |
| VI. Versioning | pass | 1.0.0 to 1.1.0 |
| VII. Documentation | pass | README, `unleashed/docs/`, release notes |
| Linux and Windows | justified | generator is a maintainer tool; its output is committed |

Re-checked after design: no change.

## Project Structure

```text
images/spartan/                 new: source art (helmet.svg, splash.svg, about.svg)
tools/brandimages/              new: brandimages.lpr and its units
test/ideintf/                   new: testbrandimages.pas
images/, ide/                   regenerated images, icons and .res files (same file names)
ide/lazarus.pp                  application id
ide/lazarusidestrconsts.pas, aboutfrm.*, lazarus.lpi, languages/
install/lazarus.desktop, build-install.sh, .github/workflows/ci.yml
README.md, unleashed/docs/, CLAUDE.md, .specify/memory/constitution.md
```

**Structure Decision**: the existing tree, plus one folder for source art and one for the tool.

## Order of work

1. Draw the helmet and show previews. **Stop for approval (FR-009).**
2. Tests, then the generator.
3. Produce images and icons.
4. Rename, credits, translations, desktop entry.
5. Constitution 1.2.0, version 1.1.0, documentation.

## Complexity Tracking

No violations.
