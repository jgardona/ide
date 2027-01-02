---

description: "Task list for the cartoon small icon"
---

# Tasks: Cartoon Small Icon

**Input**: [plan.md](plan.md), [spec.md](spec.md), [research.md](research.md), [quickstart.md](quickstart.md)

**Tests**: required by the constitution (test first). Paths are relative to the repository root.
Tasks marked `[x]` were done before this list was written.

## Phase 1: Setup and Foundational

None: the image generator and its tests already exist.

## Phase 2: User Story 2 - Choose the artwork (P1)

Comes before User Story 1 because the choice gates it.

**Independent test**: `specs/002-cartoon-small-icon/concepts/comparison.png` shows every
proposal beside the current icon, small and large, on light and dark.

- [x] T001 [US2] Draw proposals A to C in `specs/002-cartoon-small-icon/concepts/`
- [x] T002 [US2] Render them beside the current icon in `specs/002-cartoon-small-icon/concepts/comparison.png`
- [x] T003 [US2] Add proposal D in `specs/002-cartoon-small-icon/concepts/d-no-cheek-border.svg`; maintainer chooses it

## Phase 3: User Story 1 - Find Spartan at a glance (P1), the MVP

**Independent test**: install the IDE and look at the menu, taskbar and title bar in a light and
a dark theme.

- [x] T004 [US1] Expect the simple drawing at 48 pixels and the detailed one at 64 in `test/ideintf/testbrandimages.pas`; see it fail
- [x] T005 [US1] Put proposal D in `images/spartan/helmet-small.svg`
- [x] T006 [US1] Use it up to 48 pixels in `tools/brandimages/brandgenerator.pas`
- [x] T007 [US1] Raise the version to 1.2.0 in `ide/packages/ideconfig/unleashedversion.inc`
- [x] T008 [US1] Add the release note in `unleashed/docs/RELEASE_NOTES.md`
- [x] T009 [US1] Generate pictures and icons with `brandimages --root=<repo> --icons` into `images/` and `ide/`
- [x] T010 [US1] Rebuild `images/laz_images.res` with `lazres laz_images.res @laz_images_list.txt`, run in `images/`
- [x] T011 [US1] Replace the icon entries in `ide/lazarus.res` and `ide/startlazarus.res`
- [x] T012 [US1] Run `brandimages --check` and `TTestBrandImages` from `test/runtests.lpi` (11 pass)
- [X] T013 [US1] Build and install with `./build-install.sh` (writes to `~/Bin/pascal`); it must end with `Done.` (constitution gate 2)
- [X] T014 [US1] Maintainer follows step 3 of `specs/002-cartoon-small-icon/quickstart.md`, including 16 pixels in a dark theme (SC-001, SC-003)

## Phase 4: Polish

- [X] T015 Record the results of T013 and T014 in the Constitution Check of `specs/002-cartoon-small-icon/plan.md`

## Dependencies and order

- US2 (T001-T003) → US1 (T004-T014) → T015.
- T004 before T005 and T006; T007 before T009; T009 before T010 and T011.
- T013 before T014.

## Parallel opportunities

None.

## Implementation strategy

The MVP is User Story 1, already implemented. All tasks are done.

## Not in this feature

Teaching `tools/brandimages` to write `ide/lazarus.res` and `ide/startlazarus.res`, so that
T011 no longer needs a temporary script, is a separate change.
