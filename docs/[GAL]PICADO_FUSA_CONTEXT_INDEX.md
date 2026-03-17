# Índice de Contido - Picado e Fusa (Xestor de Partituras)

Este proxecto, **Picado e Fusa**, é o motor especializado en partituras dixitais para o ecosistema XANA. Proporciona unha experiencia de interpretación musical interactiva, integrada coas capacidades de telemetría de XANA Pensa.

---

## 1. Misión e Valor de Negocio
O obxectivo principal é transformar a interpretación de gaita nunha experiencia dixital fluída:
*   **Visualización Dinámica:** Renderización de partituras de alta fidelidade usando OSMD (OpenSheetMusicDisplay).
*   **Acompañamento Musical:** Reprodución de audio con son real de gaita (SoundFonts .sf2) sincronizado coa partitura.
*   **Adaptabilidade:** Soporte de temas (claro/escuro) que se sincronizan entre a interface Flutter e o visualizador web.
*   **Integración de Datos:** Uso de Supabase para a xestión centralizada de partituras e Firebase para autenticación segura.

---

## 2. Arquitectura Técnica
A solución utiliza unha arquitectura híbrida para maximizar o rendemento e a calidade visual:

### 🚀 Core de Renderización (WebView)
*   **OSMD:** Motor base para renderizar ficheiros MusicXML de forma vectorial.
*   **Canle de Comunicación:** Comunicación bidireccional entre Dart e JavaScript para controlar a reprodución, o zoom e o tema.
*   **Assets Web:** Encapsulados dentro da aplicación para garantir o funcionamento offline e o rendemento local.

### 💾 Xestión de Datos (Supabase)
*   **Supabase Sheet Music Repository:** Almacenamento e recuperación de partituras usando o SDK de Supabase.
*   **Seguridade:** Configuración de Row Level Security (RLS) para protexer o contido dos usuarios.

### 🎨 Experiencia de Usuario (Flutter)
*   **SheetMusicViewerScreen:** Pantalla principal que unifica os controis de reprodución (Play/Pause, Zoom, Tempo) co visualizador.
*   **Controis Personalizados:** Botóns con etiquetas claras e iconografía consistente co tema escollido.

---

## 3. Relación con XANA Pensa
Picado e Fusa actúa como o módulo de **"Xestión de Repertorio"** mencionado na folla de ruta de XANA Pensa.
*   **Entrada de Datos:** XANA Pensa xestiona os instrumentos; Picado e Fusa xestiona o que se toca con eses instrumentos.
*   **A vindeira fase:** Integrar a telemetría de respiración de XANA Pensa directamente na visualización da partitura en Picado e Fusa para un "feedback" de práctica total.

---

## 4. Equipo e Desenvolvemento
Desenvolvido por **Antigravity AI** seguindo as guías técnicas do proxecto XANA.

*Proxecto Picado e Fusa - 2026*
