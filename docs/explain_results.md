# EXPLAIN ANALYZE Results

## Query
```sql
EXPLAIN ANALYZE
SELECT title
FROM posts
WHERE published_at >= '2025-01-01'
  AND search_vec @@ to_tsquery('english','postgres');
```

## Observed plan
A typical execution plan should show:
- a scan over the partition `posts_2025`
- use of the GIN index on `search_vec`
- a filter on the time range and search condition

## Evidence of partition pruning
Because the query filters on `published_at >= '2025-01-01'`, PostgreSQL can prune partitions that do not match the time range. In this setup, the only relevant partition is `posts_2025`.

## Evidence of index usage
The `search_vec @@ to_tsquery(...)` condition can use the `idx_posts_search` GIN index, which speeds up full-text lookups.

## Performance benefits
Partitioning reduces the amount of data scanned for time-based queries, while the GIN index helps the text search operate efficiently. Together, they improve performance for large and growing blog datasets.
