# task009-audio-engine

**Epic:** EPIC-003 - AudioPlayback
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task009-audio-engine

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** Antigravity (Axente AI)
- **Revisor (QA/CTO):** 
- **Prioridade:** Crítica
- **Esforzo Estimado:** 4 SP

## 🎯 Obxectivo
Configurar o motor de síntese de audio para a partitura renderizada, cargando mostras reais de instrumentos no canto dos sons xenéricos do sistema operativo.

## 🧠 Contexto para o Desenvolvedor / Axente AI
Para obter un son de gaita galega auténtico, é unha directriz estrita evitar o sintetizador MIDI predeterminado dos sistemas operativos, xa que adoita ofrecer sons de moi baixa calidade [2]. A estratexia arquitectónica esixe o uso de *SoundFonts* (`.sf2`) que conteñan mostras reais [2]. Existen SoundFonts de alta calidade como "bagpipes-kcb.sf2" que ofrecen unha experiencia satisfactoria para o estudo [1]. Utilizaremos o reprodutor de audio integrado que proporciona OSMD [1].

## 🛠️ Pasos de Implementación Requiridos
1. **Xestión de Assets:** Descargado o ficheiro `bagpipes-kcb.sf2` e engadido a `assets/audio/`. Declarado no `pubspec.yaml`.
2. **Exposición ao WebView:** Flutter le o ficheiro como bytes, convérteo a Base64 e envíao ao JS via `localStorage` (Web) ou `runJavaScript` (Móbil).
3. **Inicialización en JS:** Engadida a biblioteca `osmd-audio-player` e inicializada a clase `OsmdAudioPlayer`.
4. **Carga do SoundFont:** Implementada a conversión de Base64 a Blob URL en JS para que o player poida cargar o soundfont personalizado.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] O ficheiro `.sf2` cárgase con éxito na memoria da aplicación.
- [x] A instancia do `AudioPlayer` de OSMD está inicializada sen erros de consola JS.
- [x] O motor está listo para recibir comandos de reprodución co son personalizado.

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2026-03-16
- **Enlace ao PR:** N/A (Implementación directa)
- **Notas Técnicas:** Usouse a biblioteca `osmd-audio-player` dende CDN. A comunicación faise mediante Base64 para evitar problemas de orixe co sistema de ficheiros local.
