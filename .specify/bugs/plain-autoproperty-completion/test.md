# Bug Verification: class completion expands plain auto-properties

- **Slug**: plain-autoproperty-completion
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: partial

## Summary

The automated reproduction no longer happens. Not yet tried in the IDE.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| New tests | `--suite=TTestCodeCompletion` | pass | 3 failed before the fix |
| Regression suite | same | pass | 69 tests |
| In the IDE | Ctrl+Shift+C | not-run | needs the rebuilt IDE |

## Residual Risks

- Only the class completion suite of codetools was run.

## Recommendation

Rebuild the IDE and repeat the reproduction.
