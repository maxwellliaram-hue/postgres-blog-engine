-- Part D: Insert sample blog posts
INSERT INTO posts (title, body, metadata, published_at) VALUES
(
    'Postgres Indexing for Faster Blogs',
    'A practical guide to creating indexes in PostgreSQL for high-traffic blog search workloads.',
    '{"tags": ["postgres", "indexing", "performance"]}',
    '2025-01-12 09:00:00+00'
),
(
    'Partitioning Large Content Tables',
    'Learn how table partitioning helps large blogs scale to millions of posts without excessive bloat.',
    '{"tags": ["partitioning", "scaling", "database"]}',
    '2025-02-18 10:30:00+00'
),
(
    'JSONB for Flexible Post Metadata',
    'Use JSONB when blog posts need optional attributes such as author profiles, campaign tags, or custom flags.',
    '{"tags": ["jsonb", "metadata", "postgres"]}',
    '2025-03-05 08:45:00+00'
),
(
    'Full-Text Search in PostgreSQL',
    'PostgreSQL full-text search can rank results for terms like postgres and indexing across title and body.',
    '{"tags": ["search", "postgres", "indexing"]}',
    '2025-04-20 14:00:00+00'
),
(
    'Building a Modern CMS Backend',
    'A modern content platform combines JSONB, search, and partitioning to keep large archives responsive.',
    '{"tags": ["cms", "performance", "scaling"]}',
    '2025-05-14 11:15:00+00'
);

SELECT title, search_vec FROM posts ORDER BY published_at;
