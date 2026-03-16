# task019-osmd-pulso-integration

**Epic:** EPIC-005 - SystemIntegration
**Status:** Not Started
**Created:** 2026-03-16
**Branch:** ft/task019-osmd-pulso-integration

## 📊 Panel de Xestión
- **Estado:** [ ] Pendente
- **Prioridade:** Crítica
- **Esforzo Estimado:** 5 SP

## 🎯 Obxectivo
Garantir que o visor de partituras (OSMD en WebView) renderice correctamente a 60 FPS mentres a aplicación procesa a telemetría Bluetooth do sensor Pulso en segundo plano sen bloqueos.

## 🛠️ Pasos de Implementación Requiridos
1. **Visor de Partituras:** Importar a implementación do WebView con OpenSheetMusicDisplay e os *JavascriptChannels*.
2. **Optimización do fío principal (Critical):** O sensor Pulso envía paquetes JSON por Bluetooth entre 5 e 10Hz [4, 9]. O parseo destes datos (`TemperoData` ou `PressureStability`) non debe bloquear o *render* da partitura. 
3. **Uso de Constantes:** Utilizar construtores `const` en todos os widgets da pantalla de partituras para evitar reconstrucións (rebuilds) innecesarias cando os *Providers* do Bluetooth emitan novos valores [9].
4. Se o parseo do JSON do hardware ou a carga do `.musicxml` resulta pesada, derivar o traballo á función `compute()` ou a un *Isolate* (fío secundario en Dart).

## ✅ Criterios de Aceptación
- [ ] A partitura é perfectamente lexible na pantalla.
- [ ] Durante a lectura da partitura, o sistema pode recibir datos do sensor simulado (`MockPulsoRepository`) sen perda de *frames* (60 FPS estables) [4, 9].
