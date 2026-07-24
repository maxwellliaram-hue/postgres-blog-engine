-- Part B: Create a trigger function to populate the search vector
CREATE OR REPLACE FUNCTION update_search_vector()
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vec := to_tsvector(
        'english',
        coalesce(NEW.title, '') || ' ' || coalesce(NEW.body, '')
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_search ON posts;

CREATE TRIGGER trg_search
BEFORE INSERT OR UPDATE OF title, body ON posts
FOR EACH ROW
EXECUTE FUNCTION update_search_vector();
