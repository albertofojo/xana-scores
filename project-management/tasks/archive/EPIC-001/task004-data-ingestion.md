# task004-data-ingestion

**Epic:** EPIC-001 - Infrastructure
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task004-data-ingestion

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** Antigravity (Senior Flutter Developer)
- **Revisor (QA/CTO):** USER
- **Prioridade:** Alta (Necesario para comezar a fase de renderizado visual)
- **Esforzo Estimado (Story Points / Horas):** 5 SP / 5-6 horas

## 🎯 Obxectivo
Programar un script automatizado que actúe como motor de inxesta para poboar a nosa base de datos e o sistema de almacenamento en Supabase co contido fundacional da plataforma: o dataset científico FUGA-ID e o catálogo estático da Folkoteca Galega [1, 2].

## 🧠 Contexto para o Desenvolvedor / Axente AI
Unha plataforma de partituras sen contido carece de valor. Para arrincar "Picado e Fusa", non introduciremos os datos a man. Utilizaremos dúas fontes principais:
1.  **O dataset FUGA-ID:** Unha base excepcional que contén máis de 2.000 melodías da tradición galega xa procesadas en formato MusicXML [2].
2.  **A Folkoteca Galega:** De onde extraeremos metadatos e ficheiros (PDF, MIDI, MusicXML) a través dun script de *scraping*, respectando escrupulosamente os seus termos de servizo e a autoría do material [2]. 

Este script (que recomendo escribir en Python ou Node.js, fóra do código de produción de Flutter) deberá ler estas fontes, subir os ficheiros físicos aos *buckets* de almacenamento (Storage) de Supabase e, acto seguido, inserir os rexistros coas relacións correctas nas táboas de PostgreSQL creadas na Tarefa 3.

## 🛠️ Pasos de Implementación Requiridos
### 0. Linguaxe escollida
*   Python

### 1. Preparación da Contorna de Scripting
*   Crear un cartafol `tools/data_ingestion/` na raíz do repositorio (ou nun repositorio independente para ferramentas).
*   Inicializar un proxecto no linguaxe escollido (ex. Python con `supabase-py` ou Node.js con `@supabase/supabase-js`).
*   Cargar as credenciais de Supabase (URL e Service Role Key para ter permisos de escritura de administrador) dende un ficheiro `.env` local.

### 2. Creación dos Buckets de Almacenamento (Storage)
*   No panel de Supabase, crear os *buckets* (compatibles con S3) necesarios para aloxar os ficheiros [3]. Recoméndase crear un bucket chamado `sheet_music_files`.
*   Configurar as políticas de seguridade do bucket para que os ficheiros sexan de lectura pública pero de escritura só para administradores.

### 3. Procesamento e Inxesta do Dataset FUGA-ID
*   Descargar o dataset FUGA-ID e programar unha función que itere polos ficheiros MusicXML [2].
*   Extraer os metadatos básicos de cada ficheiro (título, compás, tonalidade).
*   Subir o ficheiro físico `.musicxml` ao bucket de Supabase.
*   Inserir o rexistro na táboa `songs`, mapeando os IDs correspondentes ás táboas de `genres` ou `regions` e gardando a URL pública do ficheiro no campo `musicxml_path`.

### 4. Módulo de Scraping da Folkoteca (Fase Inicial)
*   Desenvolver unha función que rastrexe o índice da Folkoteca Galega de forma controlada (rate-limiting) para non sobrecargar os seus servidores [2].
*   Extraer os enlaces aos ficheiros MusicXML, MIDI e PDF [4].
*   Descargar os ficheiros temporalmente, subilos aos buckets de Supabase e inserir os rexistros na táboa `songs` cos tres `paths` cubertos.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] O script de inxesta está desenvolvido en Python (`tools/data_ingestion/ingest_fuga.py`).
- [x] Os buckets de Storage en Supabase (`sheet_music_files`) están creados.
- [x] O script é capaz de inxestar con éxito unha mostra do dataset FUGA-ID.
- [x] O script de enriquecemento (`enrich_authors.py`) obtén metadatos extraída da Folkoteca (Autores, Datas, Lugares).
- [x] Existe un orquestrador (`run_pipeline.py`) para xestionar o proceso completo.

---

## 💬 Comentarios e Notas (Post-Resolución)
*Usa esta sección para documentar decisións tomadas durante o desenvolvemento, incidencias cos formatos XML ou links ás Pull Requests.*

- **Data de Finalización:** 16/03/2026
- **Notas do Developer:** 
    - Implementación de `ingest_fuga.py` con soporte para idempotencia (UPSERT) e filtros de busca.
    - Implementación de `enrich_authors.py` con scraping de BS4 para completar o catálogo científico sen necesidade de metadatos internos no XML.
    - Integración total con Supabase Auth/Storage/DB con novos campos de metadatos (Data e Lugar).
- **Enlace ao PR:** N/A (Direct commit)