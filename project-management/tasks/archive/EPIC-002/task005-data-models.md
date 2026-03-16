# task005-data-models

**Epic:** EPIC-002 - VisualizerCore
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task005-data-models

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Alta
- **Esforzo Estimado:** 2 SP

## 🎯 Obxectivo
Crear a pantalla principal da aplicación onde o usuario poida ver a listaxe de todas as partituras inxestadas na Fase 1. Esta vista debe consumir os datos directamente dende a base de datos PostgreSQL en Supabase.

## 🧠 Contexto para o Desenvolvedor / Axente AI
Aínda non imos renderizar partituras. O obxectivo é unicamente mostrar a listaxe. A UI debe ser minimalista, seguindo o estilo "tecno-orgánico" de Pensa: uso de tipografía *Sans-serif* (ex. Inter) para a claridade, soporte estrito para Modo Escuro adaptativo e un uso amplo dos espazos en branco [3-5].

## 🛠️ Pasos de Implementación Requiridos
1. **Servizo de Datos:** No cartafol `lib/services/`, crear un método que faga un `SELECT` á táboa `songs` (creada na Fase 1) a través do SDK de Supabase, recuperando campos clave como `id`, `title`, e as relacións `genre_id` e `author_id`.
2. **Modelo de Datos:** Crear a clase de modelo `Song` no cartafol `lib/models/` para mapear o JSON devolto por Supabase.
3. **UI do Catálogo:** Crear a pantalla `lib/ui/screens/catalog_screen.dart`. Utilizar un `ListView.builder` para renderizar as cancións de forma eficiente.
4. **Estilo Visual:** Cada elemento da lista (Card/ListTile) debe mostrar o Título e o Xénero. Aplicar as cores corporativas (Smart Blue / Soft Cyan para os detalles de UI) e asegurar que se visualiza correctamente en fondos escuros para situacións de ensaio [3, 4].

## ✅ Criterios de Aceptación (Definition of Done)
- [ ] A app fai "fetch" das partituras dende Supabase sen erros de parseo.
- [ ] A listaxe móstrase correctamente na pantalla seguindo o branding de Pensa.
- [ ] Ao tocar un elemento da listaxe, lánzase un `print()` na consola co ID da partitura (a navegación real farase na Tarefa 6).

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2026-03-16
- **Enlace ao PR:** 