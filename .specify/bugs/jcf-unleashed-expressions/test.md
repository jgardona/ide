# Bug Verification: formatter rejects Unleashed expressions

- **Slug**: jcf-unleashed-expressions
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: partial

## Summary

All samples format, compile and keep their code. Not yet tried from the IDE.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| New tests | `components/jcf2/tests/run.sh` | pass | 3 of 4 samples failed before |
| In the IDE | format a unit | not-run | needs the GUI |

## Residual Risks

- Layout was reviewed by eye, not fixed by expected files.

## Recommendation

Try the formatter on real units in the rebuilt IDE.
