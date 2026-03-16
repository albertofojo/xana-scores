# task007-osmd-render

**Epic:** EPIC-002 - VisualizerCore
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task007-osmd-render

## 📊 Panel de Xestión (Team Management)
- **Estado:** [x] Rematada | [ ] Pendente | [ ] Activa | [ ] En Revisión | [ ] Bloqueada
- **Asignado a:** (Axente AI / Developer)
- **Revisor (QA/CTO):** 
- **Prioridade:** Alta
- **Esforzo Estimado:** 3 SP

## 🎯 Obxectivo
Conseguir que a partitura (o ficheiro `.musicxml`) se debuxe na pantalla usando a canle creada na tarefa anterior, respectando un tempo de carga inferior a 1 segundo e un comportamento responsivo [8, 9].

## 🧠 Contexto para o Desenvolvedor / Axente AI
Recuperarás o ficheiro XML asociado á canción dende Supabase Storage. Un requirimento arquitectónico inamovible do CTO: o motor OSMD debe inicializarse co **"Performance Mode"** activado (renderizado en SVG en lugar de Canvas para o cálculo de liñas *Skyline/Bottomline*) [6]. Isto garantirá melloras de velocidade do 30% ao 60% en dispositivos móbiles de gama media [6].

## 🛠️ Pasos de Implementación Requiridos
1. **Fetch do XML:** Cando se abre a pantalla `score_viewer_screen`, Flutter debe descargar o contido en texto do ficheiro apuntado por `musicxml_path` na nosa base de datos Supabase.
2. **Pase a JS e Renderizado:** Unha vez obtido o XML (como String), Flutter debe envialo ao WebView mediante o *JavascriptChannel*.
3. **Configuración JS (Performance Mode):** No ficheiro `index.html` (o script JS do incrustado), a instancia de OSMD debe crearse configurando o backend como SVG e activando os parámetros de optimización para debuxado compacto.
4. **Responsividade:** Configurar a instancia JS para que chame ao método `osmd.render()` de novo se detecta un cambio no tamaño da xanela (resize event), asegurando que os saltos de compás se axustan se o usuario xira o teléfono (Portrait/Landscape) [10].

## ✅ Criterios de Aceptación (Definition of Done)
- [x] A partitura (XML real da base de datos) visualízase correctamente na pantalla do móbil.
- [x] O modo SVG de OSMD está confirmado no código.
- [x] O renderizado inicial dende que se teñen os datos de texto leva menos de 1 segundo [9].
- [x] Ao rotar a pantalla, a partitura reaxústase ao novo ancho automaticamente [10].

---

## 💬 Comentarios e Notas
- **Data de Finalización:** 2024-03-16
- **Enlace ao PR:** 