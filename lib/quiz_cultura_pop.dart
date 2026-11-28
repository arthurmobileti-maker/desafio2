import 'dart:io';

import 'perguntas.dart';

const alternativasValidas = ['A', 'B', 'C', 'D'];

String lerNome() {
  while (true) {
    stdout.write('Digite seu nome: ');
    final nome = stdin.readLineSync()?.trim() ?? '';
    if (nome.isNotEmpty) return nome;
    print('O nome não pode ficar vazio.');
  }
}

String? normalizarResposta(String? entrada) {
  final resposta = entrada?.trim().toUpperCase() ?? '';
  if (alternativasValidas.contains(resposta)) return resposta;
  return null;
}

String lerResposta() {
  while (true) {
    stdout.write('Sua resposta: ');
    final resposta = normalizarResposta(stdin.readLineSync());
    if (resposta != null) return resposta;
    print('Resposta inválida! Digite A, B, C ou D.');
  }
}

bool verificarResposta(Pergunta pergunta, String resposta) {
  return pergunta.correta == resposta;
}

String mensagemFinal(String nome, int acertos, int total) {
  final percentual = acertos / total;
  if (percentual == 1) {
    return 'Perfeito, $nome! Você é uma enciclopédia da cultura pop!';
  } else if (percentual >= 0.7) {
    return 'Muito bem, $nome! Você manda bem em cultura pop.';
  } else if (percentual >= 0.4) {
    return 'Nada mal, $nome! Mas ainda dá pra melhorar.';
  } else {
    return 'Poxa, $nome... Hora de maratonar uns filmes e séries!';
  }
}

bool querJogarNovamente() {
  while (true) {
    stdout.write('Deseja jogar novamente? (S/N): ');
    final opcao = stdin.readLineSync()?.trim().toUpperCase() ?? '';
    if (opcao == 'S') return true;
    if (opcao == 'N') return false;
    print('Opção inválida! Digite S ou N.');
  }
}
