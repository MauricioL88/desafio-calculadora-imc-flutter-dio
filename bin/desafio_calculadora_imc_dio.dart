import 'dart:convert';
import 'dart:io';
import 'package:desafio_calculadora_imc_dio/exceptions/altura_invalida_exception.dart';
import 'package:desafio_calculadora_imc_dio/exceptions/nome_invalido_exception.dart';
import 'package:desafio_calculadora_imc_dio/exceptions/peso_invalido_exception.dart';
import 'package:desafio_calculadora_imc_dio/models/pessoa.dart';
import 'package:desafio_calculadora_imc_dio/services/calculadora_imc_service.dart';

void main(List<String> arguments) {
  final service = CalculadoraImcService();

  try {
    stdout.write('Digite o nome: ');
    final nome = stdin.readLineSync(encoding: utf8) ?? '';

    stdout.write('Digite o seu peso: ');
    final peso = double.parse(stdin.readLineSync(encoding: utf8) ?? '0');

    stdout.write('Digite a sua altura: ');
    final altura = double.parse(stdin.readLineSync(encoding: utf8) ?? '0');

    final pessoa = Pessoa(nome: nome, peso: peso, altura: altura);
    final resultado = service.resultadoComClassificacao(pessoa);
    print('\n$resultado');
  } on NomeInvalidoException catch (e) {
    print(e);
  } on PesoInvalidoException catch (e) {
    print(e);
  } on AlturaInvalidaExcepition catch (e) {
    print(e);
  } on FormatException {
    print(
      'Erro: formato inválido! Digite apenas números para peso e/ou altura.',
    );
  } catch (e) {
    print('Erro inesperado: $e');
  }
}
