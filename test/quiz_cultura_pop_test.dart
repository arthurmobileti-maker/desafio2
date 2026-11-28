import 'package:quiz_cultura_pop/perguntas.dart';
import 'package:quiz_cultura_pop/quiz_cultura_pop.dart';
import 'package:test/test.dart';

void main() {
  test('aceita letras maiúsculas e minúsculas', () {
    expect(normalizarResposta('a'), 'A');
    expect(normalizarResposta('D'), 'D');
    expect(normalizarResposta(' c '), 'C');
  });

  test('recusa respostas inválidas ou vazias', () {
    expect(normalizarResposta(''), isNull);
    expect(normalizarResposta('E'), isNull);
    expect(normalizarResposta('ab'), isNull);
    expect(normalizarResposta(null), isNull);
  });

  test('identifica resposta certa e errada', () {
    const pergunta = Pergunta('Teste', ['1', '2', '3', '4'], 'B');
    expect(verificarResposta(pergunta, 'B'), isTrue);
    expect(verificarResposta(pergunta, 'A'), isFalse);
  });

  test('todas as perguntas têm quatro alternativas e resposta válida', () {
    expect(perguntas.length, greaterThanOrEqualTo(5));
    for (final pergunta in perguntas) {
      expect(pergunta.alternativas.length, 4);
      expect(alternativasValidas, contains(pergunta.correta));
    }
  });

  test('mensagem final muda conforme o desempenho', () {
    expect(mensagemFinal('Ana', 6, 6), contains('Perfeito'));
    expect(mensagemFinal('Ana', 5, 6), contains('Muito bem'));
    expect(mensagemFinal('Ana', 3, 6), contains('Nada mal'));
    expect(mensagemFinal('Ana', 1, 6), contains('Poxa'));
  });
}
