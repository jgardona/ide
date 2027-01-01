# Bug Fix: formatter rejects Unleashed strings

- **Slug**: jcf-unleashed-strings
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

Interpolated and backtick strings are read as one literal, so their content is never changed.
Triple-quoted strings now work with LF line endings.

## Changes

| File | Change |
|------|--------|
| `components/jcf2/Parse/BuildTokenList.pas` | two new string tokens, triple-quote opener fixed |
| `components/jcf2/tests/samples/str_*` | samples and expected layouts |

## Tests Added or Updated

- `str_interpolated`, `str_multiline`

## Local Verification

- `components/jcf2/tests/run.sh`: all samples pass and compile.

## Deviations from Assessment

- The triple-quote fix was added (see the assessment).

## Follow-ups

- None.
