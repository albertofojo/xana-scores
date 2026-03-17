# EPIC-005: SystemIntegration

**Módulo:** Picado e Fusa -> Pensa App (Ecosistema XANA)
**Duración Estimada:** 1-2 Semanas

## 📖 Descrición (User Story de Alto Nivel)
Como usuario de Pensa, quero poder acceder a un novo xestor de partituras dende a barra de navegación principal para organizar e visualizar o meu repertorio. Ademais, como usuario Premium, quero poder ver a miña partitura mentres o meu sensor Pulso está conectado, garantindo que o rendemento da app sexa perfecto e non se perdan os datos do meu tempero.

## 🎯 Obxectivos de Negocio e Técnicos
O obxectivo é encapsular o código desenvolvido nas fases anteriores nun módulo que cumpra estritamente coa **Clean Architecture** de Pensa e integralo na app principal.
Tecnicamente, o reto é cuádruple:
1.  **Código e Arquitectura:** Refactorizar todo "Picado e Fusa" ao estándar de Pensa: uso obrigatorio do inglés no código e commits [1], separación en `/domain`, `/data`, e `/presentation` [2], e uso de `freezed` e `fpdart` (`Either`) [3, 4].
2.  **Dobre Backend:** Manter a xestión de usuarios en Firebase Auth (actual) [3], pero inxectar de forma segura o `uid` de Firebase nas peticións ao backend relacional de Supabase (PostgreSQL) para recuperar o catálogo e as "Setlists".
3.  **UI e Enrutamento:** Integrar o módulo como un novo tab no `BottomNavigationBar` de Pensa, xestionando as rutas de forma centralizada con `go_router` [3].
4.  **Concorrencia (O Reto Premium):** Garantir que o fío principal de Flutter non se bloquee. O motor de partituras (WebView JS) ten que renderizar a 60 FPS [5] ao mesmo tempo que Pensa procesa os paquetes JSON de presión enviados polo sensor Pulso por Bluetooth a unha frecuencia de 5 a 10Hz [3].

## 🚀 Alcance (In Scope)
*   **Creación de Paquete Flutter:** Estruturar "Picado e Fusa" como un paquete independente (local package) importable dende Pensa.
*   **Refactorización Clean Architecture:** 
    *   `/domain`: Entidades de cancións e interface do repositorio (en inglés) [2].
    *   `/data`: Implementación do repositorio Supabase e DTOs usando `freezed` e `json_serializable` [2, 4].
    *   `/presentation`: Controladores de estado baseados en `flutter_riverpod` [2, 3].
*   **Ponte de Autenticación:** Lóxica para escoitar o estado de sesión de Firebase Auth e inicializar o cliente de Supabase con esas credenciais.
*   **UI Integration:** Modificación do Provider do `BottomNavigationBar` de Pensa para engadir o tab "Sheet Music".
*   **Optimización de Rendemento (Premium):** Uso de construtores `const` [5] e posible uso de *Isolates* (fíos secundarios en Dart) para parsear os datos do sensor Pulso e non interromper o *scroll* ou o renderizado do MusicXML na vista premium.

## ❌ Fóra de Alcance (Out of Scope)
*   Migración completa de datos de mantemento de Firestore a Supabase (manterase o modelo híbrido nesta fase).
*   Interactividade avanzada do cursor da partitura alterada polos fallos de presión do sensor Pulso (nesta fase só conviven visualmente na mesma pantalla, a analítica cruzada por IA chegará máis adiante [6]).

## ✅ Criterios de Aceptación da Épica (Epic Definition of Done)
- [ ] O código de Picado e Fusa está 100% en inglés e estruturado en `/features/sheet_music` respectando a Clean Architecture de Pensa [1, 2].
- [ ] O usuario pode acceder á listaxe de partituras dende a barra de navegación inferior de Pensa [3].
- [ ] O catálogo descárgase dende Supabase validando a sesión mediante o `uid` de Firebase.
- [ ] As probas unitarias (Unit Tests) cobren o 100% da capa `/domain` seguindo o patrón AAA [4].
- [ ] Nunha proba de estrés (simulando ou conectando o MockPulsoRepository [3]), a partitura pódese ler fluída a 60 FPS mentres os datos do Bluetooth actualízanse entre 5 e 10Hz na pantalla [3, 5].


- **Status**: IN_PROGRESS
- **Progress**: 60% (task016 ✓ base structure, task017 ✓ data layer, task018 ✓ presentation layer, task019 ✓ tests & performance)