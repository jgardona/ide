# Bug Verification: formatter rejects auto-property modifiers and initializers

- **Slug**: jcf-auto-properties
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: partial

## Summary

The reported unit now formats. Not yet tried from the IDE menu.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| Reproduction (post-fix) | reported unit through `TConverter` | pass | user's format settings |
| New tests | `components/jcf2/tests/run.sh` | pass | 4 samples |
| Compile | Unleashed compiler, samples and output | pass | |
| In the IDE | format the unit | not-run | needs the GUI |

## Residual Risks

- The new syntax is also accepted outside Unleashed mode.

## Recommendation

Format the unit in the rebuilt IDE.
