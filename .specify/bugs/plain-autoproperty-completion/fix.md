# Bug Fix: class completion expands plain auto-properties

- **Slug**: plain-autoproperty-completion
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

Class completion leaves a bare typed property unchanged in classes, objects and records when
`autoproperties` is on.

## Changes

| File | Change |
|------|--------|
| `components/codetools/codecompletiontool.pas` | `IsAutoProperty` replaces the directive-only check |
| `components/codetools/tests/testcodecompletion.pas` | three new tests, one adjusted |
| `unleashed/docs/RELEASE_NOTES.md` | entry |

## Tests Added or Updated

- `TestCompleteProperty_AutoPlain`, `_AutoPlainSealedClass`, `_AutoPlainRecord`
- `_AutoNextToClassic` now completes a property with explicit accessors.

## Local Verification

- `runtestscodetools --suite=TTestCodeCompletion`: 69 run, 0 errors, 0 failures.

## Deviations from Assessment

- None.

## Follow-ups

- None.
