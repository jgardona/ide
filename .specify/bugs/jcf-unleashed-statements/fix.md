# Bug Fix: formatter rejects Unleashed statements

- **Slug**: jcf-unleashed-statements
- **Fixed**: 2027-01-01
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

The parser handles `defer`, `match`, `match all`, condition and expression forms of `match`,
`for ... step`, `lock` and `trylock`. `match` and `lock` are indented like `case` and `with`.

## Changes

| File | Change |
|------|--------|
| `components/jcf2/Parse/BuildParseTree.pas` | new rules, decided by the following tokens |
| `components/jcf2/Process/Indent/Indenter.pas` | soft block words are outdented |
| `components/jcf2/Process/Returns/ReturnAfter.pas` | line break after `match` / `match x of` |
| `components/jcf2/tests/` | seven samples, expected layouts |

## Tests Added or Updated

- `samples/stmt_*`, including one that uses `defer`, `match`, `lock` and `step` as names.

## Local Verification

- `components/jcf2/tests/run.sh`: all samples pass and compile.

## Deviations from Assessment

- Indentation and line-break rules also needed changes.

## Follow-ups

- A `match` or `case` used as an expression is formatted poorly; this predates the change for
  `case`.
