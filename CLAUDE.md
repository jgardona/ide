# Spartan

Read and follow [the constitution](.specify/memory/constitution.md) for every change, including
the `speckit-bug-*` commands, which do not load it themselves.

Before a spec implementation or a bug fix is done:

- raise the version in `ide/packages/ideconfig/unleashedversion.inc`: MINOR for a spec, PATCH
  for a bug fix;
- add the release note under that number in `unleashed/docs/RELEASE_NOTES.md`;
- generate the start-up and About pictures again and check them:

  ```sh
  mkdir units && fpc -FUunits -FE. <repo>/tools/brandimages/brandimages.lpr   # in a scratch folder
  brandimages --root=<repo>
  brandimages --root=<repo> --check
  ```

  It needs `rsvg-convert`, `magick` and `lazres`. Add `--icons` only when the art changes.

Do not change `ide/packages/ideconfig/version.inc`; it is the upstream Lazarus version.
