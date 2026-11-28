# Quiz de Cultura Pop

Jogo de perguntas e respostas sobre cultura pop que roda no terminal, feito em Dart para o Desafio 2.

## Integrantes

- Arthur Marinho dos Passos
- Iaze Guilherme Soares Carneiro Santos

**Trilha:** Desenvolvimento Mobile

## Sobre o quiz

O tema escolhido foi **cultura pop**: filmes, séries, músicas, games e personagens famosos. As perguntas são gerais, pensadas para quem acompanha cultura pop sem precisar ser especialista.

O jogo pergunta o nome do jogador, mostra 6 perguntas com 4 alternativas cada (A, B, C e D) e avisa na hora se a resposta está certa. Quando o jogador erra, o programa mostra a alternativa correta. No final aparece a pontuação e uma mensagem que muda de acordo com o desempenho.

Exemplo de pergunta:

```
Pergunta 1 de 6
Em qual saga aparece a frase "Que a Força esteja com você"?
  A) Star Trek
  B) Harry Potter
  C) Star Wars
  D) O Senhor dos Anéis
Sua resposta: c
Acertou, Ana!
```

### Funcionalidades

- Respostas aceitas em maiúsculas ou minúsculas (`A` ou `a`)
- Pede a resposta de novo se o jogador digitar algo inválido ou apertar Enter sem responder
- Pontuação final, por exemplo: `Ana, você acertou 4 de 6 perguntas.`
- Mensagem final de acordo com a quantidade de acertos
- Extras: as perguntas são embaralhadas a cada partida e o jogador pode escolher jogar novamente

## Estrutura

```
bin/quiz_cultura_pop.dart    # execução do jogo
lib/perguntas.dart           # classe Pergunta e lista de perguntas
lib/quiz_cultura_pop.dart    # funções de leitura, validação e pontuação
test/quiz_cultura_pop_test.dart
```

## Como executar

É preciso ter o [Dart SDK](https://dart.dev/get-dart) instalado. Dentro da pasta do projeto:

```
dart pub get
dart run
```

Para rodar os testes:

```
dart test
```
