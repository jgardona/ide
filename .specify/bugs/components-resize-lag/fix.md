# Bug Fix: lag while resizing components on Wayland

- **Slug**: components-resize-lag
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

While dragging, the designer now updates the visible size/position hint in place. Before,
each text change hid and reshowed it, which on Wayland destroyed and created a popup on
every mouse move.

## Changes

| File | Change | Notes |
|------|--------|-------|
| `designer/designer.pp` | modified | `TDesigner.HintTimer`: during a drag, set the caption and invalidate before `ActivateHint`, so it does not call `Hide` |

The change also applies to moving components and to other widgetsets, which share this path.

## Tests Added or Updated

None in the repository. The assessment asks for a manual check; no widgetset code changed.

## Local Verification

- Probe program in a private KWin (Qt 6.12.1), reading the Wayland protocol log, for one
  hint update:
  - before (`ActivateHint` with new text): 1 popup destroyed, 1 created
  - after (same calls as the fix): 0 destroyed, 0 created, 2 `xdg_popup.reposition`
- `designer.pp` compiles against the installed Qt6 IDE units (output kept outside the
  repository).
- Not done: the IDE was not rebuilt or run, and the lag itself was not timed.

## Deviations from Assessment

None. Of the two places the assessment named, only `TDesigner.HintTimer` was changed;
`THintWindow` and the Qt6 widgetset did not need it.

## Follow-ups

- Rebuild with `./build-install.sh` (IDE closed) and resize and move components with
  "Show designer hints" on, on Wayland and on X11.
- `PaintFormNow` still relies on `RDW_UPDATENOW`, which Qt6 ignores. Not part of this bug.
