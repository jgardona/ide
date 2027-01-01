# Bug Assessment: lag while resizing components in the form designer

- **Slug**: components-resize-lag
- **Created**: 2027-01-01
- **Source**: pasted text with a screenshot
- **Verdict**: valid
- **Severity**: medium

## Report (verbatim or summarized)

> When resizing components we have a leg thats happens every time. I dont know if it happens only on wayland.

The screenshot shows a `TComboBox` selected in the docked form designer, with arrows
pointing at the control and its grabbers. "leg" is read as "lag".

## Symptom

Dragging a grabber to resize a component lags behind the pointer. The outline and the
control should follow the pointer.

## Reproduction

1. Open a form in the docked designer (IDE built with Qt6).
2. Drop a `TComboBox` and select it.
3. Drag one of its grabbers.

- [NEEDS CLARIFICATION: does it also happen when moving a component, not only resizing?]
- User test (2027-01-01): the lag happens only on Wayland.
- User test (2027-01-01): with "Show designer hints" off, the lag does not happen.
- [NEEDS CLARIFICATION: did it happen before commit `ef1a42fc86` (2027-01-01)?]

Environment seen on this machine: Plasma on Wayland, Qt6 using the `libqwayland.so`
platform plugin, installed IDE built 2027-01-01 16:24 and containing `ef1a42fc86`.
The user reproduced it; it was not reproduced or timed by the assessor, so the cause is
from code reading only.

## Suspected Code Paths

Per mouse move while resizing, `designer/designer.pp:2749-2820` runs `SizeSelection`,
`DoModified`, `PaintFormNow` and then `HintTimer`.

- `designer/designer.pp:2819` — `HintTimer(Self)` is called synchronously on every move
  once `dfHasSized` is set and designer hints are on (default, `ide/envguioptions.pas:1117`).
- `designer/designer.pp:4380` — `HintTimer` shows `W x H`, so the caption changes on
  nearly every resize step.
- `lcl/include/hintwindow.inc:239` — `THintWindow.ActivateHint` calls `Hide` when the
  caption changes, then shows again.
- `lcl/interfaces/qt6/qtwsforms.pp` (`AttachAsWaylandPopup`, added by `ef1a42fc86`) — on
  Wayland every show sets the popup parent and window flags on the hint window.
- `designer/designer.pp:3817` — `PaintFormNow` asks for `RDW_UPDATENOW`, but
  `lcl/interfaces/qt6/qtwinapi.inc:5602` only calls `QWidget_update` (queued). The
  following `DrawDesignerItems` returns at once because `lcCanDrawOutsideOnPaint` is
  `NO` on Qt6 (`lcl/interfaces/qt6/qtobject.inc:1318`).
- `components/dockedformeditor/source/dockedresizecontrol.pas:367` — same assumption
  about `RDW_UPDATENOW` when sizing the form itself.
- `designer/controlselection.pp:1195` — `UpdateBounds` calls `OnPropertiesChanged`,
  which refreshes the Object Inspector (`ide/main.pp:10132`). Runs per move; cost not
  measured.

## Root Cause Hypothesis

Two candidates, neither measured.

1. **Size hint popup (Wayland only), confidence high. Confirmed trigger.** Each move hides the hint
   and maps a new popup surface. That is much more work than moving a window, and it
   happens in the mouse handler. Turning hints off removes the lag. That the popup
   re-creation is the costly step is still from code reading.
2. **Queued repaint (any Qt6 session), confidence low.** X11 does not lag, so this cannot
   explain it alone. Commit `3d057baeef`
   added `PaintFormNow` so paints would not wait behind mouse events. On Qt6 it has no
   immediate effect, so the designer can trail the pointer.

Qt documents mouse-move compression as on by default on both X11 and Wayland, so event
flooding alone is not a reason to expect a Wayland-only problem.

## Proposed Remediation

**Preferred**: keep one hint window mapped during a drag. In
`THintWindow.ActivateHint` or `TDesigner.HintTimer`, change the caption and bounds
without hiding, and on Wayland reposition the popup without resetting its flags. Check
that a mapped popup can be moved; if it cannot, show the size hint only at a fixed
place or only after the pointer rests (restart `FHintTimer` instead of calling it).

Workaround until then: turn off Tools > Options > Form Editor > "Show designer hints".

**Alternatives**:
- Skip the size hint on Wayland. Simple, loses the feedback.

**Files likely to change** (depending on the result):
- `designer/designer.pp`
- `lcl/interfaces/qt6/qtwsforms.pp`
- `lcl/interfaces/qt6/qtwinapi.inc`
- `lcl/include/hintwindow.inc`

**Tests to add or update**:
- Manual check: resize and move on Wayland and xcb, hints on and off.
- For a widgetset change, a small program under `test/lcltests/` that counts paints
  after `RedrawWindow(..., RDW_UPDATENOW)`.

## Risks & Considerations

- A synchronous repaint per move costs more on large forms and can add lag.
- A change in `RedrawWindow` or `THintWindow` affects all Qt6 applications, not only
  the IDE.
- The GTK and Windows designers must keep their current behavior.

## Open Questions

- The two open items under Reproduction.
