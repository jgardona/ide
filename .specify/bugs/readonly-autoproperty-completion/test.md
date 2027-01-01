# Bug Verification: class completion breaks auto-properties with readonly

- **Slug**: readonly-autoproperty-completion
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: verified

## Summary

The reported unit is rewritten without the fix and left unchanged with it, and no regressions were
found. The user confirmed the fix with Ctrl+Shift+C in the rebuilt IDE.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| Reproduction (post-fix), automated | reported unit through `CompleteCode` | pass | fails on HEAD |
| Reproduction (post-fix), in the IDE | Ctrl+Shift+C | pass | by the user, with a screenshot |
| New / updated tests | `--suite=TTestCodeCompletion` | pass | 5 new tests fail on HEAD |
| Regression suite | `--all`, fixed and unfixed | pass | no failure appears only with the fix |
| Compile | Unleashed compiler 7ee44ab | pass | test runner |
| Installed IDE | `ldd`, source comparison | pass | Qt6, installed source has the fix |

## Output Excerpts

Throwaway copies in a scratch directory. Each has one extra test holding the reported unit, so the
totals are one higher than in the repository.

- Reported unit, fixed: 1 run, 0 failures.
- Reported unit, unfixed: 1 failure, `expected: < property tag: string; readonly;> but was: <  private>`.
- `--all`, fixed: 450 run, 15 errors, 18 failures besides the extra test's first, wrong version.
- `--all`, unfixed: 450 run, 15 errors, 24 failures: the same ones plus the 5 new tests.

The first version of the extra test omitted the `{ TDispositivo }` comment that class completion
adds, so it failed on both trees. The corrected version gives the two results above.

## Residual Risks

- In the IDE the property was tried in `TForm1`, next to a method that completion did expand.
  Initializers and `writeonly` are covered by automated tests only.
- 33 codetools tests fail with and without the fix (15 errors, 18 failures).
- Only Linux was tested.
- A plain `property X: T;` is still expanded, as decided.

## Recommendation

Close the bug: verified end to end for the reported case.
