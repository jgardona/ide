# Bug Assessment: formatter rejects Unleashed expressions

- **Slug**: jcf-unleashed-expressions
- **Created**: 2027-01-01
- **Source**: follow-up of the formatter evaluation
- **Verdict**: valid
- **Severity**: medium

## Symptom

Formatting fails with a parse error on `autofree`, `async` / `await`, `sync`, `future of T`,
`var` arguments declared at the call (`Q(var n)`) and `with var x := ... do`.

## Reproduction

Format a unit using any of them.

## Suspected Code Paths

- `components/jcf2/Parse/BuildParseTree.pas`: `RecogniseFactor`, `RecogniseStatement`,
  `RecogniseType`, `RecogniseActualParam`, `RecogniseWithStmnt`.

## Root Cause Hypothesis

The parser has no rule for these constructs. Confidence: high.

## Proposed Remediation

Treat the words as soft prefixes when a word follows them, so identifiers with those names keep
parsing.

**Tests to add or update**: one sample per construct, and one using the words as identifiers.

## Risks & Considerations

- The parser is not mode aware.
