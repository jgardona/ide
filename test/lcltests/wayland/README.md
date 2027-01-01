# Wayland popup test

Checks the Qt6 windows that have to appear at the caret on native Wayland: the completion list
and hint windows. It runs in a private, invisible KWin, so it needs `kwin_wayland` and
`dbus-run-session`.

Build `waylandpopup.lpr` with `LCL` and `SynEdit` compiled for Qt6, then run:

```sh
./run.sh ./waylandpopup
```

The exit status is 0 when every check passes. Real typing and clicking are not simulated.
