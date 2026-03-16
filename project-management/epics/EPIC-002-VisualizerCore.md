# EPIC-002: VisualizerCore

**Módulo:** Picado e Fusa (Ecosistema Pensa / XANA)
**Duración Estimada:** 1 Semana (Días 8 a 14 do plan estratéxico)

## 📖 Descrición (User Story de Alto Nivel)
Como músico tradicional, quero poder navegar polo meu catálogo de partituras dixitais e visualizalas na miña pantalla cun renderizado responsivo e de alta calidade, para poder lelas e ensaialas comodamente dende o meu dispositivo móbil sen depender de PDFs estáticos.

## 🎯 Obxectivos de Negocio e Técnicos
O obxectivo principal desta épica é integrar o motor de renderizado que transformará os ficheiros simbólicos (`MusicXML`) recuperados do noso backend (Supabase) nunha representación visual estética e correcta [1, 3]. 
A nivel técnico, o reto principal é a **optimización do rendemento**: o usuario debe poder navegar pola lista de partituras e abrir calquera delas en **menos dun segundo** [2].

Para lograr isto no noso stack de Flutter, utilizaremos **OpenSheetMusicDisplay (OSMD)** apoiado no motor VexFlow [3, 4]. Dado que OSMD é unha tecnoloxía baseada en web/JS, a estratexia en Flutter será integrala mediante un WebView altamente optimizado ou unha ponte de comunicación (bridge) nativa [5, 6]. 

## 🚀 Alcance (In Scope)
*   **Listaxe de Repertorio:** Creación da pantalla de catálogo que consome a API de Supabase para mostrar as cancións dispoñibles.
*   **Motor de Renderizado:** Integración de OSMD na aplicación Flutter [2].
*   **Modo de Rendemento:** Activación obrigatoria do "Performance Mode" en OSMD (renderizado SVG en lugar de Canvas) para acadar melloras de velocidade do 30% ao 60% e garantir tempos de carga instantáneos [3].
*   **Renderizado Responsivo:** Os saltos de liña e compases deben axustarse automaticamente ao ancho da pantalla do dispositivo (modo retrato e paisaxe) [7].
*   **Controis Básicos:** Implementación de controis táctiles para zoom e navegación por páxinas [2].

## ❌ Fóra de Alcance (Out of Scope)
*   Reprodución de audio MIDI ou síntese con SoundFonts (Isto pertence á Fase 3) [2].
*   Descarga de ficheiros PDF para uso offline (Isto pertence á Fase 4) [8].
*   Sincronización do cursor musical en tempo real (Pertence á Fase 3) [2, 9].

## ✅ Criterios de Aceptación da Épica (Epic Definition of Done)
- [x] O usuario pode ver unha listaxe funcional das partituras inxestadas na Fase 1.
- [x] Ao tocar unha partitura, a pantalla de detalle ábrese renderizando o `MusicXML` en menos de 1 segundo [2].
- [x] A partitura adáptase visualmente se o usuario xira o teléfono (Portrait/Landscape) [7].
- [x] O usuario pode facer zoom e navegar polas páxinas da partitura sen bloqueos na interface (manteñendo frames constantes) [2, 5].


- **Status**: COMPLETED
- **Progress**: 100%