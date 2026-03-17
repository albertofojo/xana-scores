# Content Index - Picado e Fusa (Sheet Music Manager)

This project, **Picado e Fusa**, is the specialized digital sheet music engine for the XANA ecosystem. It provides an interactive musical interpretation experience, integrated with XANA Pensa's telemetry capabilities.

---

## 1. Mission & Business Value
The primary goal is to transform bagpipe performance into a seamless digital experience:
*   **Dynamic Visualization:** High-fidelity sheet music rendering using OSMD (OpenSheetMusicDisplay).
*   **Musical Accompaniment:** Audio playback with real bagpipe sound (.sf2 SoundFonts) synchronized with the score.
*   **Adaptability:** Support for themes (light/dark) synchronized between the Flutter interface and the web visualizer.
*   **Data Integration:** Use of Supabase for centralized sheet music management and Firebase for secure authentication.

---

## 2. Technical Architecture
The solution uses a hybrid architecture to maximize performance and visual quality:

### 🚀 Rendering Core (WebView)
*   **OSMD:** Base engine for vector rendering of MusicXML files.
*   **Communication Channel:** Two-way communication between Dart and JavaScript to control playback, zoom, and theme.
*   **Web Assets:** Encapsulated within the application to ensure offline functionality and local performance.

### 💾 Data Management (Supabase)
*   **Supabase Sheet Music Repository:** Storage and retrieval of scores using the Supabase SDK.
*   **Security:** Row Level Security (RLS) configuration to protect user content.

### 🎨 User Experience (Flutter)
*   **SheetMusicViewerScreen:** Main screen unifying playback controls (Play/Pause, Zoom, Tempo) with the visualizer.
*   **Custom Controls:** Buttons with clear labels and iconography consistent with the chosen theme.

---

## 3. Relationship with XANA Pensa
Picado e Fusa acts as the **"Repertoire Management"** module mentioned in the XANA Pensa roadmap.
*   **Data Input:** XANA Pensa manages instruments; Picado e Fusa manages what is played with those instruments.
*   **Next Phase:** Integrate XANA Pensa's breath telemetry directly into the sheet music visualization in Picado e Fusa for total practice feedback.

---

## 4. Team & Development
Developed by **Antigravity AI** following the technical guidelines of the XANA project.

*Picado e Fusa Project - 2026*
