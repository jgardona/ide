# Data Model: Spartan Rebrand

| Entity | Source | Produced from it | Rule |
|--------|--------|------------------|------|
| Project version | `ide/packages/ideconfig/unleashedversion.inc` | title, About, images | `MAJOR.MINOR.PATCH` |
| Helmet art | `images/spartan/helmet.svg` | icons above 32 px, both pictures | no version number |
| Small helmet art | `images/spartan/helmet-small.svg` | icons of 32 px and less | same shape, no ornaments |
| Splash art | `images/spartan/splash.svg` | `images/splash_logo.png`, `.res`, `.xpm` | 900x600, carries the version |
| About art | `images/spartan/about.svg` | `images/splash_about.png` | 900x600, carries the version |
| Icon set | helmet art | `.ico` (16 to 256), PNG set, `.svg`, `.icns`, `ide_icon48x48.png`, `images/windows/win_main.ico` (main window) | same names and sizes as today |

Approved on 2027-01-01, following a reference picture from the maintainer: dark bronze with gold
trim, red enamel and a red crest. Base palette: deep red `#8B0F14`, crimson `#C1121F`, gold `#D4AF37`, light gold `#F2D479`, and a near
black `#1A0A0A` for contrast. White text on the reds.

The About dialog draws its version labels over the lower right of the splash picture, so that
area stays plain. The number drawn in the art goes in the lower left.
