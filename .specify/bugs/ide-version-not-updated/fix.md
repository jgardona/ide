# Bug Fix: the IDE shows no version of its own

- **Slug**: ide-version-not-updated
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

The project now has its own version, 1.0.0, shown in the title bar and About dialog. The
constitution (1.1.0) says when to raise it. The Lazarus version stays 5.99.

## Changes

| File | Change | Notes |
|------|--------|-------|
| `ide/packages/ideconfig/unleashedversion.inc` | added | `'1.0.0'` |
| `ide/packages/ideconfig/lazconf.pp` | modified | `UnleashedVersionStr` |
| `ide/packages/ideconfig/ideconfig.lpk` | modified | lists the new include |
| `ide/main.pp`, `ide/frames/window_options.pas` | modified | title bar and its preview |
| `ide/aboutfrm.pas` | modified | `Version: 1.0.0 (Lazarus 5.99)`, also in the copied text |
| `ide/initialsetupdlgs.pas` | modified | welcome caption |
| `.specify/memory/constitution.md` | modified | 1.1.0: version file, MINOR per spec, PATCH per fix |
| `CLAUDE.md` | added | makes the bug commands follow the constitution |
| `unleashed/docs/RELEASE_NOTES.md` | modified | "Unreleased" became 1.0.0; added the lag fix and versioning |
| `README.md` | modified | one line about the version |
| `test/ideintf/testunleashedversion.pas`, `test/runtests.lpr` | added test | version format |

## Tests Added or Updated

- `test/ideintf/testunleashedversion.pas::VersionIsMajorMinorPatch` — the version file holds
  `MAJOR.MINOR.PATCH`.

## Local Verification

- The new test, in a standalone FPCUnit runner: failed before the version file existed, then
  1 run, 0 errors, 0 failures.
- `./build-install.sh` with a scratch `BASE`: full Qt6 IDE build completed.
- Not done: the whole `test/runtests.lpi` suite was not built or run. The title bar and About
  dialog were not looked at.

## Deviations from Assessment

- Also changed `ide/initialsetupdlgs.pas`, so the welcome window does not call the IDE 5.99.
- Also changed `README.md`, as Principle VII requires for a visible change.

## Follow-ups

- `lazarus --version`, package state files and configuration upgrade prompts still use the
  Lazarus version, on purpose.
- The rule is not enforced automatically for manual commits.
