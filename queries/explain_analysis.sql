-- Part G: EXPLAIN ANALYZE for the requested query
EXPLAIN ANALYZE
SELECT title
FROM posts
WHERE published_at >= '2025-01-01'
  AND search_vec @@ to_tsquery('english','postgres');
