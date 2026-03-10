# Architecture Rules

## Module Boundaries
<!-- Define module boundaries as they emerge. Example:
- `src/ingestion/` — responsible for fetching and parsing news feeds. No direct DB access.
- `src/ranking/` — responsible for scoring and ordering articles. Receives parsed articles, not raw feeds.
- `src/publishing/` — responsible for output formatting and delivery. Reads ranked articles only.
-->

## Import Rules
<!-- Define what can import what. Example:
- Publishing can import from ranking but NOT from ingestion directly.
- Ingestion must not import from ranking or publishing.
- Shared utilities go in `src/common/` and can be imported by any module.
-->

## Key Decisions
<!-- Record architectural decisions here as they are made. Format:
### [Decision Title]
- **Date:** YYYY-MM-DD
- **Decision:** What was decided
- **Rationale:** Why
- **Alternatives considered:** What else was evaluated
-->
