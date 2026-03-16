# EPIC-004: UXAndPolish

**Módulo:** Picado e Fusa (Ecosistema Pensa / XANA)
**Duración Estimada:** 1 Semana e media (Días 22 a 30 do plan estratéxico) [1]

## 📖 Descrición (User Story de Alto Nivel)
Como músico tradicional, quero poder buscar rapidamente calquera partitura por xénero, autor ou tonalidade, e ter a opción de descargar o PDF estático para usalo sen conexión ou imprimilo, ademais de gozar dunha interface fluída, pulida e adaptada visualmente aos ensaios nocturnos.

## 🎯 Obxectivos de Negocio e Técnicos
O obxectivo principal desta épica de peche é converter o prototipo funcional nun produto final "market-ready" [1]. 
A nivel técnico, os retos concéntranse en:
1.  **Buscador Relacional:** Aproveitar a potencia das consultas SQL (Joins) de Supabase para implementar unha busca avanzada eficiente [1, 3].
2.  **Modo Offline (PDFs):** Xestionar o sistema de ficheiros nativo do dispositivo móbil para descargar e almacenar os ficheiros PDF localmente [4].
3.  **Pulido Visual (UI/UX 2025):** Aplicar estrictamente a identidade "tecno-orgánica" de Pensa, incorporando minimalismo, *glassmorphism* (transparencias), e microinteraccións que ofrezan un *feedback* agradable ao usuario [5, 6].
4.  **Rendemento (Performance Testing):** Garantir que a app funciona a 60 frames por segundo tanto en móbiles de gama alta como en dispositivos antigos [1].

## 🚀 Alcance (In Scope)
*   **Busca Avanzada:** Filtros por xénero (muiñeiras, xotas, etc.), tonalidade e autor [1].
*   **Descargas Offline:** Botón na interface para baixar o arquivo PDF correspondente da base de datos [4, 7].
*   **Refinamento do Modo Escuro:** Asegurar que o contraste e a fatiga ocular sexan mínimos para o seu uso en escenarios [5].
*   **Microinteraccións Visuais:** Animacións de transición fluídas entre pantallas e feedback táctil (háptico) ao pulsar botóns ou notas [5].
*   **Auditoría de Rendemento:** Probas intensivas de memoria e uso de CPU nos simuladores e dispositivos reais (iOS/Android) [1].

## ❌ Fóra de Alcance (Out of Scope)
*   **Adquisición de partituras por intelixencia artificial (OMR):** A conversión de fotos de partituras a MusicXML chegará en versións futuras [8].
*   **Gamificación con micrófono:** A detección de notas mediante o audio do usuario non entra no MVP de 30 días [8].
*   **Subida de arranxos por parte da comunidade:** As funcionalidades sociais e de creación colaborativa quedan para integracións posteriores [8].

## ✅ Criterios de Aceptación da Épica (Epic Definition of Done)
- [x] O usuario pode buscar cancións cruzando variables (ex: Muiñeira + Autor X).
- [x] Un botón na Top Bar permite descargar a versión PDF da peza para uso offline.
- [x] A interface cumpre ao 100% cos estándares de UX/UI propostos (transparencias, tipografía, modo escuro) sen estragar o rendemento [1, 5].
- [x] As probas de rendemento foron executadas satisfactoriamente, garantindo fluidez total no desprazamento pola partitura.

- **Status**: COMPLETED
- **Progress**: 100%