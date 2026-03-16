# task002-supabase-setup

**Epic:** EPIC-001 - Infrastructure
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task002-supabase-setup

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** Antigravity (Senior Flutter Developer)
- **Revisor (QA/CTO):** USER
- **Prioridade:** Alta (Bloqueante para o resto da Fase 1)
- **Esforzo Estimado (Story Points / Horas):** 2 SP / 2-3 horas

## 🎯 Obxectivo
Levantar a infraestrutura base de backend utilizando Supabase para conectar a aplicación móbil. A elección desta plataforma débese a que nos proporciona unha base de datos relacional robusta (PostgreSQL), fundamental para establecer as complexas relacións da música tradicional (xéneros, autores, instrumentación, provincias) [1].

## 🧠 Contexto para o Desenvolvedor / Axente AI
Aínda non imos deseñar o esquema das táboas musicais (iso será a Tarefa 3). O foco desta tarefa é exclusivamente configurar o "proxecto contedor" na nube, obter as claves de acceso e inxectalas de maneira segura na base do código Flutter de Picado e Fusa. Lembra que Supabase xerará automaticamente as nosas APIs REST e GraphQL a partir do esquema de datos [2], polo que esta conexión inicial debe quedar perfectamente illada a nivel de seguridade e variables de contorno.

## 🛠️ Pasos de Implementación Requiridos

### 1. Creación do Proxecto en Supabase
* Acceder ao panel de control web de Supabase e inicializar un novo proxecto (Suxestión de nome: `xana-picado-fusa`).
* Seleccionar a rexión de servidor máis óptima (preferiblemente a máis próxima aos usuarios obxectivo, ex. Europa).
* Xerar un contrasinal robusto para a base de datos e gardalo no xestor de contrasinais do equipo.

### 2. Extracción de Credenciais
* Navegar á sección de "Project Settings" -> "API" en Supabase.
* Identificar e copiar a **Project URL**.
* Identificar e copiar a **anon / public key** (Chave pública).

### 3. Configuración de Variables de Contorno en Flutter
* No proxecto Flutter de "Picado e Fusa" (inicializado na Tarefa 1), instalar un paquete xestor de variables de contorno (como `flutter_dotenv`).
* Crear un ficheiro `.env` na raíz do proxecto.
* Engadir as credenciais copiadas ao ficheiro `.env`:
SUPABASE_URL=a_tua_url_copiada
SUPABASE_ANON_KEY=a_tua_chave_copiada

* Asegurarse expresamente de que o ficheiro .env está engadido ao .gitignore para non expor claves no repositorio.
* Modificar o ficheiro main.dart para inicializar a carga do .env antes da execución da app (ex. await dotenv.load(fileName: ".env");).

## ✅ Criterios de Aceptación (Definition of Done)
- [x] O proxecto xana-picado-fusa (picado-e-fusa) está activo no panel de Supabase.
- [x] As librerías necesarias para variables de contorno están instaladas no pubspec.yaml.
- [x] O ficheiro .env coa URL e a Anon Key está creado e protexido (.gitignore).
- [x] O proxecto Flutter compila sen erros e carga as variables correctamente ao arrincar.

## 💬 Comentarios e Notas (Post-Resolución)
Data de Finalización: 15/03/2026
Notas do Developer:
- Utilizouse o proxecto existente `picado-e-fusa` (ID: `aovhktycamzzyqdnecvt`) en Supabase.
- Instaladas dependencias `flutter_dotenv` e `supabase_flutter`.
- Configurado `.env` con `SUPABASE_URL` e `SUPABASE_ANON_KEY` (Publishable Key).
- O ficheiro `.env` foi engadido correctamente a `.gitignore`.
- Sincronizado `pubspec.yaml` para incluír o `.env` como asset.
- Refactorizado `main.dart` para inicialización asíncrona de Supabase.
Enlace ao PR: N/A - Desenvolvemento directo no repo.