# Implementation Plan: Cartoon Small Icon

**Branch**: `enhancement/small-application-icon` | **Date**: 2027-01-02 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `/specs/002-cartoon-small-icon/spec.md`

**Note**: Written after the implementation, which followed the maintainer's choice of proposal D
directly. It records the design as built and the checks still open.

## Summary

Proposal D (flat gold yellow helmet, red crest, no gold trim) becomes the application icon at
48 pixels and less. Larger icons and the start-up and About artwork keep the detailed helmet.
The generator already chose between two drawings by size, so the change is one new drawing and
a higher switch point (32 to 48).

## Technical Context

**Language/Version**: Unleashed Pascal (compiler 3.3.1); artwork in SVG

**Primary Dependencies**: `tools/brandimages`, `rsvg-convert`, `magick`, `lazres`

**Storage**: generated image and resource files committed to the repository

**Testing**: FPCUnit, `TTestBrandImages`; manual visual check

**Target Platform**: Linux and Windows

**Project Type**: desktop application (IDE)

**Performance Goals**: N/A

**Constraints**: the icon carries no version number; `version.inc` is not changed

**Scale/Scope**: one drawing, one size threshold, regenerated files

## Constitution Check

| Principle or gate | Status |
|-------------------|--------|
| I, II. Object-oriented, SOLID | Pass: no new types or routines |
| III. Test first | Pass: size test changed and seen to fail before the generator changed. Looks are checked by hand ([quickstart.md](quickstart.md)) |
| IV, V. Mode and formatting | Pass: file modes and layout kept |
| VI. Versioning | Pass: 1.2.0, pictures generated again |
| VII. Documentation | Pass: release note added |
| Gate 2. IDE builds | Pass: `build-install.sh` built and installed this tree |
| Gate 5. Pictures | Pass: `brandimages --check` and `TTestBrandImages` |

**Build note (2027-01-02)**: the first `build-install.sh` run failed; a later run of the unchanged
script completed. The cause is unconfirmed; another build using the same folder is suspected.

Visual check (2027-01-02): the maintainer installed, tested and accepted the icon.

## Project Structure

### Documentation (this feature)

```text
specs/002-cartoon-small-icon/
├── spec.md
├── plan.md
├── research.md
├── quickstart.md
├── checklists/requirements.md
└── concepts/            # proposals A to D and comparison.png
```

No `data-model.md` or `contracts/`: the feature has no data and changes no interface.

### Source Code (repository root)

```text
images/spartan/helmet-small.svg      # proposal D
tools/brandimages/brandgenerator.pas # switch point
test/ideintf/testbrandimages.pas     # size test
ide/                                 # lazarus and startlazarus .ico and .res
images/                              # generated icons, pictures, laz_images.res
unleashed/docs/RELEASE_NOTES.md
```

**Structure Decision**: existing layout; no new source files.
