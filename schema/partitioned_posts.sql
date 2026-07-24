-- Part A: Create a partitioned blog posts table
DROP TABLE IF EXISTS posts CASCADE;

CREATE TABLE posts (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    search_vec TSVECTOR,
    published_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
) PARTITION BY RANGE (published_at);

CREATE TABLE posts_2025 PARTITION OF posts
FOR VALUES FROM ('2025-01-01') TO ('2026-01-01');
