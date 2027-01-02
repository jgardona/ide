# Research: Cartoon Small Icon

## Artwork

- **Decision**: proposal D.
- **Rationale**: chosen by the maintainer. It keeps today's shape and is much brighter.
- **Alternatives considered**: A (bold profile), B (front face), C (red badge), all with thicker
  outlines and larger shapes. See [concepts/comparison.png](concepts/comparison.png).
- **Accepted limit**: at 16 pixels the face opening and nose guard mostly disappear, so SC-001 is
  only partly met there. A thin gap stays between crest and helmet.

## Sizes that use the simple drawing

- **Decision**: 48 pixels and less.
- **Rationale**: these are the sizes of menus, taskbars and title bars.
- **Alternatives considered**: 32 and less (previous value, leaves the 48 pixel menu icon hard
  to see); every size (drops the detailed helmet where it reads well).
- **Accepted limit**: a high-density display that asks for 64 pixels or more shows the detailed
  helmet, as does the scalable `images/icons/lazarus.svg`.

## Program resource files

- **Decision**: replace only the icon entries in `ide/lazarus.res` and `ide/startlazarus.res`.
- **Rationale**: `brandimages` does not write them, and version and manifest entries stay as
  they were.
- **Alternatives considered**: letting an IDE build write them again (not tried).
- **Follow-up**: this was done with a temporary script, so the next art change has no repeatable
  step for these two files. It is worth adding to `brandimages` in a separate change.
