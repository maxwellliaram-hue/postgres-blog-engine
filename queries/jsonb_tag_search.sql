-- Part E: Query blog posts that contain the performance tag in JSONB metadata
SELECT id, title, metadata->'tags' AS tags
FROM posts
WHERE metadata @> '{"tags": ["performance"]}'::jsonb
ORDER BY published_at DESC;
