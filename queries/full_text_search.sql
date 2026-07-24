-- Part F: Full-text search for postgres and indexing
SELECT id, title, ts_rank(search_vec, query) AS rank
FROM posts,
     to_tsquery('english', 'postgres & indexing') AS query
WHERE search_vec @@ query
ORDER BY rank DESC, published_at DESC;
