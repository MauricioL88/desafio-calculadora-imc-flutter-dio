import 'package:desafio_calculadora_imc_dio/models/pessoa.dart';
import 'package:desafio_calculadora_imc_dio/services/calculadora_imc_service.dart';
import 'package:test/test.dart';

void main() {
  final service = CalculadoraImcService();

  test('Calculo correto do IMC', () {
    final p = Pessoa(nome: 'Mauricio', peso: 70, altura: 1.63);
    final imc = service.calcularIMC(p);

    expect(imc, closeTo(26.35, 0.1));
  });
}
