# Bug Verification: lag while resizing components on Wayland

- **Slug**: components-resize-lag
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: verified

## Summary

The user rebuilt the IDE and reports that resizing with designer hints on now works. The
protocol probe and a compile of the changed unit pass.

## Checks Performed

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| Reproduction (post-fix) | User resized with "Show designer hints" on | pass | Reported by the user ("it worked"); not observed or timed by the assistant |
| Installed build contains the fix | `cmp` of `designer.pp`, file times | pass | Source identical; IDE binary built 17:44, after the source copy |
| Hint update protocol | Probe program in a private KWin | pass | In place: popup kept and repositioned; old way: destroyed and recreated |
| Compile changed unit | `fpc` on `designer.pp` against installed Qt6 units | pass | 4551 lines compiled |
| Whitespace check | `git diff --check` | pass | |
| New / updated tests | none | not-run | The fix added no tests |
| Regression suite | `test/lcltests/wayland/run.sh` | skipped | Covers the widgetset and SynEdit, which the fix does not change |

## Output Excerpts

```
rehint:   new=1 destroyed=1 repositioned=0
inplace:  new=0 destroyed=0 repositioned=2
inplace2: new=0 destroyed=0 repositioned=2
```

The probe repeats the calls the fix makes; it does not run `TDesigner.HintTimer` itself.

## Residual Risks

- Moving components and X11 were not reported as tested; both use the changed code.
- Windows and GTK were not tried.
- No automated test guards against the hint being hidden again during a drag.

## Recommendation

Close the bug. A short check of moving a component, and of resizing on X11, would cover
the remaining shared path.
