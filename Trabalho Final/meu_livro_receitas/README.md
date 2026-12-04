# Meu Livro de Receitas

Projeto acadêmico Flutter para pesquisar receitas usando a API TheMealDB e manter uma coleção própria no navegador.

## Plataforma inicial

Flutter Web executado no Chrome.

## Tecnologias

- Flutter / Dart
- TheMealDB API (HTTP + JSON)
- Sembast Web (banco local persistido no IndexedDB do navegador)

## Como preparar

1. Crie um projeto Flutter com o nome `meu_livro_receitas` ou use esta estrutura dentro de um projeto novo.
2. Copie a pasta `lib` deste pacote para a raiz do projeto.
3. Substitua o conteúdo do `pubspec.yaml` pelo arquivo fornecido.
4. No terminal, na pasta do projeto, execute:

   ```bash
   flutter pub get
   flutter doctor
   flutter devices
   flutter run -d chrome
   ```

## Como testar

1. Na tela inicial, pesquise por `chicken`, `pasta` ou `beef`.
2. Abra uma receita e selecione "Salvar em minhas receitas".
3. Acesse o ícone de livro no topo ou volte e abra Minhas receitas.
4. Cadastre uma receita própria.
5. Teste editar e excluir.
6. Atualize a página e confirme que os dados continuam salvos.

## Observações importantes

- O banco de dados web usa IndexedDB por meio do pacote `sembast_web`. Os dados ficam armazenados no navegador e na origem/porta utilizada.
- A API TheMealDB retorna muitos nomes e instruções em inglês.
- O projeto é um ponto de partida. Antes da entrega, compile, teste e revise cada requisito com o professor.
- Para esta versão, a persistência foi configurada para Flutter Web/Chrome. Se posteriormente for exigida execução nativa Android, será necessário adicionar a fábrica de banco de dados correspondente.
