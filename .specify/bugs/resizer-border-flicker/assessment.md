# Bug Assessment: docked form borders show green and gray at the same time

- **Slug**: resizer-border-flicker
- **Created**: 2027-01-01
- **Source**: pasted text and a screenshot
- **Verdict**: valid
- **Severity**: low

## Report (verbatim or summarized)

> In ide, the borders colors are flickering. In a light theme, this borders are green, but some
> stays gray somtimes im working on ide. It happens in forms on wayland.

The screenshot shows a docked form with the lower left and bottom left border segments green and
the other segments gray. The compiled program (`Form1`) is open in front of the IDE.

## Symptom

The border around a docked form is eight separate bars. Some show the active color (green) while
others show the inactive color (gray). All eight should always show the same state.

## Reproduction

Derived from the code and the screenshot, not run during this assessment.

1. Open a form in the docked designer and click it, so the border turns green.
2. Activate another window, for example by running the program.
3. Cause part of the designer to repaint, for example by covering and uncovering it or by changing
   the form. The repainted bars turn gray and the others stay green.
4. Return to the IDE. Bars that turned gray can stay gray although the designer has focus again.

[NEEDS CLARIFICATION: which action triggers it most often for the reporter.]

## Suspected Code Paths

- `components/dockedformeditor/source/dockedresizecontrol.pas:277`, `ResizeBarPaint`: each bar
  picks green or gray from `IsFocused` at the moment it is painted.
- `components/dockedformeditor/source/dockedresizecontrol.pas:464`, `IsFocused`: reads the live
  widget focus of the hidden edit `FFakeFocusControl`.
- `components/dockedformeditor/source/dockedresizecontrol.pas:404`: only `OnEnter` and `OnExit` of
  that edit trigger a repaint of the bars on a focus change.
- `lcl/include/customform.inc:2471`, `SetFocusedControl`: sends `CM_ENTER` / `CM_EXIT` only when
  focus moves to a different control of the form.
- `lcl/include/wincontrol.inc:5498`: `LM_KILLFOCUS` does not send `CM_EXIT`.
- `lcl/interfaces/qt6/qtwinapi.inc:3033`, `GetFocus`: uses `QApplication_focusWidget`, which is
  empty while no window of the application is active.

## Root Cause Hypothesis

The painted color and the repaint trigger follow different definitions of focus. When the IDE
window is deactivated, `Focused` becomes false, but the edit is still the form's active control, so
`OnExit` does not fire and the bars are not repainted. Any later partial repaint turns only the
affected bars gray. On return the same control gets focus again, so `OnEnter` does not fire either
and gray bars can stay gray.

Confidence: high for the missing repaint, from reading the code. Medium that it explains every
case the reporter sees, since it was not reproduced. Nothing in this path is specific to Wayland;
Wayland may only change when partial repaints happen.

The focus colors date from `bbd42008dc`. `91fc9a54e1` changed the inactive color only.

## Proposed Remediation

**Preferred**: make the repaint follow the same focus the paint code reads. Replace the plain
`TEdit` used for `FFakeFocusControl` with a small private descendant that handles `LM_SETFOCUS` and
`LM_KILLFOCUS`, calls `inherited`, and notifies `TResizeControl`. The control then stores the active
state in one field and invalidates all eight bars when it changes. `ResizeBarPaint` reads that field
instead of `IsFocused`, so bars painted at different times cannot disagree.

Keep `OnEnter` / `OnExit` as additional triggers for the same update: `TWinControl.WndProc` drops
`LM_KILLFOCUS` while `csFocusing` is set.

**Alternatives**:
- Always paint the border green. Simplest, but removes the focus indication.
- Update the bars from application activate / deactivate handlers. Misses a switch between two
  IDE windows unless form activation is handled too.

**Files likely to change**:
- `components/dockedformeditor/source/dockedresizecontrol.pas`

**Tests to add or update**:
- No tests exist in `components/dockedformeditor`. Check by hand on Qt6 under Wayland: switch to
  another application and back, run the program, move focus to the Object Inspector and the source
  editor, resize the form. All eight bars must match each time.
- Repeat once on X11 or GTK3 if available.

## Risks & Considerations

- After the fix the whole border turns gray when the designer loses focus. That is the existing
  design, but it will be more visible than today.
- Use `Invalidate`, not `Repaint`, in the focus handlers, to avoid painting in the middle of a focus
  change.
- The handlers can run during destruction; skip them when `csDestroying` is set.

## Open Questions

- [NEEDS CLARIFICATION: should the border turn gray when the designer loses focus, or stay green?
  The proposal keeps the gray.]
