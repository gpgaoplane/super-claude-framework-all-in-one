# Testing Rules

## What to Test
- Every public function/method that has non-trivial logic.
- Edge cases: empty input, null/undefined, boundary values.
- Error paths: what happens when an external API fails, when input is malformed.
- Integration points: database queries, API calls (use mocks/stubs for external services).

## What NOT to Test
- Simple getters/setters with no logic.
- Framework boilerplate (routing config, middleware registration).
- Implementation details — test behavior, not internals.

## Test Naming
<!-- Update when test framework is chosen. Example:
- Pattern: `describe('[UnitName]', () => { it('should [behavior] when [condition]') })`
- File naming: `[module].test.ts` next to the source file, or in `tests/` mirroring src/ structure.
-->

## Mocking
- Mock external services (APIs, databases) at the boundary.
- Do not mock internal modules — if you need to mock an internal function, the design may need refactoring.
- Prefer dependency injection over monkey-patching.
