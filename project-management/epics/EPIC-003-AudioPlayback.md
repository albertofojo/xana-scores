# EPIC-003: AudioPlayback

**Módulo:** Picado e Fusa (Ecosistema Pensa / XANA)
**Duración Estimada:** 1 Semana (Días 15 a 21 do plan estratéxico)

## 📖 Descrición (User Story de Alto Nivel)
Como músico tradicional, quero poder darlle ao "Play" mentres vexo unha partitura (ex. unha muiñeira) para escoitar como soa cun son realista de gaita galega, e ver un cursor que se move síncronamente sobre as notas, para poder guiarme, aprender a melodía e ensaiar o meu tempero.

## 🎯 Obxectivos de Negocio e Técnicos
O obxectivo principal desta épica é integrar un motor de síntese de audio e sincronizalo co motor de renderizado visual (OSMD) integrado na Fase 2 [1]. 
A nivel técnico, o reto ten dúas frontes:
1.  **Calidade do Son:** Evitar o sintetizador MIDI predeterminado do sistema operativo, que soa artificial. Debemos cargar arquivos *SoundFonts (.sf2)* (como `bagpipes-kcb.sf2` ou similares de alta calidade) que conteñan mostras reais de gaita e percusión tradicional [2, 3].
2.  **Sincronización:** Lograr unha arquitectura de eventos precisa onde os tics de tempo do audio se mapeen cos IDs dos elementos gráficos (SVG) da partitura, logrando que o cursor resalte a nota exacta que está a soar nese instante [3].

## 🚀 Alcance (In Scope)
*   **Motor de Síntese MIDI:** Implementación de carga de arquivos `.sf2` (SoundFonts) na aplicación [1].
*   **Sincronización Nota-Cursor:** Conexión dos eventos de tempo do audio coa representación gráfica de OSMD [3].
*   **Controis de Reprodución:** Engadir botóns de Play, Pause e Stop na UI inferior da pantalla de visualización.
*   **Soporte de Audio Integrado:** Avaliar e utilizar o reprodutor de audio nativo que proporciona OSMD, xa que xestiona a sincronización de forma nativa e é un factor decisivo para cumprir o prazo de 30 días [3]. Se fose necesario máis control dende Flutter, utilizar paquetes como `flutter_midi_pro` [2, 4].

## ❌ Fóra de Alcance (Out of Scope)
*   Gravación do audio do usuario tocando por riba (Isto pertence a futuras integracións de gamificación) [5].
*   Edición da partitura en tempo real (A plataforma é de lectura e reprodución, non un editor complexo).
*   Descargas offline completas (PDFs e empaquetado para sen conexión, que pertence á Fase 4) [6].

## ✅ Criterios de Aceptación da Épica (Epic Definition of Done)
- [x] O usuario pode pulsar un botón de "Play" ao ter unha partitura aberta.
- [x] A reprodución de audio iníciase utilizando un SoundFont (`.sf2`) de gaita, evitando os sons MIDI por defecto.
- [x] O sistema visual resalta a nota correspondente (cursor) en tempo real mentres avanza o audio.
- [x] A interface permite o control total (Play/Pause/Stop) e non se conxela durante a reprodución.

- **Status**: COMPLETED
- **Progress**: 100%