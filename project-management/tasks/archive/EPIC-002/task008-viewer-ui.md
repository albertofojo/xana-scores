# task008-viewer-ui

**Epic:** EPIC-002 - VisualizerCore
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task008-viewer-ui

## 📊 Panel de Xestión (Team Management)
- **Estado:** [x] Rematada | [ ] Pendente | [ ] Activa | [ ] En Revisión | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Media
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Rematar a interface do visor de partituras (Pensa UI), engadindo controis táctiles ergonómicos e fluídos para a navegación polo documento sen bloquear o renderizado.

## 🧠 Contexto para o Desenvolvedor / Axente AI
Pensa está pensada para músicos en activo. A ergonomía require controis na parte inferior para fácil acceso cos polgares, e unha xerarquía visual onde o Título e a Tonalidade estean na parte superior [7]. O motor JS Hermes / WebView debe asegurar que a navegación táctil ou o zoom manteña unha taxa de frames estable [2]. **Non implementes audio nin playbacks aínda.**

## 🛠️ Pasos de Implementación Requiridos
1. **Layout do Visor:** Estruturar a pantalla con Flutter: 
   - Top Bar: Botón *Back*, Título da Canción, Xénero (Metadatos clave) [7].
   - Corpo Central (80%): O WebView da Tarefa 7.
   - Bottom Bar: Controis sobredimensionados usando *Glassmorphism* (transparencias / blurs) se é posible sen afectar o rendemento [3, 7].
2. **Implementación do Zoom:** Engadir botóns de `+` e `-` (ou soporte para o xesto *Pinch to Zoom* mapeado ao WebView) que envíen ordes a OSMD para escalar o tamaño da partitura (ex. `osmd.zoom = 1.2; osmd.render();`).
3. **Paxinación:** Engadir botóns ou *swipes* para navegar á páxina seguinte/anterior se a partitura ten múltiples sistemas que superan a altura da pantalla [9].

## ✅ Criterios de Aceptación (Definition of Done)
- [x] A xerarquía de UI coincide co especificado (Top metadatos, Corpo 80%, Bottom controis) [7].
- [x] O usuario pode facer zoom in/out sen distorsión grave do debuxo.
- [x] O usuario pode navegar polas páxinas da partitura comodamente.
- [x] Todas as chamadas de UI actúan de forma asíncrona sen conxelar a interface en Flutter.

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2024-03-16
- **Enlace ao PR:** 