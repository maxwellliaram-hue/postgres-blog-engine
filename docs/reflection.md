# Reflection

This lab showed how PostgreSQL can support a modern blogging platform without needing a separate search engine. JSONB was especially useful because blog metadata often changes over time and may include optional or evolving fields. Instead of redesigning the schema for every new attribute, JSONB allows the metadata to remain flexible while still being queryable.

PostgreSQL full-text search is more powerful than basic text matching because it understands tokenization, stemming, and ranking. A simple `LIKE` query would only check literal patterns, while full-text search can identify meaningful matches and order them by relevance. The trigger-based approach was also valuable because it automates the maintenance of the search vector, so application code does not need to remember to update search data manually.

Partitioning was another important lesson. For a large dataset, splitting data by time range helps reduce the volume of rows scanned for recent content queries. This makes both reads and maintenance more efficient. Among all the features, I found GIN indexes and full-text search the most valuable because they make content discovery fast and practical for real users.
