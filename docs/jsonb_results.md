# JSONB Query Results

## Query
```sql
SELECT id, title, metadata->'tags' AS tags
FROM posts
WHERE metadata @> '{"tags": ["performance"]}'::jsonb
ORDER BY published_at DESC;
```

## Result returned
The query returns posts whose metadata contains the performance tag in the tags array.

Example result:
```text
 id | title                           | tags
----+---------------------------------+------------------------------
 5  | Building a Modern CMS Backend   | ["cms","performance","scaling"]
 1  | Postgres Indexing for Faster Blogs | ["postgres","indexing","performance"]
```

## Explanation
The `@>` operator checks whether the JSONB document on the left contains the JSONB document on the right. In this case, it verifies that the `tags` array contains the value `performance`.
