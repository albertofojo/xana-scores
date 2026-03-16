# task012-search-filters

**Epic:** EPIC-004 - UXAndPolish
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task012-search-filters

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Alta
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Dotar á pantalla de catálogo dun buscador e un sistema de filtros avanzado que permita ao músico atopar partituras cruzando variables como xénero, autor e tonalidade [1].

## 🧠 Contexto para o Desenvolvedor / Axente AI
Ata agora listabamos todas as partituras. Agora debemos aproveitar a potencia da nosa arquitectura en Supabase (PostgreSQL). Como os nosos datos están modelados de forma relacional, podemos usar consultas SQL avanzadas (Joins) para filtrar rapidamente sen sobrecargar o dispositivo móbil [2, 3].

## 🛠️ Pasos de Implementación Requiridos
1. **Consultas Supabase:** No servizo `lib/services/` de Flutter, ampliar a consulta á táboa `songs` para que acepte parámetros opcionais de filtrado (ex. `eq('genre_id', id)` ou buscas de texto no `title`).
2. **UI de Filtros:** Na pantalla de catálogo (`catalog_screen.dart`), engadir unha barra de busca superior e un botón para abrir un panel (BottomSheet) cos filtros dispoñibles (Xénero, Tonalidade, Autor).
3. **Debounce na Busca:** Implementar un *debounce* (retardo de ~300ms) no campo de texto para non bombardear a API de Supabase con peticións por cada letra que o usuario teclee.
4. **Actualización de Estado:** Asegurar que a lista (`ListView.builder`) se actualiza reactivamente cando se aplican ou limpan os filtros.

## ✅ Criterios de Aceptación (Definition of Done)
- [ ] O usuario pode buscar cancións por título mediante texto libre.
- [ ] O usuario pode filtrar os resultados por un xénero específico (ex. "Muiñeiras") ou autor.
- [ ] A interface responde de xeito fluído e as peticións á base de datos están optimizadas.