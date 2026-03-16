import os
import logging
import argparse
from pathlib import Path
from dotenv import load_dotenv
from supabase import create_client, Client
from music21 import converter

# Configuración de Logging con soporte para UTF-8 no ficheiro
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler("ingestion.log", encoding="utf-8"),
        logging.StreamHandler()
    ]
)

# Cargar variables de contorno
load_dotenv()

URL = os.getenv("SUPABASE_URL")
KEY = os.getenv("SUPABASE_SERVICE_ROLE_KEY")
DATA_PATH = Path(os.getenv("DATA_PATH", "../../data/scores_musicxml"))
BUCKET_NAME = "sheet_music_files"

if not URL or not KEY:
    logging.error("Faltan as credenciais de Supabase no ficheiro .env")
    exit(1)

supabase: Client = create_client(URL, KEY)

def get_or_create_genre(name: str):
    """Obtén o ID dun xénero ou axúdao se non existe."""
    name = name.capitalize()
    response = supabase.table("genres").select("id").eq("name", name).execute()
    if response.data:
        return response.data[0]["id"]
    
    logging.info(f"Creando novo xenero: {name}")
    response = supabase.table("genres").insert({"name": name}).execute()
    return response.data[0]["id"]

def get_or_create_region(name: str):
    """Obtén o ID dunha rexión ou axúdaa se non existe."""
    response = supabase.table("regions").select("id").eq("name", name).execute()
    if response.data:
        return response.data[0]["id"]
    
    logging.info(f"Creando nova rexion: {name}")
    response = supabase.table("regions").insert({"name": name}).execute()
    return response.data[0]["id"]

def get_or_create_author(name: str):
    """Obtén o ID dun autor ou axúdao se non existe."""
    if not name or name.lower() in ["anonymous", "descoñecido", "unknown", "traditional"]:
        return None
        
    response = supabase.table("authors_compilers").select("id").eq("name", name).execute()
    if response.data:
        return response.data[0]["id"]
    
    logging.info(f"Creando novo autor: {name}")
    response = supabase.table("authors_compilers").insert({"name": name}).execute()
    return response.data[0]["id"]

def ingest_file(file_path: Path):
    try:
        logging.info(f"Procesando: {file_path.name}")
        
        # 1. Parsear con music21 para metadatos
        score = converter.parse(file_path)
        
        title = score.metadata.title if score.metadata and score.metadata.title else file_path.stem
        
        # Tentar extraer autor desde MusicXML
        author_name = None
        if score.metadata:
            # music21 usa atributos como composer ou lyricist
            if hasattr(score.metadata, 'composer') and score.metadata.composer:
                author_name = score.metadata.composer
            elif hasattr(score.metadata, 'creator') and score.metadata.creator:
                author_name = score.metadata.creator

        # Intentar extraer xénero do nome do ficheiro (ex: pezas_valses_...)
        parts = file_path.stem.split('_')
        genre_name = parts[1] if len(parts) > 1 else "Tradicional"
        
        # Extraer compás e tonalidade
        time_sig = str(score.getTimeSignatures()[0].ratioString) if score.getTimeSignatures() else "N/A"
        key_sig = str(score.analyze('key')) if score.analyze('key') else "N/A"
        
        genre_id = get_or_create_genre(genre_name)
        region_id = get_or_create_region("Galicia") 
        author_id = get_or_create_author(author_name)

        # 2. Subir ao Storage (x-upsert: true xa o fai idempontente en ficheiro)
        storage_path = f"scores/{file_path.name}"
        with open(file_path, 'rb') as f:
            supabase.storage.from_(BUCKET_NAME).upload(
                path=storage_path,
                file=f,
                file_options={"x-upsert": "true"}
            )
        
        # 3. Inserir na base de datos (UPSERT baseándose en musicxml_path)
        song_data = {
            "title": title,
            "genre_id": genre_id,
            "author_id": author_id,
            "region_id": region_id,
            "time_signature": time_sig,
            "key_signature": key_sig,
            "musicxml_path": storage_path
        }
        
        # Usamos upsert para que se repetimos o script non duplique filas
        supabase.table("songs").upsert(
            song_data, 
            on_conflict="musicxml_path"
        ).execute()
        
        logging.info(f"FUNCIONOU: {title}")

    except Exception as e:
        logging.error(f"ERRO en {file_path.name}: {str(e)}")

def main():
    parser = argparse.ArgumentParser(description="Script de inxesta para FUGA-ID")
    parser.add_argument("--limit", type=int, help="Limite de ficheiros a inxestar", default=None)
    parser.add_argument("--filter", type=str, help="Filtro de busca por nome de ficheiro (slug)", default=None)
    args = parser.parse_args()

    if not DATA_PATH.exists():
        logging.error(f"A ruta de datos non existe: {DATA_PATH}")
        return

    # Listar ficheiros MusicXML
    files = list(DATA_PATH.glob("*.musicxml")) + list(DATA_PATH.glob("*.xml"))
    
    if args.filter:
        files = [f for f in files if args.filter.lower() in f.name.lower()]
        logging.info(f"Filtrando ficheiros que conteñan: '{args.filter}'")

    if args.limit:
        files = files[:args.limit]
        logging.info(f"Limitando a inxesta aos primeiros {args.limit} ficheiros.")

    logging.info(f"Atopados {len(files)} ficheiros para inxestar.")

    for file in files:
        ingest_file(file)

if __name__ == "__main__":
    main()
