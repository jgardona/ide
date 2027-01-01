# Bug Assessment: formatter rejects auto-property modifiers and initializers

- **Slug**: jcf-auto-properties
- **Created**: 2027-01-01
- **Source**: pasted text and two screenshots (JCF Parse Tree window)
- **Verdict**: valid
- **Severity**: medium

## Report (verbatim or summarized)

> The Jedi formatter has problems too. Can you assess it?

## Symptom

Formatting a unit with `property X: T; readonly;` or `property X: T = value;` fails with a parse
error. The file should be formatted.

## Reproduction

1. Format a unit in Unleashed mode containing `property tag: String; readonly;`.
2. Result: `Unexpected token ";", expected ":"`. With `= 8080`: `Unexpected token "=", expected "END"`.

Reproduced with a command-line harness around `TConverter`.

## Suspected Code Paths

- `components/jcf2/Parse/BuildParseTree.pas`, `RecogniseProperty` - no `= value` after the type.
- Same file, `RecognisePropertyDirectives` - `readonly` / `writeonly` are not directives, so they
  are read as the name of a new field.

## Root Cause Hypothesis

The parser predates the `autoproperties` syntax. Confidence: high.

## Proposed Remediation

**Preferred**: accept `= <constant>` after the property type, and `; readonly` / `; writeonly`
(only when followed by `;`, so a field with that name still parses) as property directives.

**Files likely to change**:
- `components/jcf2/Parse/BuildParseTree.pas`
- `components/jcf2/tests/` (new)
- `unleashed/docs/RELEASE_NOTES.md`

**Tests to add or update**:
- Samples with each form, and a field named `readonly` after a property.

## Risks & Considerations

- The parser is not mode aware, so the new syntax is also accepted outside Unleashed mode.

## Open Questions

None.
