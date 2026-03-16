-- Core Musical Schema for Picado e Fusa (Xana Ecosystem)

-- 1. Create Genres Table
CREATE TABLE IF NOT EXISTS genres (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 2. Create Authors & Compilers Table
CREATE TABLE IF NOT EXISTS authors_compilers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    biography TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 3. Create Regions (Galician Provinces & others) Table
CREATE TABLE IF NOT EXISTS regions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 4. Create Main Songs (Sheet Music) Table
CREATE TABLE IF NOT EXISTS songs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    genre_id UUID REFERENCES genres(id) ON DELETE SET NULL,
    author_id UUID REFERENCES authors_compilers(id) ON DELETE SET NULL,
    region_id UUID REFERENCES regions(id) ON DELETE SET NULL,
    time_signature TEXT, -- e.g., "6/8", "2/4"
    key_signature TEXT,  -- e.g., "Do Maior", "Sol"
    
    -- Storage Paths (S3-compatible)
    musicxml_path TEXT,
    midi_path TEXT,
    pdf_path TEXT,
    
    -- Metadata
    difficulty_level INTEGER DEFAULT 1, -- 1-5
    is_public BOOLEAN DEFAULT true,
    
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

-- 5. Helper Function to Update UpdatedAt
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_songs_updated_at
    BEFORE UPDATE ON songs
    FOR EACH ROW
    EXECUTE PROCEDURE update_updated_at_column();

-- 6. Seed Initial Data
INSERT INTO regions (name) VALUES 
    ('A Coruña'), 
    ('Lugo'), 
    ('Ourense'), 
    ('Pontevedra'),
    ('Exterior')
ON CONFLICT (name) DO NOTHING;

INSERT INTO genres (name) VALUES 
    ('Muiñeira'), 
    ('Xota'), 
    ('Alalá'), 
    ('Pasodoble'), 
    ('Rumba'),
    ('Pandeirada'),
    ('Marcha'),
    ('Polca')
ON CONFLICT (name) DO NOTHING;
