# Bug Fix: docked form borders show green and gray at the same time

- **Slug**: resizer-border-flicker
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

There were three causes. Each was found because the fix before it did not solve everything in the IDE.

1. Missing repaint on a focus change. All eight border bars now take their color from one stored focus state and repaint together when it
changes, also when the IDE window is activated or deactivated. Decision by the user: keep the focus
cue, green with focus and gray without.
2. Wrong brush. The bars rebuild their pattern bitmaps on every paint (since `91fc9a54e1`), and the
   LCL cached pattern brushes by bitmap handle. A new bitmap with the handle of a freed one got the
   old brush, so any repaint, for example on mouse movement, could show the wrong color. Pattern
   brushes are no longer cached.
3. Focus taken by the form. When the IDE window is activated, Qt sends the event to every widget in
   it, and the Qt6 design widget of the docked form answered with `setFocus`. The border stayed gray,
   and the form received keys meant for the control that had the focus before. The design widget now
   takes the focus only when the form is a window of its own.

## Changes

| File | Change |
|------|--------|
| `components/dockedformeditor/source/dockedresizecontrol.pas` | `TFakeFocusEdit` reports `LM_SETFOCUS` / `LM_KILLFOCUS`; `FBarsActive` holds the state; `UpdateBarsActive` refreshes all bars |
| `lcl/include/brush.inc` | `TBrush.ReferenceNeeded` creates pattern brushes without the cache |
| `lcl/interfaces/qt6/qtwidgets.pas` | `TQtDesignWidget.EventFilter` calls `setFocus` only without a parent |
| `test/lcltests/testbrush.pas` | new test, registered in `test/testunits.pas` and `test/runtestsgui.lpi` |
| `unleashed/docs/RELEASE_NOTES.md` | three entries |

## Tests Added or Updated

- `TTestBrush.TestPatternOfRecreatedBitmap`: a recreated bitmap paints its own pixels. Fails before
  the brush change, passes after it.
- None for the first and third cause; they need a running IDE. See test.md for the scripted check.

## Local Verification

- The package sources compile with the installed FPC for Qt6: no errors.
- A throwaway program with the real `TResizeControl`, run on Qt6 with the `offscreen` platform,
  recorded the color each bar last painted (`G` green, `-` gray):

  | Step | Before | After |
  |------|--------|-------|
  | designer focused | `GGGGGGGG` | `GGGGGGGG` |
  | other window active | `GGGGGGGG` | `--------` |
  | two bars repainted while away | `--GGGGGG` | `--------` |
  | back to designer | `--GGGGGG` | `GGGGGGGG` |
  | focus in another control | `--------` | `--------` |
  | designer focused again | `GGGGGGGG` | `GGGGGGGG` |

- Freeing the control with an update pending does not crash.
- A second program read the texture of the brush that really paints, over 160 repaints per state, in
  a virtual KWin Wayland session. Wrong color before the brush change: 133 to 136 with focus, 24 to
  27 without. After: 0. The result was the same with the `offscreen` platform.
- LCL tests for brush, pen, graphutil and lazcanvas on Qt6: 13 run, 0 failures.
- The full IDE with all changes was checked on virtual Wayland, see test.md. Not checked: other widget
  sets.

## Deviations from Assessment

- The assessment missed the second cause. It was found after the user reported that the flicker
  remained. The scope grew to `lcl/include/brush.inc`, which is shared by all LCL programs.
- The third cause was found during verification. The scope grew to `lcl/interfaces/qt6/qtwidgets.pas`.
- The state is updated through `Application.QueueAsyncCall`, after the focus change has settled,
  instead of directly in the message handlers.
- The release notes were not in the assessment's file list.

## Follow-ups

- Rebuild the IDE and check the border by hand on Wayland.
- `lcl/interfaces/qt5` and `lcl/interfaces/qt` have the same `setFocus` and were not changed or tested.
