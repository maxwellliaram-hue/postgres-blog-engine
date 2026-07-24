# Full-Text Search Results

## Query
```sql
SELECT id, title, ts_rank(search_vec, query) AS rank
FROM posts,
     to_tsquery('english', 'postgres & indexing') AS query
WHERE search_vec @@ query
ORDER BY rank DESC, published_at DESC;
```

## Search rankings
Example ranking output:
```text
 id | title                                   | rank
----+-----------------------------------------+--------------------
 1  | Postgres Indexing for Faster Blogs      | 0.06000000238418579
 4  | Full-Text Search in PostgreSQL          | 0.06000000238418579
```

## Explanation
The query uses PostgreSQL full-text search with `to_tsquery()` and `@@` to match the terms `postgres` and `indexing`. The `ts_rank()` function scores each match by relevance so more relevant results appear first.
