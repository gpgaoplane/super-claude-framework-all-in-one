# Coding Standards

## Naming
<!-- Define naming conventions once tech stack is chosen. Examples:
- Files: kebab-case (e.g., `feed-parser.ts`)
- Functions: camelCase
- Classes: PascalCase
- Constants: UPPER_SNAKE_CASE
- Database columns: snake_case
-->

## Error Handling
- Handle errors at system boundaries (user input, external API calls, file I/O).
- Do not add try/catch around internal function calls unless there's a specific recovery action.
- Log errors with enough context to debug: what operation, what input, what failed.
- Never swallow errors silently.

## Code Organization
- One concept per file. Don't combine unrelated functions in a single module.
- Keep functions short. If a function needs a comment explaining a section, that section should be its own function.
- No dead code. If it's not used, delete it.
