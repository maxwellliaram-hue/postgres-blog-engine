# Architecture

## Why JSONB was used
JSONB stores metadata in a flexible document-like structure. It is ideal for blog posts that may evolve over time and need optional attributes such as tags, author profiles, campaign markers, or custom flags without requiring a new table for each field.

## Why full-text search was implemented
Full-text search allows the database to rank posts by relevance for terms such as "postgres" and "indexing" instead of relying on simple pattern matching. This is appropriate for content-heavy platforms where search must feel intuitive and useful.

## Why triggers were used
A trigger automatically keeps the search vector synchronized whenever a post is inserted or updated. This removes manual work and ensures that search behavior remains consistent.

## Why partitioning improves performance
Partitioning separates data by time range, which makes queries on recent data faster and reduces the amount of data scanned. This is especially helpful for large datasets that grow continuously.

## How GIN indexes accelerate searches
GIN indexes support fast search over composite text and JSONB data. They are well suited for full-text search vectors and containment queries over JSONB arrays and objects.

## Simple architecture diagram
```text
Client / App
   |
   v
PostgreSQL
   ├── posts (partitioned by published_at)
   │    └── posts_2025
   ├── search_vec (tsvector)
   ├── metadata (JSONB)
   ├── GIN indexes
   └── trigger for search updates
```
