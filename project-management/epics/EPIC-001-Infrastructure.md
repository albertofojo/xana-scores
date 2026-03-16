# EPIC-001: Infrastructure

## Descrición
Esta épica céntrase en establecer os cimentos técnicos da nova plataforma de partituras dixitais, que eventualmente se integrará como o "xestor de partituras" dentro da aplicación Pensa do ecosistema Xana [2]. O obxectivo é ter un proxecto móbil funcional conectado a un backend robusto e escalable baseado en Supabase, rexeitando alternativas NoSQL (como Firebase) en favor dunha estrutura relacional (PostgreSQL) que poida manexar a complexidade da música tradicional galega [3, 4].

## Tarefas (Kanban Cards)

### 1. Inicialización do Repositorio e Proxecto Móbil [FEITO]
* **Descrición:** Crear o proxecto base da aplicación móbil utilizando Flutter, garantindo a coherencia co ecosistema tecnolóxico de Pensa [1].
* **Criterios de Aceptación:**
  * Proxecto Flutter creado e compilando correctamente en simuladores iOS e Android.
  * Estrutura de cartafoles inicial definida (separación de UI, servizos, modelos).
  * Repositorio Git inicializado e primeira confirmación (commit) realizada.

### 2. Creación e Configuración da Instancia en Supabase [FEITO]
* **Descrición:** Levantar o contorno de backend en Supabase, aproveitando a súa natureza relacional e a súa compatibilidade con S3 para o almacenamento [3, 4].
* **Criterios de Aceptación:**
  * Proxecto creado no panel de Supabase.
  * Chaves de API (anon key, url) identificadas e gardadas nas variables de contorno do proxecto Flutter.

### 3. Definición do Esquema de Base de Datos (Core Musical) [FEITO]
* **Descrición:** Deseñar as táboas SQL iniciais para o catálogo de música. A música tradicional (xéneros, autores, provincias) modelarase de xeito relacional [3]. 
* **Criterios de Aceptación:**
  * Táboa `songs` (ou `partituras`) creada en PostgreSQL.
  * Campos definidos para soportar os tres formatos clave: rutas/URLs para o arquivo `MusicXML` (semántica e renderizado), o `MIDI` (reprodución) e o `PDF` (descarga estática) [5, 6].
  * Creación de táboas relacionais auxiliares se fose necesario (ex: `genres`, `authors`).

### 4. Motor de Inxesta de Datos [FEITO]
* **Descrición:** Desenvolver o sistema de carga automática de partituras e metadatos dende FUGA-ID e a Folkoteca Galega.
* **Criterios de Aceptación:**
  - Script de inxesta en Python operativo.
  - Almacenamento masivo de ficheiros XML no Storage de Supabase.
  - Enriquecemento automático de autores, data e lugar.

### 5. Configuración de Seguridade a Nivel de Fila (RLS)
* **Descrición:** Supabase xera APIs automaticamente, polo que a seguridade debe aplicarse na propia base de datos mediante Row Level Security [7].
* **Criterios de Aceptación:**
  * Políticas de lectura (SELECT) configuradas para que calquera usuario poida acceder ao catálogo xeral de partituras.
  * Políticas de escritura (INSERT/UPDATE/DELETE) restrinxidas unicamente a administradores ou procesos de inxesta internos.

### 6. Integración do SDK de Supabase no Cliente Flutter
* **Descrición:** Conectar o proxecto móbil co backend para poder consumir as APIs REST ou GraphQL xeradas automaticamente [7].
* **Criterios de Aceptación:**
  * Paquete `supabase_flutter` (ou equivalente) instalado e configurado na app.
  * Creación dun servizo básico na app capaz de facer unha consulta (fetch) de proba á táboa de partituras e imprimir o resultado na consola.

- **Status**: COMPLETED
- **Progress**: 100%