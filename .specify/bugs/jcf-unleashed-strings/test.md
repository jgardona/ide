# Bug Verification: formatter rejects Unleashed strings

- **Slug**: jcf-unleashed-strings
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: partial

## Summary

The samples format with their literals unchanged. Not yet tried from the IDE.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| New tests | `components/jcf2/tests/run.sh` | pass | both failed before |
| In the IDE | format a unit | not-run | needs the GUI |

## Residual Risks

- Line-breaking settings were only tried with the repository's default configuration.

## Recommendation

Try the formatter on real units in the rebuilt IDE.
