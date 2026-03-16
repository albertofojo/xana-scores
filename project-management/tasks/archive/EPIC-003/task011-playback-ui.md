# task011-playback-ui

**Epic:** EPIC-003 - AudioPlayback
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task011-playback-ui

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** Antigravity (Axente AI)
- **Revisor (QA/CTO):** 
- **Prioridade:** Alta
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Rematar a interface do usuario engadindo controis físicos de reprodución que se comuniquen en tempo real co motor de audio e visualización embebido no WebView.

## 🧠 Contexto para o Desenvolvedor / Axente AI
Pensa está deseñada con foco na ergonomía para o músico. Por iso, os controis de reprodución e o metrónomo deben estar accesibles rapidamente na parte inferior da pantalla [3]. Débese aplicar a estética *tecno-orgánica*: uso de botóns sobredimensionados para facilitar o toque durante unha actuación e pequenos efectos de *Glassmorphism* (transparencias) na barra inferior [4].

## 🛠️ Pasos de Implementación Requiridos
1. **Interface Inferior (Bottom Bar):** Implementouse unha barra con `BackdropFilter` (blur) e botóns estilizados con `PensaColors.smartBlue`.
2. **Ponte de Comunicación (JavascriptChannels):** 
   - Flutter -> JS: Comandos `play`, `pause`, `stop` (reset do cursor).
   - JS -> Flutter: Evento `PLAYBACK_FINISHED` para sincronizar o estado do botón Play/Pause.
3. **Xestión de Estados en Flutter:** Uso de `_isPlaying` para alternar iconas e animar o botón principal.
4. **Pulido Visual:** Micro-animacións de escala e cor usando `AnimatedContainer` e `InkWell` para dar feedback táctil.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] A barra de controis inferior está implementada con botóns grandes e estilo *Glassmorphism*.
- [x] Ao premer Play en Flutter, a música soa usando o `.sf2` e o cursor móvese pola partitura.
- [x] Ao premer Pause/Stop, tanto o audio como o cursor detéñense ao instante.
- [x] A UI actualízase correctamente cando a canción remata de forma natural (vía eventos `postMessage`).

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2026-03-16
- **Enlace ao PR:** N/A
- **Notas Técnicas:** 
  - A comunicación bidireccional no Web logrouse mediante a captura do evento `message`.
  - Corrixido o `ReferenceError: OsmdAudioPlayer` mediante un sistema de retentativas en JS para agardar á carga do CDN.
  - Corrixido o erro `reload is not implemented` en Flutter Web redirixindo a carga do controlador ao URL base do asset.
  - Actualizado OSMD á versión **1.9.7**.
  - **RESOLVIDO**: Repeticións musicais (voltas 1 e 2) mediante un hack de unificación de `Sheet.repetitions` en `index.html`.
  - **DÉBEDA TÉCNICA**: O son da gaita (MIDI Mapping) segue fallando no reprodutor desactualizado, quedando pendente para unha futura épica segundo o documento [audio-instrument-issue.md](../../technical-debt/audio-instrument-issue.md).