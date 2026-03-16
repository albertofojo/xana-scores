# task001-repo-init

**Epic:** EPIC-001 - Infrastructure
**Status:** Completed
**Created:** 2026-03-16
**Branch:** ft/task001-repo-init

## Obxectivo
Establecer a base de código inicial e a estrutura de proxecto para a plataforma de partituras dixitais, que se integrará no futuro como o xestor de partituras ("Sheet Music Manager") dentro de Pensa, a aplicación móbil do ecosistema Xana [1]. O desenvolvemento realizarase utilizando o framework Flutter [2].

## Contexto para o Desenvolvedor / Axente AI
Esta é a primeira tarefa da Fase 1 ("Infraestrutura e Modelaxe") dun plan estratéxico de 30 días [3]. Nesta tarefa non se debe programar ningunha lóxica de negocio, reprodución de audio nin conexión a base de datos. O foco exclusivo é a configuración inicial do repositorio, a arquitectura de cartafoles e a aplicación da identidade visual base do proxecto.

## Pasos de Implementación Requiridos

### 1. Creación e Configuración do Proxecto Flutter
* Executar o comando de inicialización de Flutter para crear o proxecto (suxestión de nome: `picado_e_fusa` ou similar).
* Asegurarse de utilizar a versión estable máis recente do SDK de Flutter.
* Limpar o código boilerplate xerado por defecto no ficheiro `main.dart` e substituílo por un `MaterialApp` limpo cun `Scaffold` básico.

### 2. Inicialización do Repositorio Git
* Inicializar un repositorio Git local (`git init`).
* Crear e configurar un ficheiro `.gitignore` estándar para proxectos Flutter/Dart (excluíndo dependencias locais, cartafoles de build, claves, etc.).
* Realizar o primeiro *commit* ("Initial commit") co proxecto base.

### 3. Estruturación de Cartafoles (Arquitectura Base)
Dentro do directorio `lib/`, débese crear unha estrutura de cartafoles modular e escalable. Pídese crear a seguinte xerarquía inicial:
* `lib/ui/`: Para pantallas (`screens/`), widgets reutilizables (`widgets/`) e configuración visual (`theme/`).
* `lib/models/`: Para as futuras clases de datos (ex: entidades de cancións ou metadatos).
* `lib/services/`: Para os futuros servizos de backend (Supabase) e parseo de ficheiros.
* `lib/utils/`: Para constantes, funcións auxiliares e configuracións globais.

### 4. Configuración Estética e Branding (Ecosistema Pensa)
O ecosistema visual de Pensa baséase nunha identidade dixital, analítica e clara, cun estilo tecno-orgánico [4, 5].
* **Cores:** Crear un ficheiro `lib/ui/theme/colors.dart` que inclúa a paleta base de Pensa: "Smart Blue" e "Soft Cyan" [5]. Engadir tamén soporte básico para un Modo Escuro (Dark Mode) adaptativo, vital para escenarios de ensaio [6].
* **Tipografía:** Configurar o tema de Flutter para utilizar a tipografía da marca:
  * Unha fonte **Sans-serif** (como Inter, Manrope ou similar) para a UI xeral, menús e cabeceiras [7].
  * Unha fonte **Serif** (como Lora ou Merriweather) por se fose necesaria para a descrición de elementos tradicionais [7]. (O desenvolvedor debe engadir as fontes no `pubspec.yaml`).

### 5. Verificación de Compilación
* Compilar o proxecto para garantir que non existen erros de dependencias nin de sintaxe.
* Executar a aplicación nun simulador iOS e nun emulador Android.

## Criterios de Aceptación (Definition of Done)
- [x] O proxecto Flutter está creado e o código base orixinal (contador) foi limpado.
- [x] O repositorio Git está inicializado cun `.gitignore` válido.
- [x] A estrutura de cartafoles (`ui`, `models`, `services`, `utils`) está implementada.
- [x] As fontes tipográficas (Sans-serif e Serif) e a paleta de cores de Pensa (Smart Blue, Soft Cyan) están configuradas no código.
- [x] A aplicación compila e execútase correctamente nun simulador (iOS ou Android) mostrando unha pantalla inicial básica co tema (modo escuro/claro) aplicado.

**Estado:** Finalizada o 15 de marzo de 2026.