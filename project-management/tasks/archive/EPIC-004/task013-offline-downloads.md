# task013-offline-downloads

**Epic:** EPIC-004 - UXAndPolish
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task013-offline-downloads

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Alta
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Permitir ao usuario descargar o ficheiro PDF estático da partitura ao almacenamento local do seu dispositivo para poder consultalo ou imprimilo sen conexión a internet (offline) [1, 4].

## 🧠 Contexto para o Desenvolvedor / Axente AI
En contornas de música tradicional (festivais, romarías rurais), a conectividade adoita ser nula [5]. Aínda que o noso visor MusicXML necesita procesamento inicial, o PDF é a garantía de que o músico sempre terá acceso visual ao documento. A descarga obterase dende a ruta `pdf_path` da nosa base de datos Supabase.

## 🛠️ Pasos de Implementación Requiridos
1. **Xestión de Permisos:** Instalar e configurar os paquetes necesarios en Flutter (ex. `path_provider`, `permission_handler`, `dio` ou `http`) para escribir ficheiros no almacenamento do dispositivo (iOS e Android).
2. **Descarga dende Supabase Storage:** Crear un método no servizo que descargue o ficheiro dende a URL pública de Supabase baseándose no `pdf_path`.
3. **UI de Descarga:** Na barra superior (Top Bar) do visor de partituras, engadir un botón/icona de "Descargar PDF".
4. **Feedback Visual:** Mentres se descarga, mostrar un indicador de carga. Ao finalizar, mostrar un *SnackBar* ou diálogo nativo indicando a ruta onde se gardou o ficheiro, ou dar a opción de abrilo usando o visor do sistema.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] Os permisos do sistema operativo xestiónanse correctamente antes de descargar.
- [x] Ao pulsar o botón, o PDF descárgase e gárdase fisicamente no móbil.
- [x] A interface non se bloquea durante o proceso de descarga.
