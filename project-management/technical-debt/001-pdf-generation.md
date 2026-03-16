# Deuda Técnica #001: Ausencia de Ficheiros PDF e Xeración Dinámica

**Estado:** Aberta
**Prioridade:** Media
**Impacto:** UX / Funcionalidade Offline

## 📝 Descrición do Problema
Actualmente, a funcionalidade de descarga de partituras en formato PDF (Tarefa 13) non é operativa para o 100% do catálogo. O campo `pdf_path` na base de datos Supabase está baleiro e non existen os correspondentes ficheiros `.pdf` no storage.

A inxestión de datos inicial dende o dataset FUGA-ID e o scraping da Folkoteca Galega só contemplou a extracción e carga de ficheiros `.musicxml`.

## 📉 Impacto
- O usuario non pode descargar partituras para uso offline.
- A aplicación depende de que alguén suba manualmente un PDF por cada canción (máis de 1000 pezas).
- Inconsistencia entre o que o visor mostra (renderizado dinámico) e o que o usuario descarga (estático).

## 💡 Solución Ideal: Xeración "On-the-fly" (Just-in-Time)
En lugar de depender de ficheiros estáticos pre-cargados, o ideal é converter a partitura nun PDF a partir do MusicXML que xa temos.

### Alternativas de Implementación:
1. **Lado do Cliente (Flutter/WebView):**
   - Utilizar a función de impresión de OpenSheetMusicDisplay (OSMD) a través do WebView.
   - Usar un paquete como `printing` ou `html_to_pdf` para capturar o renderizado e gardalo como ficheiro.
   - **Pros:** Custo cero de servidor, respecta o zoom e a disposición que o usuario ve.
   - **Contras:** Carga de procesamento no móbil.

2. **Lado do Servidor (Edge Functions):**
   - Unha función en Supabase (Deno/Edge Functions) que reciba o XML e devolva un PDF usando bibliotecas como `verovio` ou un headless browser.
   - **Pros:** Centralizado, permite descarga directa dende URL sen abrir o visor.
   - **Contras:** Maior complexidade de infraestrutura.

## 🛠️ Accións Recomendadas
1. Investigar bibliotecas de conversión MusicXML -> PDF compatibles con Dart ou JS (para o WebView).
2. Se se opta por estáticos, crear un script en Python que use `musescore` (CLI) ou `lilypond` para xerar todos os PDFs localmente e subilos a Supabase.
3. Actualizar `ingest_fuga.py` para que soporte esta xeración automática no futuro.
