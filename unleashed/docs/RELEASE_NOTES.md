# Spartan - Release Notes

## 1.2.0

### Spartan

- The application icon is easier to see at small sizes: at 48 pixels and less it is now a flat,
  gold yellow helmet with a red crest. Larger icons and pictures keep the detailed helmet.

## 1.1.0

### Spartan

- The IDE is now called Spartan. It is based on Lazarus and Unleashed Pascal, which the About
  dialog and the README credit. Component and package names are unchanged.
- New artwork: a Corinthian helmet on the start-up and About picture, which also shows the
  version, and on the application and window icons.
- The application identifies itself to the desktop as `spartan`. `build-install.sh` adds a
  desktop entry for it; `DESKTOP=0` skips that.

## 1.0.0

### Versioning

- The IDE has its own version, separate from the Lazarus version it is based on. It is shown in
  the title bar and in Help > About, which also shows the Lazarus version.

### Documentation

- The README explains how to build and install the IDE from source on Linux, with Qt6 or GTK3.
- `build-install.sh` builds the working tree and installs it into a self-contained folder.

### Fixed

- Qt6 on native Wayland: resizing or moving a component in the form designer no longer lags
  while designer hints are shown.
- The code formatter accepts auto-properties with `readonly;`, `writeonly;` or an initial value.
- The code formatter accepts `defer`, `match`, `for ... step`, `lock` and `trylock`.
- The code formatter accepts `autofree`, `async`, `await`, `sync`, `future of T`, `var` arguments
  declared at the call and `with var`.
- The code formatter accepts interpolated and backtick strings, and triple-quoted strings in files
  with LF line endings.
- Qt6 on native Wayland: the completion list opens at the caret instead of in the middle of the
  screen, and hint windows are shown where they were asked for.
- Class completion (Ctrl+Shift+C) no longer adds `read` and `write` accessors to auto-properties
  marked `readonly;` or `writeonly;`.
- Class completion also leaves a plain `property X: T;` unchanged in modes with
  auto-properties. Write the accessor names to have them generated.
- Class completion no longer fails with `expected ;, but = found` on an auto-property with an
  initializer, such as `property X: Integer = 5;`.
- The border around a docked form no longer shows green and gray at the same time. It is green
  while the designer has the focus and gray otherwise.
- LCL: a brush with a bitmap pattern no longer paints the pixels of an earlier, freed bitmap.
- Qt6: returning to the IDE window keeps the focus where it was. A docked form no longer takes it, so
  a key such as Delete typed in another panel does not change the form.
