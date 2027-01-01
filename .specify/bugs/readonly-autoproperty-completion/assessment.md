# Bug Assessment: class completion breaks auto-properties with readonly

- **Slug**: readonly-autoproperty-completion
- **Created**: 2027-01-01
- **Source**: pasted text and two screenshots
- **Verdict**: valid
- **Severity**: medium

## Report (verbatim or summarized)

> Class completion (Ctrl+Shift+C) breaks auto-properties with readonly
> Input: property tag: string; readonly;
> Result: property tag: string read Ftag write Settag; readonly; (plus Ftag and Settag), which
> does not compile.
> Expected: the declaration is left unchanged.

The screenshots show the property inside `TDispositivo = class abstract`. After completion the
class has `private` (`Ftag`, `Settag`) and `published` sections, `Settag` has a body, and the
compiler reports three errors on the property line.

## Symptom

Class completion treats an auto-property marked `readonly` as an incomplete classic property and
adds `read`, `write`, a field and a setter. The result does not compile. The declaration should be
left unchanged.

## Reproduction

1. In a unit in Unleashed mode, declare `TDispositivo = class abstract` containing only
   `property tag: string; readonly;`.
2. Place the cursor in the class and press Ctrl+Shift+C.
3. Compile.

Not run during this assessment. The result is taken from the screenshots and matches the code.

## Suspected Code Paths

All in `components/codetools/`.

- `codecompletiontool.pas`, `TCodeCompletionCodeTool.CompleteProperty` (line 7497) — parses the
  specifiers, stops at the first `;`, then always calls `CompleteReadSpecifier` and
  `CompleteWriteSpecifier`. It has no notion of auto-properties.
- `codecompletiontool.pas`, `ReadOptionalSpecifiers` (line 7703) — the loop that stops at that `;`.
- `pascalparsertool.pas:2988` — the parser already accepts the trailing `readonly;` / `writeonly;`
  when `cmsAutoProperties` is on, so the directive is inside the property node.
- `identcompletiontool.pas:1271` — `AddAutoPropertyBackingFields`, existing detection of
  accessor-less properties.

## Root Cause Hypothesis

Commit `3ce4024024` taught the parser the `autoproperties` syntax, but `CompleteProperty` was not
updated. It sees a property with a type and no `read` or `write`, and completes it. The text is
inserted after the type, which leaves `readonly;` behind an explicit `write` specifier.
Confidence: high.

The `published` error is a consequence of the same edit: completion inserted a `private` section
above the property and had to reopen the original default visibility.

## Proposed Remediation

**Preferred**: in `CompleteProperty`, after reading the specifiers and before completing them,
return early (`Result:=true`, no change) when all of these hold:

- `cmsAutoProperties` is in `Scanner.CompilerModeSwitches`;
- the property has no `read` and no `write`;
- the atom after the declaration's `;` is `readonly` or `writeonly`.

This fixes the reported case and keeps the current behavior everywhere else.

**Alternatives**:

- Skip every accessor-less property when `autoproperties` is on. Simpler and consistent with
  `AddAutoPropertyBackingFields`, but Ctrl+Shift+C could no longer expand `property X: T;` into a
  field and setter in Unleashed mode.

**Files likely to change**:

- `components/codetools/codecompletiontool.pas`
- `components/codetools/tests/testcodecompletion.pas`
- `unleashed/docs/RELEASE_NOTES.md` (new, required by the constitution)

**Tests to add or update** (written first, seen to fail):

- `{$mode unleashed}`, `property Tag: string; readonly;` stays unchanged.
- The same for `writeonly`.
- An accessor-less `readonly` property next to a classic incomplete property: only the classic one
  is completed.
- In `{$mode objfpc}`, `property Wing: string;` is still completed (covered by the existing
  property tests).

## Risks & Considerations

- `CompilerModeSwitches` is the scanner's state, not the state at the property's position. The
  parser and identifier completion already rely on it the same way.
- `codecompletiontool.pas` is an upstream Lazarus file: keep the edit small and keep its mode.

## Open Questions

- [NEEDS CLARIFICATION: should a plain `property X: T;` in Unleashed mode also be left unchanged?
  It is a valid auto-property, but completion currently expands it.]
- Related, found by reading the code and not run: an auto-property with an initializer
  (`property X: Integer = 5;`) should make `ReadOptionalSpecifiers` raise "; expected but =
  found", which would abort class completion. Decide whether the fix covers it.
