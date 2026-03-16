# task015-performance-audit

**Epic:** EPIC-004 - UXAndPolish
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task015-performance-audit

## 📊 Panel de Xestión (Team Management)
- **Estado:** [ ] Pendente | [ ] Activa | [ ] En Revisión | [x] Rematada | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Crítica
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Garantir que a aplicación poida ser utilizada en dispositivos móbiles de gama baixa sen *crashes* e cunha taxa de frames estable de 60 FPS, especialmente na reprodución e desprazamento visual [1].

## 🧠 Contexto para o Desenvolvedor / Axente AI
O procesamento de ficheiros MusicXML e SoundFonts (.sf2) consome bastante memoria RAM. O noso reto é asegurar que a ponte (bridge) entre Flutter e o WebView onde se executa OSMD e o JS non xere *memory leaks* (fugas de memoria) e que o desprazamento resulte fluído [1, 6].

## 🛠️ Pasos de Implementación Requiridos
1. **Profiling en Flutter:** Empregar o Flutter DevTools (separador de *Performance* e *Memory*) para detectar posibles gargalos de pescozo. Testear cargando partituras grandes e facendo un uso intensivo do zoom e a reprodución.
2. **Validación en WebView:** Comprobar que o recolector de lixo (Garbage Collector) de JS no WebView funciona correctamente cando o usuario cambia entre diferentes cancións. Forzar a destrución da instancia antiga de OSMD antes de cargar unha nova.
3. **Optimización de Assets:** Asegurarse de que os ficheiros embebidos (o .sf2 e os logos/iconas de Pensa) están comprimidos e ocupan o mínimo espazo posible no bundle (APK/AAB/IPA).
4. **Probas en Dispositivos Reais:** Executar a aplicación fóra do emulador, utilizando dispositivos Android e iOS (iPhone) físicos de distintas gamas.

## ✅ Criterios de Aceptación (Definition of Done)
- [x] A app mantén unha media de 60 FPS nas transicións e *scrolls* [1].
- [x] O consumo de memoria non crece de xeito desproporcionado tras abrir e pechar 10 partituras de xeito secuencial.
- [x] O empaquetado final da aplicación compílase en modo `release` sen erros nin advertencias graves.
