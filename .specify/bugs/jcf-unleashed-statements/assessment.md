# Bug Assessment: formatter rejects Unleashed statements

- **Slug**: jcf-unleashed-statements
- **Created**: 2027-01-01
- **Source**: follow-up of the formatter evaluation
- **Verdict**: valid
- **Severity**: medium

## Symptom

Formatting fails with a parse error on `defer`, `match` (statement and expression),
`for ... step` and `lock` / `trylock`.

## Reproduction

Format a unit using any of them. The compiler accepts the code; the formatter does not.

## Suspected Code Paths

- `components/jcf2/Parse/BuildParseTree.pas`: `RecogniseStatement`, `RecogniseForStmnt`,
  `RecogniseFactor`.

## Root Cause Hypothesis

The parser has no rule for these constructs. Confidence: high.

## Proposed Remediation

Recognise them as soft keywords, deciding from the following tokens so that identifiers named
`defer`, `match`, `lock` or `step` keep parsing. Reuse the `case` tree nodes for `match`.

**Tests to add or update**: one sample per form, and one using the words as identifiers.

## Risks & Considerations

- The parser is not mode aware.
- Rarely used shapes (for example `defer (obj).Free;`) are read as a call.
