# task018-presentation-layer

**Epic:** EPIC-005 - SystemIntegration
**Status:** Not Started
**Created:** 2026-03-16
**Branch:** ft/task018-presentation-layer

## 📊 Panel de Xestión
- **Estado:** [ ] Pendente
- **Prioridade:** Alta
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Integrar a interface do xestor de partituras na navegación principal de Pensa e xestionar o estado da vista.

## 🛠️ Pasos de Implementación Requiridos
1. **Xestión de Estado:** Crear os *Providers* ou *Notifiers* utilizando `flutter_riverpod`. A UI debe escoitar os cambios de estado (Loading, Error, Success) e renderizarse en consecuencia [4, 5].
2. **Navegación:** Configurar as novas rutas no provedor central de `go_router` de Pensa [4].
3. **UI Integration:** Engadir un novo *tab* (lapela) no `BottomNavigationBar` existente da app que dirixa á pantalla do catálogo de partituras.
4. **Branding:** Aplicar a paleta "tecno-orgánica" de Pensa (*Smart Blue* e *Soft Cyan*) usando compoñentes do cartafol `/lib/shared` cando sexa posible [3, 8].

## ✅ Criterios de Aceptación
- [ ] O novo tab de partituras está dispoñible no menú inferior.
- [ ] A inxección de dependencias do repositorio cara á UI realízase con Riverpod [4].
- [ ] A interface reacciona de forma fluída aos estados de carga e erro.
