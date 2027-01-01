# Bug Assessment: formatter rejects Unleashed strings

- **Slug**: jcf-unleashed-strings
- **Created**: 2027-01-01
- **Source**: follow-up of the formatter evaluation
- **Verdict**: valid
- **Severity**: medium

## Symptom

Formatting fails with a parse error on interpolated strings (`$'...'`) and backtick strings.

## Reproduction

Format a unit containing `writeln($'n = {n}');` or a string between backticks.

## Suspected Code Paths

- `components/jcf2/Parse/BuildTokenList.pas`: no token for either form.

## Root Cause Hypothesis

`$'` is read as a hexadecimal number followed by a string, and the backtick is unknown.
Confidence: high.

## Proposed Remediation

Read each form as one string literal token, so its content is never reformatted.

**Tests to add or update**: samples with braces, quotes inside expressions, and several lines.

## Risks & Considerations

- The text inside the literals must come out byte for byte.

## Found while writing the tests

Triple-quoted strings (`'''`) failed on files with LF line endings: the check of the opener
skipped one character, so only CRLF worked. Fixed on the same branch.
