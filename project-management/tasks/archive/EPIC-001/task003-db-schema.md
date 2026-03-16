# task003-db-schema

**Epic:** EPIC-001 - Infrastructure
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task003-db-schema

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** Antigravity (Senior Flutter Developer)
- **Revisor (QA/CTO):** USER
- **Prioridade:** Alta (Core do negocio)
- **Esforzo Estimado (Story Points / Horas):** 3 SP / 3-4 horas

## 🎯 Obxectivo
Deseñar e despregar o esquema relacional inicial en PostgreSQL (Supabase) para o catálogo de partituras de "Picado e Fusa". O obxectivo é crear unha estrutura que soporte a complexidade da música tradicional galega (autores, xéneros, provincias) e os tres formatos de ficheiros necesarios para o funcionamento da plataforma [1, 3].

## 🧠 Contexto para o Desenvolvedor / Axente AI
A música tradicional galega non encaixa ben nunha base de datos documental simple debido ás súas múltiples relacións; unha peza pode ser unha "muiñeira" (xénero) recompilada nunha "provincia" específica e ter múltiples "variantes" [1]. Ademais, cada partitura na nosa plataforma non é un único ficheiro, senón que precisa de tres formatos esenciais para o ecosistema móbil: 
1. **MusicXML:** O estándar da industria que usaremos para extraer a semántica da partitura, permitir o renderizado responsivo en pantalla e a transposición dinámica [4].
2. **MIDI:** Un ficheiro lixeiro imprescindible para alimentar o noso futuro motor de audio e permitir a sincronización do cursor coa nota [5, 6].
3. **PDF:** O formato estático para que o músico poida descargalo e imprimilo [4, 5].

## 🛠️ Pasos de Implementación Requiridos

### 1. Creación de Táboas Relacionais Auxiliares (Catálogos)
No editor SQL de Supabase, crear as táboas de catálogo que alimentarán os metadatos das cancións.
*   Crear a táboa `genres` (ex. campos: `id`, `name` para almacenar Muiñeiras, Xotas, Alalás, etc.) [1].
*   Crear a táboa `authors_compilers` (ex. campos: `id`, `name`, `biography`).
*   Crear a táboa `regions` ou `provinces` (ex. campos: `id`, `name`).

### 2. Creación da Táboa Principal (`songs` ou `sheet_music`)
Deseñar a táboa central que albergará o repertorio, establecendo claves foráneas (Foreign Keys) coas táboas auxiliares creadas no paso anterior.
Campos obrigatorios a incluír:
*   `id` (UUID, Primary Key).
*   `title` (String).
*   `genre_id` (Foreign Key).
*   `author_id` (Foreign Key).
*   `region_id` (Foreign Key).
*   `time_signature` (String, ex. "6/8").
*   `key_signature` (String, Tonalidade orixinal).

### 3. Definición de Campos de Almacenamento (Storage URLs)
Dentro da táboa principal `songs`, engadir os campos que gardarán as rutas (paths) aos ficheiros aloxados nos buckets (S3-compatible) de Supabase [2, 3]:
*   `musicxml_path` (Ruta ao ficheiro .musicxml ou .xml).
*   `midi_path` (Ruta ao ficheiro .mid ou .midi).
*   `pdf_path` (Ruta ao ficheiro .pdf).

### 4. Documentación como Código (Migration)
*   Copiar todo o código SQL xerado para a creación destas táboas.
*   No proxecto Flutter, crear un cartafol `supabase/migrations/` (se se usa a CLI de Supabase) ou un ficheiro `database_schema.sql` na raíz do proxecto para manter o control de versións da infraestrutura de datos.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] O script SQL está creado e gardado no repositorio (`supabase/migrations/`) para manter o control de versións do esquema.
- [x] As táboas relacionais (`genres`, `authors_compilers`, `regions`) están despregadas en Supabase [1].
- [x] A táboa principal `songs` está creada con claves foráneas correctas.
- [x] A táboa `songs` contén os campos específicos para os ficheiros `MusicXML`, `MIDI` e `PDF` [3].

---

## 💬 Comentarios e Notas (Post-Resolución)
- **Data de Finalización:** 16/03/2026
- **Notas do Developer:** 
    - Esquema Postgres deseñado con integridade relacional.
    - Implementada a táboa `songs` con soporte para rutas de `Supabase Storage`.
    - Engadido seed data inicial para as provincias galegas e os principais xéneros (Muiñeira, Xota, etc.).
    - Migración gardada en `picado_fusa/supabase/migrations/20240316000000_core_musical_schema.sql`.
- **Enlace ao PR:** N/A