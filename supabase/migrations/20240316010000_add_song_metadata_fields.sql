-- Migración para engadir metadatos extra e restricións de integridade
-- Data: 2024-03-16

-- 1. Asegurar que non haxa cancións con camiños de MusicXML duplicados
ALTER TABLE songs ADD CONSTRAINT songs_musicxml_path_key UNIQUE (musicxml_path);

-- 2. Engadir columna para a URL de orixe (Folkoteca u outros)
ALTER TABLE songs ADD COLUMN source_url TEXT;

-- 3. Engadir descricións de data e lugar
ALTER TABLE songs ADD COLUMN date_description TEXT;
ALTER TABLE songs ADD COLUMN location_description TEXT;
