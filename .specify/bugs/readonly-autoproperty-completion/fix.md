# Bug Fix: class completion breaks auto-properties with readonly

- **Slug**: readonly-autoproperty-completion
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

`CompleteProperty` now leaves an auto-property unchanged when it has a `readonly` or `writeonly`
directive or an initializer. A plain `property X: T;` is completed as before.

## Changes

| File | Change | Notes |
|------|--------|-------|
| `components/codetools/codecompletiontool.pas` | modified | two checks in `CompleteProperty` |
| `components/codetools/tests/testcodecompletion.pas` | added tests | five tests and a helper |
| `unleashed/docs/RELEASE_NOTES.md` | added | "Unreleased" entry |

## Tests Added or Updated

- `TestCompleteProperty_AutoReadOnly`, `TestCompleteProperty_AutoWriteOnly` - unchanged.
- `TestCompleteProperty_AutoInitializer`, `TestCompleteProperty_AutoInitializerReadOnly` -
  unchanged, no parse error.
- `TestCompleteProperty_AutoNextToClassic` - only the property without a directive is completed.

## Local Verification

- Test runner built from `runtestscodetools.lpr` with stock FPC 3.2.4, output outside the tree.
- `--suite=TTestCodeCompletion` before the fix: 66 run, the 5 new tests failed. After: 66 pass.
- `--all` after: 449 run, 15 errors, 18 failures. Unmodified HEAD: 444 run, 15 errors, 18
  failures. The failing test names are identical.
- Later, with the Unleashed compiler (7ee44ab): the completion suite passes (66 of 66) and the IDE
  builds for Qt6 from a copy of the working tree.
- Not run: trying Ctrl+Shift+C in the IDE.

## Deviations from Assessment

- The initializer case was added to the scope at the user's request. The test run confirmed the
  error the assessment had inferred from the code.

## Follow-ups

- Rebuild the installed IDE and repeat the reported steps.
- The 33 codetools tests that already fail at HEAD are worth a separate look.
