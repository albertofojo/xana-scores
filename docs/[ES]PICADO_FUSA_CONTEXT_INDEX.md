# Índice de Contenido - Picado e Fusa (Gestor de Partituras)

Este proyecto, **Picado e Fusa**, es el motor especializado en partituras digitales para el ecosistema XANA. Proporciona una experiencia de interpretación musical interactiva, integrada con las capacidades de telemetría de XANA Pensa.

---

## 1. Misión y Valor de Negocio
El objetivo principal es transformar la interpretación de gaita en una experiencia digital fluida:
*   **Visualización Dinámica:** Renderización de partituras de alta fidelidad usando OSMD (OpenSheetMusicDisplay).
*   **Acompañamiento Musical:** Reproducción de audio con sonido real de gaita (SoundFonts .sf2) sincronizado con la partitura.
*   **Adaptabilidad:** Soporte de temas (claro/oscuro) que se sincronizan entre la interfaz Flutter y el visualizador web.
*   **Integración de Datos:** Uso de Supabase para la gestión centralizada de partituras y Firebase para autenticación segura.

---

## 2. Arquitectura Técnica
La solución utiliza una arquitectura híbrida para maximizar el rendimiento y la calidad visual:

### 🚀 Core de Renderización (WebView)
*   **OSMD:** Motor base para renderizar archivos MusicXML de forma vectorial.
*   **Canal de Comunicación:** Comunicación bidireccional entre Dart y JavaScript para controlar la reproducción, el zoom y el tema.
*   **Assets Web:** Encapsulados dentro de la aplicación para garantizar el funcionamiento offline y el rendimiento local.

### 💾 Gestión de Datos (Supabase)
*   **Supabase Sheet Music Repository:** Almacenamiento y recuperación de partituras usando el SDK de Supabase.
*   **Seguridad:** Configuración de Row Level Security (RLS) para proteger el contenido de los usuarios.

### 🎨 Experiencia de Usuario (Flutter)
*   **SheetMusicViewerScreen:** Pantalla principal que unifica los controles de reproducción (Play/Pause, Zoom, Tempo) con el visualizador.
*   **Controles Personalizados:** Botones con etiquetas claras e iconografía consistente con el tema elegido.

---

## 3. Relación con XANA Pensa
Picado e Fusa actúa como el módulo de **"Gestión de Repertorio"** mencionado en la hoja de ruta de XANA Pensa.
*   **Entrada de Datos:** XANA Pensa gestiona los instrumentos; Picado e Fusa gestiona lo que se toca con esos instrumentos.
*   **Próxima fase:** Integrar la telemetría de respiración de XANA Pensa directamente en la visualización de la partitura en Picado e Fusa para un feedback de práctica total.

---

## 4. Equipo y Desarrollo
Desarrollado por **Antigravity AI** siguiendo las guías técnicas del proyecto XANA.

*Proyecto Picado e Fusa - 2026*
