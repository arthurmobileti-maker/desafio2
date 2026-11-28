import 'package:quiz_cultura_pop/perguntas.dart';
import 'package:quiz_cultura_pop/quiz_cultura_pop.dart';

void main() {
  print('==============================================');
  print('             QUIZ DE CULTURA POP');
  print('==============================================');
  print('Bem-vindo! Teste o que você sabe sobre filmes,');
  print('séries, músicas e games.\n');

  final nome = lerNome();
  print('\nBoa sorte, $nome! Responda com A, B, C ou D.');

  do {
    final rodada = List.of(perguntas)..shuffle();
    var acertos = 0;

    for (var i = 0; i < rodada.length; i++) {
      final pergunta = rodada[i];
      print('\nPergunta ${i + 1} de ${rodada.length}');
      print(pergunta.enunciado);
      for (var j = 0; j < pergunta.alternativas.length; j++) {
        print('  ${alternativasValidas[j]}) ${pergunta.alternativas[j]}');
      }

      final resposta = lerResposta();
      if (verificarResposta(pergunta, resposta)) {
        acertos++;
        print('Acertou, $nome!');
      } else {
        final indiceCorreto = alternativasValidas.indexOf(pergunta.correta);
        print('Errou! A resposta certa era '
            '${pergunta.correta}) ${pergunta.alternativas[indiceCorreto]}.');
      }
    }

    print('\n==============================================');
    print('$nome, você acertou $acertos de ${rodada.length} perguntas.');
    print(mensagemFinal(nome, acertos, rodada.length));
    print('==============================================\n');
  } while (querJogarNovamente());

  print('Valeu por jogar, $nome! Até a próxima.');
}
