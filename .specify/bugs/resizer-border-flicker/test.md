# Bug Verification: docked form borders show green and gray at the same time

- **Slug**: resizer-border-flicker
- **Tested**: 2027-01-01
- **Assessment**: ./assessment.md
- **Fix**: ./fix.md
- **Result**: verified

## Summary

The bug no longer reproduces. The eight bars always show one color, also while the mouse moves, and
the border is green again after returning to the IDE. A first verification was partial: the border
stayed gray on return. That led to the third change in fix.md, and this report covers all three.

## Checks Performed

The IDE was built from this working tree with `build-install.sh` into a private folder. It ran in a
virtual KWin Wayland session with a copy of the settings and simulated mouse and keyboard.

| Check | Command / Action | Result | Notes |
|-------|------------------|--------|-------|
| Mouse movement, designer focused | real IDE, pointer moved over form and borders | pass | every visible bar green |
| Mouse movement, focus in another panel | real IDE | pass | every visible bar gray |
| Switch to another window | real IDE, second program opened | pass | all eight bars gray |
| Return, designer had the focus | real IDE, second program closed | pass | all eight bars green, two runs; gray before |
| Return, Code Explorer filter had the focus | real IDE, then the Delete key | pass | the filter keeps the focus, two runs; before, Delete removed the selected button |
| Repaint color | throwaway program with the real `TResizeControl` | pass | 0 wrong of 160 repaints in each of 6 rounds; run before the third change |
| New test | `TTestBrush.TestPatternOfRecreatedBitmap` | pass | fails with the original `brush.inc` |
| Regression suite | LCL tests on Qt6 `offscreen` | pass | 32 run, 9 failures; the same 9 fail with the original `brush.inc` |
| Lint / type-check | none in the project | not-run | the full IDE build succeeded |

## Output Excerpts

Share of green / gray pixels per bar in the IDE, a full pattern is 50:

```
designer focused   all eight bars 50/0
other window       all eight bars 0/50
back in the IDE    all eight bars 50/0   (before the third change: 0/50)
```

## Residual Risks

- Not checked on the reporter's desktop session.
- The 9 LCL tests that fail in every run are in the list view, page control and scroll box groups.
  They were run with the `offscreen` platform, which may be the reason.
- GTK3, Windows and X11 were not tested. `brush.inc` is shared by all of them.
- The Qt5 and Qt4 widget sets still have the focus problem in their own code.

## Recommendation

Close the bug once the rebuilt IDE behaves the same on the reporter's desktop.
