# task017-data-layer

**Epic:** EPIC-005 - SystemIntegration
**Status:** Completed
**Created:** 2026-03-16
**Finished:** 2026-03-24
**Branch:** ft/task017-data-layer

## 📊 Panel de Xestión
- **Estado:** [x] Finalizado
- **Prioridade:** Alta
- **Esforzo Estimado:** 4 SP

## 🎯 Obxectivo
Implementar a conexión á base de datos relacional de Supabase (PostgreSQL) inxectando de forma segura as credenciais do usuario autenticado mediante Firebase.

## 🛠️ Pasos de Implementación Requiridos
1. **Data Transfer Objects (DTOs):** Crear os DTOs para parsear o JSON que vén de Supabase usando `freezed` e `json_serializable` [3, 5].
2. **Implementación do Repositorio:** Crear `SupabaseSheetMusicRepository` que implemente a interface do dominio [3].
3. **Ponte de Autenticación:** O repositorio debe ler o estado actual do usuario de Firebase Auth. O `uid` de Firebase utilizarase para facer as consultas RLS (Row Level Security) á base de datos de Supabase para recuperar as partituras e Setlists dese usuario [4, 6, 7].
4. **Xeración de Código:** Executar o comando `flutter pub run build_runner build --delete-conflicting-outputs` para xerar os ficheiros `.g.dart` e `.freezed.dart` [5].

## ✅ Criterios de Aceptación
- [x] Os DTOs serialízanse correctamente cos datos de Supabase.
- [x] As peticións a Supabase fanse verificando previamente o `uid` de Firebase Auth.
- [x] Os fallos de rede ou permisos mapeanse correctamente a obxectos `Failure` do core de Pensa [3, 5].
