# Bug Fix: formatter rejects Unleashed expressions

- **Slug**: jcf-unleashed-expressions
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

The parser handles `autofree`, `async` (call, block, statement), `await`, `sync`, `future of T`,
`var` arguments declared at the call and `with var x := ... do`.

## Changes

| File | Change |
|------|--------|
| `components/jcf2/Parse/BuildParseTree.pas` | new rules for the constructs above |
| `components/jcf2/tests/samples/expr_*` | four samples |

## Tests Added or Updated

- One sample per construct and one using the words as identifiers.

## Local Verification

- `components/jcf2/tests/run.sh`: all samples pass and compile.

## Deviations from Assessment

- None.

## Follow-ups

- `begin` after `async`, `sync` and `defer` goes to its own line with the default settings.
