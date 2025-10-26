class Pessoa {
  final String? nome;
  final double? peso;
  final double? altura;

  Pessoa({required this.nome, required this.peso, required this.altura});

  @override
  String toString() =>
      'Pessoa - Nome: $nome | Peso: ${peso!.toStringAsFixed(2)} | Altura: ${altura!.toStringAsFixed(2)}';
}
