# Bug Assessment: the IDE shows no version of its own

- **Slug**: ide-version-not-updated
- **Created**: 2027-01-01
- **Source**: pasted text with a screenshot
- **Verdict**: valid
- **Severity**: low

## Report (verbatim or summarized)

> Our ide project arent having its version updated as image show. I think we need to put in
> constinution to update the version at every spec implementation and bug asses fixed.

The screenshot shows `v5.99` in the title bar, and "Version: 5.99" and "Revision: 5.99" in
the About dialog.

## Symptom

The version stays at 5.99 after fixes. The user expects it to advance with every implemented
spec and fixed bug.

## Reproduction

1. Build and start the IDE.
2. Read the title bar and Help > About.
3. Both show 5.99, whatever has been fixed in the fork.

## Suspected Code Paths

- `ide/packages/ideconfig/version.inc` — holds `'5.99'`, the upstream Lazarus version.
- `ide/packages/ideconfig/lazconf.pp:54` — `LazarusVersionStr` includes that file.
- `ide/main.pp:9292-9300` — title bar.
- `ide/aboutfrm.pas:189-190` — About dialog.
- `.specify/memory/constitution.md`, Principle VI — already requires SemVer for the project,
  but its `TODO(PROJECT_VERSION)` is open: no first number and no place to record it. It also
  forbids changing `version.inc` for this purpose.
- `.claude/skills/speckit-bug-fix/SKILL.md` and `speckit-bug-test/SKILL.md` — never mention
  the constitution, so the bug workflow does not apply its rules.
- `unleashed/docs/RELEASE_NOTES.md` — has only "Unreleased". Commit `5ecfb4e4c8` (hint lag
  fix) added no entry, although Principle VII requires one.

## Root Cause Hypothesis

The project has no version of its own. The number shown is the upstream one and is meant to
stay. The constitution's versioning rule cannot be followed until the open TODO is decided,
and the bug commands do not read it. Confidence: high. Why "Revision" also reads 5.99 was
not traced.

## Proposed Remediation

**Preferred**:

1. Amend the constitution to 1.1.0. Record the project version in a new file,
   `ide/packages/ideconfig/unleashedversion.inc`. Every implemented spec raises MINOR and
   every fixed bug raises PATCH; an incompatible change raises MAJOR. The change that does
   the work also raises the version and moves its release note under that number. Add this
   to the quality gates.
2. Show the project version in the title bar and About dialog. Keep the Lazarus version
   visible in About.
3. Make the rule apply to the workflows: add a `CLAUDE.md` that requires following the
   constitution, including in the bug commands.
4. Add the missing release note for the hint lag fix.

**Alternatives**:
- Raise the version only at a release, grouping changes. Fewer merge conflicts on the version
  file, but builds between releases look alike.
- Edit `version.inc`. Smallest change, but it breaks Principle VI, conflicts with upstream
  merges, and changes what packages and configuration checks compare against.

**Files likely to change**:
- `.specify/memory/constitution.md`
- `ide/packages/ideconfig/unleashedversion.inc` (new)
- `ide/packages/ideconfig/lazconf.pp`
- `ide/main.pp`
- `ide/aboutfrm.pas`
- `unleashed/docs/RELEASE_NOTES.md`
- `CLAUDE.md` (new)
- A test under `test/` for the version string

**Tests to add or update**:
- FPCUnit test, written first (Principle III): the project version has the form
  `MAJOR.MINOR.PATCH`.
- Manual check of the title bar and About dialog.

## Risks & Considerations

- `LazarusVersionStr` is used for package state files, configuration upgrade prompts and
  paths. It must keep its value.
- Parallel bug branches will both change the version file and conflict at merge.
- `CLAUDE.md` guides Claude Code only; nothing enforces the rule for manual commits.

## Open Questions

- [NEEDS CLARIFICATION: first project version. Suggested: 1.0.0.]
- [NEEDS CLARIFICATION: confirm MINOR per spec and PATCH per bug fix.]
- [NEEDS CLARIFICATION: title bar shows only the project version, or both?]
