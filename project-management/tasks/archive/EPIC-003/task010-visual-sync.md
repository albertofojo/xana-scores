# task010-visual-sync

**Epic:** EPIC-003 - AudioPlayback
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task010-visual-sync

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** Antigravity (Axente AI)
- **Revisor (QA/CTO):** 
- **Prioridade:** Alta
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Vincular a progresión temporal da música (o audio) coa representación gráfica da partitura, logrando que un cursor resalte a nota exacta que está a soar.

## 🧠 Contexto para o Desenvolvedor / Axente AI
A sincronización entre a nota que soa e a nota resaltada na pantalla require unha arquitectura de eventos moi precisa [1]. Teoricamente, o motor de audio debe emitir eventos de tempo (en milisegundos ou tics MIDI) que se mapean aos IDs dos elementos gráficos (SVG) da partitura [1]. Afortunadamente, o reprodutor de audio integrado de OSMD xestiona esta sincronización de forma nativa, o cal é fundamental para cumprir co noso axustado prazo [1].

## 🛠️ Pasos de Implementación Requiridos
1. **Activación do Cursor:** No código JS, activouse `osmd.cursor.show()` ao inicializar o motor.
2. **Vinculación Audio-Cursor:** O `AudioPlayer` sincronízase automaticamente co cursor tras chamar a `audioPlayer.loadScore(osmd)`.
3. **Scroll Automático (Auto-Tracking):** Implementouse a función `followCursor()` en JS que monitoriza a posición do elemento SVG do cursor e move o viewport suavemente.
4. **Microinteraccións Visuais:** Estableceuse a cor do cursor ao *Smart Blue* (`#007BFF`) de Pensa.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] Cando se simula un avance de reprodución no JS, o cursor salta correctamente de nota en nota.
- [x] Se o cursor sae da área visible, a pantalla fai un scroll para seguilo.
- [x] O resaltado é fluído e axústase visualmente á nota activa en SVG.

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2026-03-16
- **Enlace ao PR:** N/A
- **Notas Técnicas:** A función `followCursor` execútase cada 200ms durante a reprodución para garantir que o músico sempre vexa a nota activa. Engadíronse os botóns de Play/Pause/Stop en Flutter para facilitar a proba desta sincronización.
