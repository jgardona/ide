# Bug Verification: formatter rejects Unleashed statements

- **Slug**: jcf-unleashed-statements
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: partial

## Summary

All samples format, compile and keep their code. Not yet tried from the IDE.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| New tests | `components/jcf2/tests/run.sh` | pass | new samples failed before |
| Layout | expected files for `match` and `lock` | pass | default settings |
| In the IDE | format a unit | not-run | needs the GUI |

## Residual Risks

- Expression forms of `match` are accepted but laid out like `case` expressions, which is rough.
- The new rules also apply outside Unleashed mode; they are decided by the following tokens.

## Recommendation

Try the formatter on real units in the rebuilt IDE.
