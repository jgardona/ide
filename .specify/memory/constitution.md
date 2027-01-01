<!--
Sync Impact Report
==================
Version change: 1.1.0 → 1.2.0
Reason: the project is renamed to Spartan, and its start-up and About pictures show the project
version, so they have to be generated again with every version.
Modified principles:
  VI. Semantic Versioning (the versioned pictures)
Modified sections: title; Development Workflow and Quality Gates (gate 5 added)
Templates: none needs a change; CLAUDE.md names the generator command.
Follow-up TODOs: none
-->

# Spartan Constitution

## Core Principles

### I. Object-Oriented Design

- New behavior MUST be modeled with classes and interfaces that own their state.
- Fields MUST be private or protected and exposed through properties or methods.
- New mutable global variables and new free-standing routines that operate on shared state MUST
  NOT be added. Stateless helpers and framework entry points (such as `Register`) are allowed.
- Every object MUST have a clear owner responsible for freeing it.

Rationale: a large, long-lived IDE codebase stays maintainable when state and behavior are local.

### II. SOLID Principles

- **Single responsibility**: a class MUST have one reason to change.
- **Open/closed**: behavior MUST be extended through inheritance, interfaces, events or
  registration rather than by adding type switches to existing classes.
- **Liskov substitution**: a descendant MUST honor the contract of its ancestor.
- **Interface segregation**: interfaces MUST be small; no class is forced to implement methods it
  does not use.
- **Dependency inversion**: business logic MUST depend on abstractions, and its collaborators MUST
  be replaceable in tests.

Rationale: these rules keep new code testable and limit the reach of each change.

### III. Test-Driven Development (NON-NEGOTIABLE)

- A test MUST be written and seen to fail before the production code that makes it pass.
- Work MUST follow the red, green, refactor cycle.
- Every bug fix MUST start with a test that reproduces the bug.
- Tests MUST use FPCUnit and MUST run headless where the code under test allows it.
- Logic MUST be separated from visual controls so that it can be tested. Behavior that cannot be
  automated (painting, widgetset specifics) MUST have recorded manual verification steps.

Rationale: tests written first define the expected behavior and guard a fork that keeps merging
upstream changes.

### IV. Unleashed Pascal for New Code

- Every new unit, program and test MUST use Unleashed mode (`{$mode unleashed}`, set in the file or
  inherited from its package).
- Edits to existing files MUST keep the mode of the file. Converting a file is a separate change.

Rationale: the IDE exists to support the language and should use it, while upstream files must stay
easy to merge.

### V. Pascal Naming and Formatting

- Identifiers MUST use PascalCase, with the Pascal prefixes `T` (types), `I` (interfaces),
  `E` (exceptions), `F` (fields) and `A` (parameters).
- Reserved words MUST be lowercase.
- Indentation MUST be two spaces, without tabs, with standard Pascal `begin`/`end` block layout.
- Changes to existing files MUST NOT reformat lines unrelated to the change.

Rationale: consistent code is easier to review, and unrelated reformatting causes merge conflicts.

### VI. Semantic Versioning

- The project version MUST follow `MAJOR.MINOR.PATCH`.
- MAJOR: incompatible changes to a public API, a package interface or a stored configuration
  format. MINOR: backward-compatible features. PATCH: backward-compatible fixes.
- The project version is recorded only in `ide/packages/ideconfig/unleashedversion.inc`. It
  starts at 1.0.0.
- Every implemented spec MUST raise MINOR and every fixed bug MUST raise PATCH; an incompatible
  change raises MAJOR instead. Numbers to the right of the raised one return to zero.
- The change that does the work MUST also raise the version and record its release note under
  the new number. If another branch took that number first, the next free one is used at merge.
- The start-up and About pictures show the project version. Every implemented spec and fixed bug
  MUST generate them again with `tools/brandimages`, in the same change that raises the version.
  The artwork stays the same and only the number changes. The application icon carries no number.
  After a merge conflict in the pictures, they are generated again from the version kept.
- The project version is distinct from the upstream Lazarus version in
  `ide/packages/ideconfig/version.inc`, which MUST NOT be changed for this purpose.

Rationale: users and package authors need to know what an upgrade can break.

### VII. Documentation and Release Notes

- Every change that users or developers can observe MUST update the affected documentation in the
  same change, including `README.md` and `unleashed/docs/`.
- Every change MUST add an entry to `unleashed/docs/RELEASE_NOTES.md` under the version it belongs
  to, or under "Unreleased".

Rationale: documentation written with the change is accurate; documentation deferred is lost.

## Technical Constraints

- The project is a fork of Lazarus and builds only with the Unleashed Pascal compiler.
- Code MUST work on Linux and Windows. Platform-specific code paths MUST be justified.
- Changes to upstream Lazarus code MUST be as small and isolated as the task allows. New features
  SHOULD live in their own units or `components/unleashed*` packages.
- Principles I to V apply to new and modified code. Existing upstream code is not required to be
  rewritten to comply.

## Development Workflow and Quality Gates

A change is complete only when all of these hold:

1. Its tests were written first and now pass, along with the existing tests it can affect.
2. The affected packages and the IDE build with the Unleashed Pascal compiler.
3. Naming, formatting and compiler mode follow Principles IV and V.
4. Documentation, release notes and the project version are updated.
5. The pictures show the project version: `brandimages --check` and `TTestBrandImages` pass.

## Governance

- This constitution takes precedence over other development practices in this project.
- Amendments MUST be made to this file, state their reason, and update the version and date below.
- The constitution version follows SemVer: MAJOR for removing or redefining a principle, MINOR for
  adding or materially expanding one, PATCH for clarifications.
- Every plan and code review MUST check compliance. A deviation MUST be justified in writing in
  the plan or pull request.

**Version**: 1.2.0 | **Ratified**: 2027-01-01 | **Last Amended**: 2027-01-01
