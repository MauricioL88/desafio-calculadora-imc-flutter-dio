import 'package:desafio_calculadora_imc_dio/models/pessoa.dart';
import 'package:test/test.dart';

void main() {
  test('Criação de uma pessoa', () {
    final p = Pessoa(nome: 'Mauricio', peso: 70, altura: 1.63);
    expect(p.nome, 'Mauricio');
    expect(p.peso, 70);
    expect(p.altura, 1.63);
  });
}
