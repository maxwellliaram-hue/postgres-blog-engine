-- Part C: Create GIN indexes for search and metadata
CREATE INDEX IF NOT EXISTS idx_posts_search
ON posts USING GIN (search_vec);

CREATE INDEX IF NOT EXISTS idx_posts_meta
ON posts USING GIN (metadata);
