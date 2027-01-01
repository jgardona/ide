# Contract: brandimages

```text
brandimages [--root=<repo>] [--icons] [--check]
```

| Option | Effect |
|--------|--------|
| none | render both versioned images and their `.res` and `.xpm` |
| `--icons` | also render the icon set |
| `--check` | write nothing; report whether the images match the version |

Version: read from `unleashedversion.inc`, never passed as an argument.

Exit status: 0 success or up to date; 1 stale (`--check`); 2 missing tool, source file or
unreadable version, with the name of what is missing. On failure no output file is changed.
