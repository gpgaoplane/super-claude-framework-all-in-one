# Pipeline & Data Handling Rules

## News Ingestion
<!-- Define ingestion rules as sources are added. Examples:
- All feed sources must be defined in a configuration file, not hardcoded.
- Each source must have: URL, format (RSS/API/scrape), refresh interval, priority.
- Raw feed data must be normalized to a common article schema before storage.
- Failed fetches should retry with exponential backoff, max 3 attempts.
-->

## Data Schema
<!-- Define the canonical article schema once. Example:
- Required fields: title, url, source, publishedAt, fetchedAt
- Optional fields: summary, author, imageUrl, category, tags
- All timestamps in UTC ISO 8601 format.
-->

## Ranking
<!-- Define ranking rules. Examples:
- Ranking factors: recency, source reliability, topic relevance, uniqueness.
- Deduplication: articles with >80% title similarity from different sources are duplicates.
- Freshness decay: articles older than 24h receive reduced ranking weight.
-->

## Publishing
<!-- Define output rules. Examples:
- Output format: JSON API / markdown / newsletter.
- Rate limiting: max N articles per output cycle.
- Content must be sanitized before output (no raw HTML from feeds).
-->
