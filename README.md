# postgres-blog-engine

## Overview
This repository contains a PostgreSQL-based mini blog engine that demonstrates JSONB storage, full-text search, trigger-based search maintenance, GIN indexes, and table partitioning.

## Objectives
- Create a partitioned `posts` table for time-based data organization
- Maintain a tsvector search field using a trigger
- Index search vectors and JSONB metadata for fast queries
- Load sample blog posts and demonstrate search behavior
- Document JSONB, full-text, and explain plans for performance analysis

## Repository structure
```text
postgres-blog-engine/
├── schema/
│   ├── partitioned_posts.sql
│   ├── search_trigger.sql
│   └── indexes.sql
├── data/
│   └── sample_posts.sql
├── queries/
│   ├── jsonb_tag_search.sql
│   ├── full_text_search.sql
│   └── explain_analysis.sql
├── docs/
│   ├── architecture.md
│   ├── jsonb_results.md
│   ├── search_results.md
│   ├── explain_results.md
│   └── reflection.md
└── README.md
```

## Setup instructions
1. Start PostgreSQL and connect to a database.
2. Run the schema scripts in this order:
   ```bash
   psql -d your_database -f schema/partitioned_posts.sql
   psql -d your_database -f schema/search_trigger.sql
   psql -d your_database -f schema/indexes.sql
   ```
3. Load sample data:
   ```bash
   psql -d your_database -f data/sample_posts.sql
   ```
4. Run the queries:
   ```bash
   psql -d your_database -f queries/jsonb_tag_search.sql
   psql -d your_database -f queries/full_text_search.sql
   psql -d your_database -f queries/explain_analysis.sql
   ```

## Commands used
- `psql -d your_database -f schema/partitioned_posts.sql`
- `psql -d your_database -f schema/search_trigger.sql`
- `psql -d your_database -f schema/indexes.sql`
- `psql -d your_database -f data/sample_posts.sql`
- `psql -d your_database -f queries/jsonb_tag_search.sql`
- `psql -d your_database -f queries/full_text_search.sql`
- `psql -d your_database -f queries/explain_analysis.sql`
