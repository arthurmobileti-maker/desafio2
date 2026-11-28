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
