import 'package:desafio_calculadora_imc_dio/utils/classificacao_imc.dart';
import 'package:test/test.dart';

void main() {
  test('Classificação correta do IMC', () {
    expect(classificarIMC(17), 'Abaixo do peso.');
    expect(classificarIMC(23), 'Peso normal.');
    expect(classificarIMC(27), 'Sobrepeso.');
    expect(classificarIMC(32), 'Obesidade grau I.');
    expect(classificarIMC(37), 'Obesidade grau II.');
    expect(classificarIMC(42), 'Obesidade grau III.');
  });
}
