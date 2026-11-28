import 'package:quiz_cultura_pop/quiz_cultura_pop.dart';
import 'package:test/test.dart';

void main() {
  test('aceita letra minúscula', () {
    expect(normalizarResposta('a'), 'A');
  });
}
