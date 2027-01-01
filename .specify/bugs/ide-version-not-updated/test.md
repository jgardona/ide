# Bug Verification: the IDE shows no version of its own

- **Slug**: ide-version-not-updated
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: verified

## Summary

The title bar and About dialog show 1.0.0 and the new test passes. Some unrelated suites did
not pass (see below).

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| Title bar (post-fix) | Scratch build started in a private KWin; title read from the Wayland log | pass | `... Unleashed Pascal IDE v1.0.0` |
| About dialog (post-fix) | Help > About, by the user | pass | Screenshot: `Version: 1.0.0 (Lazarus 5.99)`, build 18:16 |
| Installed IDE | Version file and build time under `~/Bin/pascal/lazarus` | pass | `'1.0.0'`, built 18:02; the user's screenshot shows `v1.0.0` in the title |
| New test | `runtests --suite=TTestUnleashedVersion` | pass | 1 run, 0 errors, 0 failures |
| Test runner build | `lazbuild test/runtests.lpi` | pass | |
| Full suite | `runtests --all` | not-run | Stopped at the 300 s limit; lazbuild reported missing package files |
| Suites one by one | `runtests --suite=<name>` | fail | See below |
| Rule for future changes | Constitution 1.1.0 and `CLAUDE.md` | not-run | Only shows on the next spec or bug fix |

## Output Excerpts

```
set_title("project1 Default - Unleashed Pascal IDE v1.0.0")
```

Suites that did not pass:

- `TTestLazUTF8`: 1 error
- `TTestPreferredSize`: 1 failure
- `TGraphUtilTest`: 1 failure
- `TTestListView`: no result within 60 s
- `Projects`, `Packages`: every test failed (172 and 169)

These exercise LazUtils, the LCL and lazbuild builds, not the title bar, About dialog or
version file that the fix changes. They were not run without the fix, so that they predate
it is an inference.

## Residual Risks

- The copied About text, the welcome window and the Window options preview were not looked at.
- About still shows `Revision: 5.99`, as it did before the fix.
- Only Linux with Qt6 was built.

## Recommendation

Close the bug. The failing suites are worth a separate look.
