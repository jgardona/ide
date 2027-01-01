# Bug Assessment: class completion expands plain auto-properties

- **Slug**: plain-autoproperty-completion
- **Created**: 2027-01-01
- **Source**: pasted text
- **Verdict**: valid
- **Severity**: medium

## Report (verbatim or summarized)

> `property abertura` is being expanded.

The unit shows `property abertura: Integer;` in `TValvula = class sealed(TDispositivo)` and a
generated `TValvula.Setabertura` in the implementation.

## Symptom

Ctrl+Shift+C turns the auto-property into a field, a setter and `read` / `write`. The declaration
should be left unchanged.

## Reproduction

1. In Unleashed mode declare a class with `property Opening: Integer;`.
2. Press Ctrl+Shift+C.

## Suspected Code Paths

- `components/codetools/codecompletiontool.pas`, `CompleteProperty`: only properties with an
  initial value or `readonly` / `writeonly` are left alone.

## Root Cause Hypothesis

With `autoproperties` on, a typed property without `read` and `write` is complete, but completion
still treats it as unfinished. Confidence: high.

## Proposed Remediation

**Preferred**: when `autoproperties` is on, add no accessors to a typed property without `read`,
`write`, parameters or `index` in a class, object or record.

This reverses decision (1) of `readonly-autoproperty-completion`, on the user's request.

**Tests to add or update**: class, sealed class with a class property, record. The test that
completed a bare property in Unleashed mode changes to one with explicit accessors.

## Risks & Considerations

- In Unleashed mode completion no longer expands a bare property. Writing the accessor names
  (`read FX write SetX`) still generates them. Other modes are unchanged.
- Interfaces and helpers cannot hold fields, so they are still completed.
