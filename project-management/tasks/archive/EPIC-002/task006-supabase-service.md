# task006-supabase-service

**Epic:** EPIC-002 - VisualizerCore
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task006-supabase-service

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Crítica
- **Esforzo Estimado:** 5 SP

## 🎯 Obxectivo
Establecer a infraestrutura técnica para poder renderizar partituras. Dado que utilizaremos OpenSheetMusicDisplay (OSMD) e VexFlow (tecnoloxías JS/Web) para acadar unha calidade profesional [1, 6], necesitamos integralo en Flutter mediante un WebView altamente optimizado con comunicación bidireccional [2].

## 🧠 Contexto para o Desenvolvedor / Axente AI
Esta é a tarefa máis delicada da fase. Non uses paquetes obsoletos de renderizado en Flutter. A directriz arquitectónica é incrustar OSMD. Para non depender da rede na carga do motor web, os ficheiros `.html` e `.js` de OSMD deben estar embebidos localmente dentro dos *assets* da aplicación móbil Flutter. 

## 🛠️ Pasos de Implementación Requiridos
1. **Configuración de Assets Web:** Crear un cartafol `assets/web/` na raíz do proxecto. Dentro, crear un ficheiro `index.html` que importe a librería OSMD (podes descargar o bundle minificado ou usar CDN temporalmente).
2. **Setup do WebView:** Instalar o paquete oficial `webview_flutter` (ou `flutter_inappwebview` se o modelo o prefire para mellor control de JS).
3. **Creación do Visor (UI):** Crear a pantalla `lib/ui/screens/score_viewer_screen.dart`. Esta pantalla debe recibir o `id` da canción dende o catálogo e reservar o 80% do seu espazo en pantalla para o widget do WebView [7].
4. **Ponte Dart-JS (Bridge):** Configurar `JavascriptChannels` para que Flutter poida enviar mensaxes ao JS (ex: "Renderiza este XML") e JS poida responder a Flutter (ex: "Renderizado completado").

## ✅ Criterios de Aceptación (Definition of Done)
- [ ] O ficheiro HTML local con OSMD carga correctamente dentro do WebView en Flutter.
- [ ] A canle de comunicación entre Dart e Javascript está funcionando (probado cunha mensaxe de log).
- [ ] A navegación entre a Pantalla de Catálogo e o Visor flúe sen *crashes*.

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2026-03-16
- **Enlace ao PR:** 