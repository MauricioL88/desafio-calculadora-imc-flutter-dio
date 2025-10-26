import 'dart:math';
import '../utils/classificacao_imc.dart';
import '../exceptions/altura_invalida_exception.dart';
import '../exceptions/nome_invalido_exception.dart';
import '../exceptions/peso_invalido_exception.dart';
import '../models/pessoa.dart' show Pessoa;

class CalculadoraImcService {
  double calcularIMC(Pessoa pessoa) {
    if (pessoa.nome!.trim().isEmpty) {
      throw NomeInvalidoException('O nome não pode estar vazio.');
    }

    if (pessoa.peso! <= 0) {
      throw PesoInvalidoException('O peso não pode menor ou igual a zero.');
    }

    if (pessoa.altura! <= 0) {
      throw AlturaInvalidaExcepition(
        'A altura não pode menor ou igual a zero.',
      );
    }

    return pessoa.peso! / pow(pessoa.altura!, 2);
  }

  String resultadoComClassificacao(Pessoa pessoa) {
    final imc = calcularIMC(pessoa);
    final classificacao = classificarIMC(imc);
    return 'IMC: ${imc.toStringAsFixed(2)} - $classificacao';
  }
}
