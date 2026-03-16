# Débeda Técnica 002: Transportación de Partituras

## Contexto
Actualmente, a aplicación amosa as partituras na tonalidade orixinal definida no ficheiro MusicXML. Durante o desenvolvemento do filtro de busca no catálogo, decidiuse eliminar o filtro por tonalidade xa que o obxectivo final é permitir que o usuario poida transportar a peza á tonalidade que mellor lle conveña (por exemplo, para diferentes tipos de gaitas ou instrumentos).

## Problema
A falta de funcionalidade de transportación limita a utilidade da aplicación para músicos que non toquen en Do (C) ou que necesiten adaptar a peza a outra tonalidade. Ao non ter o filtro de tonalidade nin o transporte, o usuario non pode saber a priori en que ton está a peza nin cambialo.

## Impacto
- **UX**: O usuario ten que abrir a partitura para descubrir a tonalidade.
- **Funcionalidade**: Non se poden practicar pezas que requiren unha tonalidade específica diferente á orixinal.
- **Consistencia**: O catálogo non ofrece información sobre o ton porque se asume que poderá ser calquera no futuro.

## Solución proposta
Implementar a funcionalidade de transporte no visor OSMD:
1.  **Motor OSMD**: Utilizar as capacidades de transporte de OSMD (que permite subir ou baixar semitóns).
2.  **Sincronización de Audio**: O transporte debe afectar tamén á reprodución de audio (cambiando o pitch ou as notas enviadas ao SoundFont).
3.  **UI**: Engadir un selector na barra de ferramentas do visor para escoller a tonalidade de destino.

## Tarefas pendentes
- [ ] Investigar a API de transporte de OSMD v1.9.7.
- [ ] Implementar o cambio de pitch no `OsmdAudioPlayer`.
- [ ] Deseñar o selector de tonalidade na interface de Flutter.
