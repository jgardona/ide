# Bug Fix: formatter rejects auto-property modifiers and initializers

- **Slug**: jcf-auto-properties
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

The parser accepts `= value` after a property type and `; readonly;` / `; writeonly;`.

## Changes

| File | Change | Notes |
|------|--------|-------|
| `components/jcf2/Parse/BuildParseTree.pas` | modified | `RecogniseProperty`, `RecognisePropertyDirectives` |
| `components/jcf2/tests/` | added | test program, `run.sh`, four samples |
| `unleashed/docs/RELEASE_NOTES.md` | modified | entry under "Unreleased" |

## Tests Added or Updated

- `samples/prop_*.pas` - each form, and a field named `readonly`.

## Local Verification

- `components/jcf2/tests/run.sh`: before, 3 of 4 failed; after, all pass and compile.

## Deviations from Assessment

- The test program is a plain console program rather than FPCUnit: it is driven by sample files,
  and `run.sh` also compiles them with the Unleashed compiler.

## Follow-ups

- None.
