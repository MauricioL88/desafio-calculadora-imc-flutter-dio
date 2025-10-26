class NomeInvalidoException implements Exception {
  final String? message;
  NomeInvalidoException(this.message);

  @override
  String toString() => 'Erro no nome: $message';
}
