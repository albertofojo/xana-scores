import subprocess
import logging
import time

# Configuración de Logging para o proceso total
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler("pipeline_full.log", encoding="utf-8"),
        logging.StreamHandler()
    ]
)

def run_command(command, description):
    logging.info(f" \n" + "="*50)
    logging.info(f"INICIANDO: {description}")
    logging.info(f"Comando: {command}")
    logging.info("="*50 + "\n")
    
    start_time = time.time()
    try:
        # Executamos e agardamos a que remate
        process = subprocess.run(command, shell=True, check=True)
        end_time = time.time()
        duration = (end_time - start_time) / 60
        logging.info(f" \nSUCCESS: {description} completado en {duration:.2f} minutos.\n")
    except subprocess.CalledProcessError as e:
        logging.error(f" \nERROR: O proceso '{description}' fallou. Detendo o pipeline.\n")
        exit(1)

if __name__ == "__main__":
    logging.info("🚀 INICIANDO PIPELINE DE INXESTA TOTAL - PICADO E FUSA")
    
    # Passo 1: Inxesta de todos os ficheiros MusicXML
    # Non pasamos --limit para que procese os +1500 ficheiros
    run_command("python ingest_fuga.py", "Inxesta de ficheiros MusicXML en Supabase")
    
    # Passo 2: Enriquecemento de todos os que non teñen autor
    run_command("python enrich_authors.py", "Enriquecemento con datos da Folkoteca Galega")
    
    logging.info("="*50)
    logging.info("✅ PROCESO TOTAL COMPLETADO CON SUCESO!")
    logging.info("Xaquín, xa podes durmir tranquilo. O catálogo xa está en Supabase. 🌙")
    logging.info("="*50)
