# task020-unit-testing

**Epic:** EPIC-005 - SystemIntegration
**Status:** Not Started
**Created:** 2026-03-16
**Branch:** ft/task020-unit-testing

## 📊 Panel de Xestión
- **Estado:** [ ] Pendente
- **Prioridade:** Alta
- **Esforzo Estimado:** 2 SP

## 🎯 Obxectivo
Cumprir cos estritos estándares de calidade da aplicación Pensa, logrando un 100% de cobertura de código na capa de dominio.

## 🛠️ Pasos de Implementación Requiridos
1. **Setup de Tests:** Crear os ficheiros de test finalizados en `_test.dart` [5].
2. **Mocking:** Empregar o paquete `mocktail` para falsear (mockear) o `ISheetMusicRepository` cando se testen os *Providers* de Riverpod [5]. Non facer chamadas reais á rede.
3. **Patrón AAA:** Estruturar todos os tests claramente nos bloques Arrange, Act e Assert [5].
4. **Cobertura de Dominio:** Garantir que o 100% das regras de negocio en `/domain` e a lóxica de parseo de JSON en `/data` están cubertas por probas [5].
5. **Descricións Semánticas:** Escribir as descricións dos tests (`test('Should...', () {...})`) en inglés [2, 5].

## ✅ Criterios de Aceptación
- [ ] Todos os tests unitarios pasan con éxito.
- [ ] A capa de Dominio acada o 100% de cobertura de probas.
- [ ] Utilizouse `mocktail` para aislar a proba da base de datos real.
