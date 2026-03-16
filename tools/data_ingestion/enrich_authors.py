import os
import time
import random
import logging
import requests
from bs4 import BeautifulSoup
from dotenv import load_dotenv
from supabase import create_client, Client

# Configuración de Logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler("enrichment.log", encoding="utf-8"),
        logging.StreamHandler()
    ]
)

# Cargar variables de contorno
load_dotenv()

URL = os.getenv("SUPABASE_URL")
KEY = os.getenv("SUPABASE_SERVICE_ROLE_KEY")
BASE_URL = "https://folkotecagalega.gal/pezas"

if not URL or not KEY:
    logging.error("Faltan as credenciais de Supabase no ficheiro .env")
    exit(1)

supabase: Client = create_client(URL, KEY)

def get_or_create_author(name: str):
    """Obtén o ID dun autor/músico ou axúdao se non existe."""
    if not name:
        return None
        
    response = supabase.table("authors_compilers").select("id").eq("name", name).execute()
    if response.data:
        return response.data[0]["id"]
    
    logging.info(f"Creando rexistro para: {name}")
    response = supabase.table("authors_compilers").insert({"name": name}).execute()
    return response.data[0]["id"]

import urllib3
# Silenciar avisos de peticións inseguras ao omitir a verificación SSL
urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

def extract_metadata_from_folkoteca(genre_slug, piece_slug):
    """Fai scraping da páxina da peza para obter autor/informante/investigador."""
    url = f"{BASE_URL}/{genre_slug}/{piece_slug}"
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    try:
        logging.info(f"Consultando Folkoteca: {url}")
        # Usamos verify=False para evitar o erro de SSL no terminal local de Windows
        response = requests.get(url, timeout=10, headers=headers, verify=False)
        if response.status_code != 200:
            logging.warning(f"Non se puido acceder a {url} (Status: {response.status_code})")
            return None

        soup = BeautifulSoup(response.text, 'html.parser')
        
        # A Folkoteca ten seccións de Autor, Informante, Investigador
        # Buscamos o primeiro que conteña un nome relevante
        metadata = {}
        
        # Buscar por texto nas etiquetas de definición ou headers
        for label in ["Autor", "Informante", "Investigador", "Músico"]:
            element = soup.find(string=lambda t: label in t)
            if element:
                parent = element.parent
                link = parent.find_next('a')
                if link and "folkotecagalega.gal" in link.get('href', ''):
                    metadata['author'] = link.get_text().strip()
                    metadata['type'] = label
                    break
        
        # Extraer Data e Lugar
        data_label = soup.find(string=lambda t: "Data" in (t or ""))
        if data_label:
            # O texto adoita estar xusto despois do label
            metadata['date'] = data_label.find_next(string=True).strip()
            
        lugar_label = soup.find(string=lambda t: "Lugar" in (t or ""))
        if lugar_label:
            metadata['location'] = lugar_label.find_next(string=True).strip()
        
        return metadata if metadata else None

    except Exception as e:
        logging.error(f"Erro no scraping de {url}: {str(e)}")
        return None

def main():
    # 1. Obter cancións sen autor de Supabase
    # Seleccionamos id e musicxml_path para reconstruír o slug
    response = supabase.table("songs").select("id, musicxml_path").is_("author_id", "null").execute()
    songs = response.data

    logging.info(f"Atopadas {len(songs)} cancións sen autor.")

    for song in songs:
        path = song['musicxml_path'] # ex: "scores/pezas_valses_valse-de-viascon_..."
        filename = path.split('/')[-1]
        parts = filename.split('_')
        
        if len(parts) < 3:
            logging.warning(f"Formato de nome de ficheiro non recoñecido: {filename}")
            continue
            
        genre_slug = parts[1] # valses, muineiras, etc.
        piece_slug = parts[2] # valse-de-viascon
        url_folkoteca = f"{BASE_URL}/{genre_slug}/{piece_slug}"
        
        # 2. Scraping
        metadata = extract_metadata_from_folkoteca(genre_slug, piece_slug)
        
        if metadata:
            author_id = get_or_create_author(metadata.get('author'))
            update_data = {
                "source_url": url_folkoteca,
                "date_description": metadata.get('date'),
                "location_description": metadata.get('location')
            }
            if author_id:
                update_data["author_id"] = author_id
                
            # 3. Actualizar canción
            supabase.table("songs").update(update_data).eq("id", song['id']).execute()
            
            author_name = metadata.get('author', 'Sen autor')
            logging.info(f"FUNCIONOU: Actualizada info de {piece_slug} (Autor: {author_name}, Data: {metadata.get('date')})")
        else:
            logging.info(f"Non se atopou información na Folkoteca para {piece_slug}")

        # 4. Delay aleatorio entre 0.5 e 2 segundos
        wait_time = random.uniform(0.5, 2.0)
        time.sleep(wait_time)

if __name__ == "__main__":
    main()
